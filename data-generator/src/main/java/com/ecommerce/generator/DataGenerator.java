package com.ecommerce.generator;

import com.fasterxml.jackson.databind.ObjectMapper;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.*;

public class DataGenerator {

    private static final ObjectMapper mapper = new ObjectMapper();
    private static final Random random = new Random();
    private static final String[] EVENT_TYPES = { "VIEW_PRODUCT", "VIEW_PRODUCT", "VIEW_PRODUCT",
            "VIEW_PRODUCT", "VIEW_PRODUCT", "VIEW_PRODUCT",
            "ADD_TO_CART", "ADD_TO_CART", "ADD_TO_CART",
            "PURCHASE" };
    private static final String[] CATEGORIES = { "Electronics", "Books", "Clothing", "Home", "Sports", "Beauty" };
    private static final String API_URL = "http://localhost:8080/analytics-api/api/events/batch";

    public static void main(String[] args) {
        System.out.println("Starting Data Generator (HTTP Mode)...");
        HttpClient client = HttpClient.newHttpClient();

        try {
            int batchSize = 50;
            int totalBatches = 20; // Generate 1000 events

            for (int i = 0; i < totalBatches; i++) {
                List<Map<String, Object>> batch = new ArrayList<>();
                for (int j = 0; j < batchSize; j++) {
                    batch.add(generateEvent());
                }

                String jsonBody = mapper.writeValueAsString(batch);

                HttpRequest request = HttpRequest.newBuilder()
                        .uri(URI.create(API_URL))
                        .header("Content-Type", "application/json")
                        .POST(HttpRequest.BodyPublishers.ofString(jsonBody))
                        .build();

                System.out.print("Sending batch " + (i + 1) + "/" + totalBatches + "... ");
                HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());
                System.out.println("Status: " + response.statusCode());

                if (response.statusCode() != 200) {
                    System.out.println("Error Body: " + response.body());
                }

                Thread.sleep(500);
            }
            System.out.println("Done! Data injected.");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static Map<String, Object> generateEvent() {
        Map<String, Object> event = new HashMap<>();
        event.put("eventId", UUID.randomUUID().toString());
        event.put("userId", "user_" + random.nextInt(100));
        String type = EVENT_TYPES[random.nextInt(EVENT_TYPES.length)];
        event.put("eventType", type);
        // Match IDs in ProductRepository (PROD-101 to PROD-120)
        int prodNum = 101 + random.nextInt(20);
        event.put("productId", "PROD-" + prodNum);
        event.put("category", CATEGORIES[random.nextInt(CATEGORIES.length)]);
        event.put("timestamp", System.currentTimeMillis());

        if ("PURCHASE".equals(type)) {
            event.put("price", 10 + random.nextInt(100) * 1.0);
            event.put("quantity", 1 + random.nextInt(3));
        } else {
            event.put("price", 0.0);
            event.put("quantity", 0);
        }
        return event;
    }
}
