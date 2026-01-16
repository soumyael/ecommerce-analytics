package com.ecommerce.analytics.db;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.annotation.PostConstruct;
import jakarta.annotation.PreDestroy;

@ApplicationScoped
public class MongoManager {

    private MongoClient mongoClient;
    private MongoDatabase database;

    @PostConstruct
    public void init() {
        // Connect to MongoDB container
        // In Docker Compose, the host is 'mongodb'
        String connectionString = "mongodb://admin:admin123@mongodb:27017";
        this.mongoClient = MongoClients.create(connectionString);
        this.database = mongoClient.getDatabase("ecommerce_analytics");
        System.out.println("✅ Connected to MongoDB: ecommerce_analytics");
    }

    public MongoDatabase getDatabase() {
        return database;
    }

    @PreDestroy
    public void close() {
        if (mongoClient != null) {
            mongoClient.close();
            System.out.println("❌ Closed MongoDB connection");
        }
    }
}
