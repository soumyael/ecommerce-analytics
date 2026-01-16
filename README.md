# PROJET : Plateforme d'Analyse Big Data E-Commerce

## 🎯 OBJECTIF GÉNÉRAL

Développer une **Plateforme d'Analyse Big Data E-Commerce** avec Jakarta EE 10. Vous allez ingérer, traiter et analyser des millions d'événements d'achat/navigation pour générer des statistiques et recommandations.

---

## 📋 CONTEXTE

**Scénario** : Vous êtes Data Engineer dans une entreprise e-commerce. La plateforme génère :
- **100 000+ événements** de navigation/achat
- **50 000 produits** dans le catalogue
- **10 000 utilisateurs** actifs

**Mission** : Construire un système qui :
1. Ingère les événements en masse (batch)
2. Calcule des statistiques (top produits, CA, taux conversion)
3. Génère des recommandations personnalisées
4. Affiche un dashboard analytics

---

## 🏗️ ARCHITECTURE

```
┌─────────────────────────────────────────────────────────────┐
│  [Data Generator] → [Analytics API (JAX-RS)] → [MongoDB]    │
│                                                   ↑         │
│           [Dashboard (Servlet/JSP)] ←─────────────┘         │
└─────────────────────────────────────────────────────────────┘
```

---

## ✅ LES 7 FONCTIONNALITÉS OBLIGATOIRES

### 1. Ingestion de données
- `POST /api/events` (Single)
- `POST /api/events/batch` (Batch - Performance critique)

### 2. Top Produits
- `GET /api/products/top?limit=10`
- Top ventes (PURCHASE count)

### 3. Chiffre d'Affaires
- `GET /api/stats/revenue?period={today|week|month}`
- Somme (price * quantity) des PURCHASE

### 4. Stats par produit
- `GET /api/products/{productId}/stats`
- Vues, ajouts panier, achats, taux de conversion

### 5. Recommandations
- `GET /api/users/{userId}/recommendations`
- Basé sur la catégorie préférée de l'utilisateur

### 6. Stats par catégorie
- `GET /api/stats/categories`
- Ventes et revenus par catégorie

### 7. Dashboard Web
- URL: `/dashboard` (ou `/analytics-dashboard`)
- Afficher les KPIs et tables HTML simples via JSP/JSTL.

---

## 🛠️ INSTRUCTIONS TECHNIQUES

### Prérequis
- Java 17+
- Maven 3.8+
- Docker & Docker Compose

### Démarrage Rapide

1. **Lancer l'infrastructure (MongoDB + Tomcat)**
   ```bash
   docker-compose up -d
   ```

2. **Compiler le projet**
   ```bash
   mvn clean package
   ```
   *Note: Si vous déployez manuellement les WARs, copiez-les dans le dossier monté ou configurez Tomcat/IDE.*
   *Dans ce projet, docker-compose monte les WARs depuis le dossier target.*

3. **Générer les données**
   Exécuter la classe `com.ecommerce.generator.DataGenerator` du module `data-generator`.
   Cela va générer des fichiers JSON ou appeler l'API (selon votre implémentation).
   *Le TP demande d'implémenter l'ingestion via API.*

4. **Accéder à l'application**
   - API: `http://localhost:8080/analytics-api`
   - Dashboard: `http://localhost:8080/analytics-dashboard` (si déployé séparément)
   - Mongo Express: `http://localhost:8082`

### Structure des Modules
- `data-generator`: Programme Java SE pour simuler le trafic.
- `analytics-api`: Backend JAX-RS + CDI + Hibernate OGM.
- `analytics-dashboard`: Frontend Servlet + JSP.

---

## 📝 A FAIRE (TODO)

Vous devez compléter les fichiers marqués comme "Squelette" ou créer les classes manquantes :
1. **Modèle**: `Event`, `Product`, `UserProfile`.
2. **Repositories**: Implémenter la persistence MongoDB.
3. **Services**: Logique métier (calculs stats).
4. **API Resources**: Endpoints REST.
5. **Dashboard**: JSP et Servlet.

Bon courage !
