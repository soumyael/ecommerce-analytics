package com.ecommerce.analytics.repository;

import com.ecommerce.analytics.db.MongoManager;
import com.ecommerce.analytics.model.Event;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Accumulators;
import com.mongodb.client.model.Aggregates;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Sorts;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.bson.Document;
import org.bson.conversions.Bson;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.*;

@ApplicationScoped
public class EventRepository {


    @Inject
    private MongoManager mongoManager;

    private MongoCollection<Document> getCollection() {
        return mongoManager.getDatabase().getCollection("events");
    }

    public void save(Event event) {
        getCollection().insertOne(toDocument(event));
    }

    public void saveBatch(List<Event> events) {
        List<Document> docs = new ArrayList<>();
        for (Event e : events) {
            docs.add(toDocument(e));
        }
        getCollection().insertMany(docs);
    }

    // Top Products (by PURCHASE count)
    public List<Map<String, Object>> getTopProducts(int limit) {
        List<Map<String, Object>> results = new ArrayList<>();

        List<Bson> pipeline = Arrays.asList(
                Aggregates.match(Filters.eq("eventType", "PURCHASE")),
                Aggregates.group("$productId",
                        Accumulators.sum("totalSales", 1),
                        Accumulators.sum("revenue", new Document("$multiply", Arrays.asList("$price", "$quantity")))),
                Aggregates.sort(Sorts.descending("totalSales")),
                Aggregates.limit(limit));

        for (Document doc : getCollection().aggregate(pipeline)) {
            Map<String, Object> map = new HashMap<>();
            String pid = doc.getString("_id");
            map.put("productId", pid);
            map.put("totalSales", doc.getInteger("totalSales"));
            Number rev = doc.get("revenue", Number.class);
            map.put("revenue", rev != null ? rev.doubleValue() : 0.0);

            // Fetch name from ProductRepository if possible, or mock
            map.put("productName", "Product " + pid);

            // Calculate Conversion Rate (Extra query per product - OK for Top 10)
            long views = getCollection()
                    .countDocuments(Filters.and(Filters.eq("productId", pid), Filters.eq("eventType", "VIEW_PRODUCT")));
            long purchases = doc.getInteger("totalSales");
            map.put("conversionRate", views > 0 ? (double) purchases / views * 100 : 100.0);

            results.add(map);
        }
        return results;
    }

    // Category Stats for Chart
    public List<Map<String, Object>> getCategoryStats() {
        List<Map<String, Object>> results = new ArrayList<>();

        List<Bson> pipeline = Arrays.asList(
                Aggregates.match(Filters.eq("eventType", "PURCHASE")),
                Aggregates.group("$category",
                        Accumulators.sum("count", 1),
                        Accumulators.sum("revenue", new Document("$multiply", Arrays.asList("$price", "$quantity")))));

        for (Document doc : getCollection().aggregate(pipeline)) {
            Map<String, Object> map = new HashMap<>();
            map.put("category", doc.getString("_id"));
            map.put("count", doc.getInteger("count"));
            Number rev = doc.get("revenue", Number.class);
            map.put("revenue", rev != null ? rev.doubleValue() : 0.0);
            results.add(map);
        }
        return results;
    }

    // Revenue Stats
    public Map<String, Object> getRevenueStats() {
        // Calculate revenue for TODAY
        long startOfDay = LocalDate.now().atStartOfDay(ZoneId.systemDefault()).toInstant().toEpochMilli();

        List<Bson> pipeline = Arrays.asList(
                Aggregates.match(Filters.and(
                        Filters.eq("eventType", "PURCHASE")
                // Filters.gte("timestamp", startOfDay) // Removed for debugging
                )),
                Aggregates.group(null,
                        Accumulators.sum("totalRevenue",
                                new Document("$multiply", Arrays.asList("$price", "$quantity"))),
                        Accumulators.sum("totalOrders", 1)));

        Document result = getCollection().aggregate(pipeline).first();
        Map<String, Object> stats = new HashMap<>();

        if (result != null) {
            Number revenueNum = result.get("totalRevenue", Number.class);
            double revenue = revenueNum != null ? revenueNum.doubleValue() : 0.0;
            int orders = result.getInteger("totalOrders");
            stats.put("totalRevenue", revenue);
            stats.put("totalOrders", orders);
            stats.put("averageOrderValue", orders > 0 ? revenue / orders : 0.0);
        } else {
            stats.put("totalRevenue", 0.0);
            stats.put("totalOrders", 0);
            stats.put("averageOrderValue", 0.0);
        }
        return stats;
    }

    // Smart Recommendations
    public List<Map<String, Object>> getRecommendations(String userId) {
        // 1. Find user's favorite category (most purchased)
        List<Bson> pipeline = Arrays.asList(
                Aggregates.match(Filters.and(Filters.eq("userId", userId), Filters.eq("eventType", "PURCHASE"))),
                Aggregates.group("$category", Accumulators.sum("count", 1)),
                Aggregates.sort(Sorts.descending("count")),
                Aggregates.limit(1));

        Document favCatDoc = getCollection().aggregate(pipeline).first();
        String favCategory = favCatDoc != null ? favCatDoc.getString("_id") : null;

        if (favCategory == null) {
            // Fallback to generic top products
            return getTopProducts(5);
        }

        // 2. Recommend top selling products in that category
        List<Map<String, Object>> recs = new ArrayList<>();

        List<Bson> recPipeline = Arrays.asList(
                Aggregates.match(Filters.eq("category", favCategory)),
                Aggregates.group("$productId", Accumulators.sum("sales", 1)),
                Aggregates.sort(Sorts.descending("sales")),
                Aggregates.limit(5));

        for (Document doc : getCollection().aggregate(recPipeline)) {
            Map<String, Object> map = new HashMap<>();
            map.put("productId", doc.getString("_id"));
            map.put("reason", "Best seller in " + favCategory);
            // In a real app we would join with Product collection to get name
            map.put("productName", "Recommended " + doc.getString("_id"));
            recs.add(map);
        }
        return recs;
    }

    // Product Stats for Conversion Rate
    public Map<String, Object> getProductStats(String productId) {
        // Count Views
        long views = getCollection().countDocuments(Filters.and(
                Filters.eq("productId", productId),
                Filters.eq("eventType", "VIEW_PRODUCT")));

        // Count Sales
        long purchases = getCollection().countDocuments(Filters.and(
                Filters.eq("productId", productId),
                Filters.eq("eventType", "PURCHASE")));

        Map<String, Object> stats = new HashMap<>();
        stats.put("productId", productId);
        stats.put("views", views);
        stats.put("purchases", purchases);
        Double rate = views > 0 ? (double) purchases / views * 100 : 0.0;
        stats.put("conversionRate", rate);

        return stats;
    }

    private Document toDocument(Event e) {
        return new Document()
                .append("eventId", e.getEventId())
                .append("userId", e.getUserId())
                .append("eventType", e.getEventType())
                .append("productId", e.getProductId())
                .append("price", e.getPrice())
                .append("quantity", e.getQuantity())
                .append("timestamp", e.getTimestamp())
                .append("category", e.getCategory());
    }
}
