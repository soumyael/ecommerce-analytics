// Créer collections
db.createCollection('events');
db.createCollection('products');
db.createCollection('product_stats');
db.createCollection('user_profiles');

// Créer index
db.events.createIndex({ "userId": 1 });
db.events.createIndex({ "productId": 1 });
db.events.createIndex({ "eventType": 1 });
db.events.createIndex({ "timestamp": -1 });

// Initial Data for testing?
// db.products.insertOne({ "productId": "prod_1", "name": "Test Product" });
