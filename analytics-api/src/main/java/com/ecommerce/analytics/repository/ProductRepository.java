package com.ecommerce.analytics.repository;

import com.ecommerce.analytics.db.MongoManager;
import com.ecommerce.analytics.model.Product;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Updates;
import jakarta.annotation.PostConstruct;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.bson.Document;

import java.util.ArrayList;
import java.util.List;

@ApplicationScoped
public class ProductRepository {

    @Inject
    private MongoManager mongoManager;

    private MongoCollection<Document> getCollection() {
        return mongoManager.getDatabase().getCollection("products");
    }

    @PostConstruct
    public void init() {
        // Simple seed if empty
        if (getCollection().countDocuments() == 0) {
            List<Document> seeds = new ArrayList<>();
            for (int i = 1; i <= 20; i++) {
                seeds.add(new Document()
                        .append("_id", "PROD-" + (100 + i))
                        .append("name", "Product " + i)
                        .append("category", i % 2 == 0 ? "Electronics" : "Books")
                        .append("price", 10.0 + i * 5)
                        .append("stock", 50 + i)); // Random initial stock
            }
            getCollection().insertMany(seeds);
        }
    }

    public List<Product> findAll() {
        List<Product> list = new ArrayList<>();
        for (Document doc : getCollection().find()) {
            list.add(fromDocument(doc));
        }
        return list;
    }

    public Product findById(String id) {
        Document doc = getCollection().find(Filters.eq("_id", id)).first();
        return doc != null ? fromDocument(doc) : null;
    }

    public void decrementStock(String productId, int quantity) {
        getCollection().updateOne(
                Filters.eq("_id", productId),
                Updates.inc("stock", -quantity));
    }

    private Product fromDocument(Document doc) {
        return new Product(
                doc.getString("_id"),
                doc.getString("name"),
                doc.getString("category"),
                doc.getDouble("price"),
                doc.getInteger("stock"));
    }
}
