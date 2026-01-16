<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Analytics | E-Commerce Pro</title>

                <!-- Fonts & Icons -->
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

                <style>
                    :root {
                        /* Premium Dark Theme Palette (Slate based) */
                        --primary: #818cf8;
                        /* Indigo 400 - Lighter for dark mode */
                        --primary-dark: #6366f1;
                        /* Indigo 500 */
                        --secondary: #f472b6;
                        /* Pink 400 */
                        --accent: #38bdf8;
                        /* Sky 400 */

                        --bg-body: #0f172a;
                        /* Slate 900 */
                        --bg-card: #1e293b;
                        /* Slate 800 */
                        --bg-card-hover: #334155;
                        /* Slate 700 */

                        --text-main: #f1f5f9;
                        /* Slate 100 */
                        --text-muted: #94a3b8;
                        /* Slate 400 */
                        --text-invert: #0f172a;

                        --border: #334155;
                        /* Slate 700 */
                        --border-light: #475569;
                        /* Slate 600 */

                        --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.5), 0 2px 4px -1px rgba(0, 0, 0, 0.3);
                        --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.5), 0 4px 6px -2px rgba(0, 0, 0, 0.3);

                        --gradient: linear-gradient(135deg, #6366f1 0%, #a855f7 100%);
                        --glass: rgba(30, 41, 59, 0.7);
                    }

                    body {
                        font-family: 'Inter', sans-serif;
                        background-color: var(--bg-body);
                        color: var(--text-main);
                        margin: 0;
                        padding: 0;
                        display: flex;
                        min-height: 100vh;
                        line-height: 1.6;
                    }

                    /* Sidebar */
                    .sidebar {
                        width: 280px;
                        background-color: var(--bg-card);
                        border-right: 1px solid var(--border);
                        display: flex;
                        flex-direction: column;
                        position: fixed;
                        height: 100vh;
                        z-index: 50;
                        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    }

                    .brand {
                        padding: 32px 24px;
                        font-size: 1.5rem;
                        font-weight: 800;
                        color: var(--text-main);
                        display: flex;
                        align-items: center;
                        gap: 12px;
                        letter-spacing: -0.5px;
                    }

                    .brand i {
                        color: var(--primary);
                        filter: drop-shadow(0 0 8px rgba(99, 102, 241, 0.5));
                    }

                    .nav-links {
                        list-style: none;
                        padding: 0 16px;
                        margin: 0;
                        flex: 1;
                        display: flex;
                        flex-direction: column;
                        gap: 4px;
                    }

                    .nav-item a {
                        display: flex;
                        align-items: center;
                        padding: 14px 16px;
                        text-decoration: none;
                        color: var(--text-muted);
                        font-weight: 500;
                        border-radius: 12px;
                        transition: all 0.2s ease;
                    }

                    .nav-item.active a,
                    .nav-item a:hover {
                        color: var(--text-main);
                        background-color: rgba(99, 102, 241, 0.1);
                    }

                    .nav-item.active a {
                        background-color: var(--primary);
                        color: white;
                        box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
                    }

                    .nav-item i {
                        width: 24px;
                        margin-right: 12px;
                        font-size: 1.1rem;
                    }

                    /* Main Content */
                    .main-content {
                        flex: 1;
                        margin-left: 280px;
                        padding: 40px;
                        max-width: 1600px;
                    }

                    .header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 40px;
                    }

                    .header h1 {
                        font-size: 2rem;
                        margin: 0;
                        font-weight: 700;
                        background: linear-gradient(to right, #fff, #94a3b8);
                        -webkit-background-clip: text;
                        background-clip: text;
                        -webkit-text-fill-color: transparent;
                    }

                    .header .actions button {
                        background: var(--bg-card);
                        color: var(--text-main);
                        border: 1px solid var(--border);
                        padding: 12px 24px;
                        border-radius: 12px;
                        font-weight: 600;
                        cursor: pointer;
                        transition: all 0.2s;
                        display: flex;
                        align-items: center;
                        gap: 8px;
                    }

                    .header .actions button:hover {
                        background: var(--bg-card-hover);
                        border-color: var(--primary);
                        transform: translateY(-2px);
                        box-shadow: var(--shadow);
                    }

                    /* KPI Grid */
                    .kpi-grid {
                        display: grid;
                        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                        gap: 24px;
                        margin-bottom: 32px;
                    }

                    .card {
                        background: var(--bg-card);
                        border-radius: 20px;
                        padding: 24px;
                        box-shadow: var(--shadow);
                        border: 1px solid var(--border);
                        transition: all 0.3s ease;
                        position: relative;
                        overflow: hidden;
                    }

                    .card:hover {
                        transform: translateY(-4px);
                        border-color: var(--border-light);
                        box-shadow: var(--shadow-lg);
                    }

                    .kpi-card {
                        display: flex;
                        flex-direction: column;
                    }

                    .kpi-title {
                        font-size: 0.95rem;
                        color: var(--text-muted);
                        font-weight: 600;
                        margin-bottom: 12px;
                        text-transform: uppercase;
                        letter-spacing: 0.5px;
                    }

                    .kpi-value {
                        font-size: 2.25rem;
                        font-weight: 800;
                        color: var(--text-main);
                        margin-bottom: 4px;
                    }

                    .kpi-trend {
                        font-size: 0.875rem;
                        font-weight: 500;
                        display: flex;
                        align-items: center;
                        gap: 6px;
                    }

                    /* Charts & Tables Section */
                    .grid-split {
                        display: grid;
                        grid-template-columns: 2fr 1fr;
                        gap: 24px;
                    }

                    .chart-container {
                        height: 350px;
                        position: relative;
                        width: 100%;
                    }

                    /* Table Styles */
                    table {
                        width: 100%;
                        border-collapse: separate;
                        border-spacing: 0;
                    }

                    th {
                        text-align: left;
                        padding: 16px;
                        color: var(--text-muted);
                        font-weight: 600;
                        border-bottom: 1px solid var(--border);
                        font-size: 0.9rem;
                        text-transform: uppercase;
                        letter-spacing: 0.5px;
                    }

                    td {
                        padding: 16px;
                        border-bottom: 1px solid var(--border);
                        color: var(--text-main);
                        vertical-align: middle;
                    }

                    tr:last-child td {
                        border-bottom: none;
                    }

                    tbody tr {
                        transition: background-color 0.2s;
                    }

                    tbody tr:hover {
                        background-color: rgba(255, 255, 255, 0.02);
                    }

                    .product-cell {
                        display: flex;
                        align-items: center;
                        gap: 16px;
                        font-weight: 500;
                    }

                    .product-icon {
                        width: 40px;
                        height: 40px;
                        background-color: rgba(99, 102, 241, 0.1);
                        /* Low opacity indigo */
                        color: var(--primary);
                        border-radius: 10px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 1.1rem;
                    }

                    /* Live Activity Feed */
                    .feed-list {
                        list-style: none;
                        padding: 0;
                        margin: 0;
                        max-height: 400px;
                        overflow-y: auto;
                    }

                    .feed-item {
                        display: flex;
                        align-items: center;
                        gap: 16px;
                        padding: 16px 0;
                        border-bottom: 1px solid var(--border);
                        animation: fadeIn 0.5s ease-out;
                    }

                    .feed-item:last-child {
                        border-bottom: none;
                    }

                    .feed-icon {
                        width: 40px;
                        height: 40px;
                        border-radius: 50%;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 1rem;
                        flex-shrink: 0;
                    }

                    .icon-purple {
                        background: rgba(168, 85, 247, 0.2);
                        color: #d8b4fe;
                    }

                    .icon-blue {
                        background: rgba(59, 130, 246, 0.2);
                        color: #93c5fd;
                    }

                    .icon-green {
                        background: rgba(34, 197, 94, 0.2);
                        color: #86efac;
                    }

                    @keyframes fadeIn {
                        from {
                            opacity: 0;
                            transform: translateY(10px);
                        }

                        to {
                            opacity: 1;
                            transform: translateY(0);
                        }
                    }

                    @keyframes pulse {
                        0% {
                            opacity: 1;
                        }

                        50% {
                            opacity: 0.5;
                        }

                        100% {
                            opacity: 1;
                        }
                    }

                    /* Scrollbar */
                    ::-webkit-scrollbar {
                        width: 8px;
                    }

                    ::-webkit-scrollbar-track {
                        background: var(--bg-body);
                    }

                    ::-webkit-scrollbar-thumb {
                        background: var(--border);
                        border-radius: 4px;
                    }

                    ::-webkit-scrollbar-thumb:hover {
                        background: var(--border-light);
                    }

                    /* Utils */
                    h3 {
                        color: var(--text-main);
                        font-weight: 600;
                        font-size: 1.1rem;
                    }

                    input,
                    select {
                        background-color: var(--bg-body) !important;
                        border: 1px solid var(--border) !important;
                        color: var(--text-main) !important;
                        border-radius: 8px !important;
                        padding: 12px !important;
                    }

                    input:focus,
                    select:focus {
                        outline: none;
                        border-color: var(--primary) !important;
                        box-shadow: 0 0 0 2px rgba(99, 102, 241, 0.2);
                    }

                    /* Responsive */
                    @media (max-width: 1024px) {
                        .grid-split {
                            grid-template-columns: 1fr;
                        }

                        .sidebar {
                            width: 80px;
                        }

                        .main-content {
                            margin-left: 80px;
                            padding: 24px;
                        }

                        .brand span,
                        .nav-item span {
                            display: none;
                        }

                        .nav-item a {
                            justify-content: center;
                            padding: 16px;
                        }

                        .nav-item i {
                            margin: 0;
                        }

                        .brand {
                            justify-content: center;
                            padding: 24px 0;
                        }
                    }
                </style>
            </head>

            <body>

                <!-- Sidebar -->
                <nav class="sidebar">
                    <div class="brand">
                        <i class="fa-solid fa-chart-line"></i>
                        <span>Analytics</span>
                    </div>
                    <ul class="nav-links">
                        <li class="nav-item ${empty param.view or param.view == 'dashboard' ? 'active' : ''}">
                            <a href="dashboard?view=dashboard">
                                <i class="fa-solid fa-house"></i>
                                <span>Dashboard</span>
                            </a>
                        </li>
                        <li class="nav-item ${param.view == 'products' ? 'active' : ''}">
                            <a href="dashboard?view=products">
                                <i class="fa-solid fa-box"></i>
                                <span>Produits</span>
                            </a>
                        </li>
                        <li class="nav-item ${param.view == 'clients' ? 'active' : ''}">
                            <a href="dashboard?view=clients">
                                <i class="fa-solid fa-users"></i>
                                <span>Clients</span>
                            </a>
                        </li>
                        <li class="nav-item ${param.view == 'settings' ? 'active' : ''}">
                            <a href="dashboard?view=settings">
                                <i class="fa-solid fa-gear"></i>
                                <span>Paramètres</span>
                            </a>
                        </li>
                    </ul>
                </nav>

                <!-- Main Content -->
                <main class="main-content">
                    <div class="header">
                        <div>
                            <h1>
                                <c:choose>
                                    <c:when test="${param.view == 'products'}">Gestion des Produits</c:when>
                                    <c:when test="${param.view == 'clients'}">Base Clients</c:when>
                                    <c:when test="${param.view == 'settings'}">Paramètres</c:when>
                                    <c:otherwise>Tableau de Bord</c:otherwise>
                                </c:choose>
                            </h1>
                            <p style="color: var(--text-muted);">
                                <c:choose>
                                    <c:when test="${param.view == 'products'}">Liste complète de votre catalogue
                                    </c:when>
                                    <c:when test="${param.view == 'clients'}">Vos clients les plus fidèles</c:when>
                                    <c:when test="${param.view == 'settings'}">Configuration de l'application</c:when>
                                    <c:otherwise>Aperçu de vos performances en temps réel</c:otherwise>
                                </c:choose>
                            </p>
                        </div>
                        <div class="actions">
                            <button onclick="window.location.reload()">
                                <i class="fa-solid fa-rotate-right"></i> Actualiser
                            </button>
                        </div>
                    </div>

                    <c:choose>
                        <%-- DASHBOARD VIEW --%>
                            <c:when test="${empty param.view or param.view == 'dashboard'}">
                                <!-- KPIs -->
                                <div class="kpi-grid">
                                    <div class="card kpi-card">
                                        <div class="kpi-title">Chiffre d'Affaires</div>
                                        <div class="kpi-value">
                                            <fmt:formatNumber value="${stats.totalRevenue}" type="currency"
                                                currencySymbol="€" />
                                        </div>
                                        <div style="color: #10b981; font-size: 0.85rem; margin-top: 5px;">
                                            <i class="fa-solid fa-arrow-trend-up"></i> +12.5% vs hier
                                        </div>
                                    </div>
                                    <div class="card kpi-card">
                                        <div class="kpi-title">Commandes</div>
                                        <div class="kpi-value">${stats.totalOrders}</div>
                                        <div style="color: #6366f1; font-size: 0.85rem; margin-top: 5px;">
                                            <i class="fa-solid fa-cart-shopping"></i> Nouvelles commandes
                                        </div>
                                    </div>
                                    <div class="card kpi-card">
                                        <div class="kpi-title">Panier Moyen</div>
                                        <div class="kpi-value">
                                            <fmt:formatNumber value="${stats.averageOrderValue}" type="currency"
                                                currencySymbol="€" />
                                        </div>
                                        <div style="color: #f59e0b; font-size: 0.85rem; margin-top: 5px;">
                                            <i class="fa-solid fa-bag-shopping"></i> Stable
                                        </div>
                                    </div>
                                </div>

                                <!-- Charts & Lists -->
                                <div class="grid-split">
                                    <!-- Left Column: Charts -->
                                    <div style="display: flex; flex-direction: column; gap: 24px;">
                                        <div class="card">
                                            <div class="header" style="margin-bottom: 20px;">
                                                <h3 style="margin:0;">Ventes par Catégorie</h3>
                                            </div>
                                            <div class="chart-container">
                                                <canvas id="categoryChart"></canvas>
                                            </div>
                                        </div>

                                        <div class="card">
                                            <h3 style="margin-bottom: 20px;">Top 5 Produits</h3>
                                            <table style="width: 100%;">
                                                <thead>
                                                    <tr>
                                                        <th>Produit</th>
                                                        <th>Ventes</th>
                                                        <th>Revenu</th>
                                                        <th>Conv.</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${topProducts}" var="prod" end="4">
                                                        <tr>
                                                            <td>
                                                                <div class="product-cell">
                                                                    <div class="product-icon">
                                                                        <i class="fa-solid fa-tag"></i>
                                                                    </div>
                                                                    ${prod.productName}
                                                                </div>
                                                            </td>
                                                            <td style="font-weight: bold;">${prod.totalSales}</td>
                                                            <td style="color: var(--primary); font-weight: 600;">
                                                                <fmt:formatNumber value="${prod.revenue}"
                                                                    type="currency" currencySymbol="€" />
                                                            </td>
                                                            <td>
                                                                <span
                                                                    style="font-size: 0.9em; font-weight: 500; ${prod.conversionRate > 5 ? 'color: #10b981;' : 'color: #f59e0b;'}">
                                                                    <fmt:formatNumber value="${prod.conversionRate}"
                                                                        type="number" maxFractionDigits="1" />%
                                                                </span>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>

                                    <!-- Right Column: Real-time Feed -->
                                    <div class="card">
                                        <h3 style="margin-bottom: 20px;">Activités en Direct <span
                                                style="font-size:0.8rem; color: #ef4444; animation: pulse 1.5s infinite;">●
                                                Live</span></h3>
                                        <ul id="events-list" class="feed-list">
                                            <%-- Initial list item that gets cleared by JS --%>
                                                <li
                                                    style="color: var(--text-muted); text-align: center; padding: 20px;">
                                                    En attente de flux...</li>
                                        </ul>
                                    </div>
                                </div>
                            </c:when>

                            <%-- PRODUCTS VIEW --%>
                                <c:when test="${param.view == 'products'}">
                                    <div class="card">
                                        <table style="width: 100%;">
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Produit</th>
                                                    <th>Catégorie</th>
                                                    <th>Prix Unitaire</th>
                                                    <th>Stock</th>
                                                    <th>Statut</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <%-- Real Data for Products View --%>
                                                    <c:forEach items="${products}" var="p">
                                                        <tr>
                                                            <td>#${p.id}</td>
                                                            <td>
                                                                <div class="product-cell">
                                                                    <div class="product-icon"
                                                                        style="background-color: #f3f4f6; color: #374151;">
                                                                        <i class="fa-solid fa-box-open"></i>
                                                                    </div>
                                                                    ${p.name}
                                                                </div>
                                                            </td>
                                                            <td><span
                                                                    style="background: #e0e7ff; color: #4338ca; padding: 4px 8px; border-radius: 4px; font-size: 0.8em;">${p.category}</span>
                                                            </td>
                                                            <td>
                                                                <fmt:formatNumber value="${p.price}" type="currency"
                                                                    currencySymbol="€" />
                                                            </td>
                                                            <td>${p.stock}</td>
                                                            <td>
                                                                <c:choose>
                                                                    <c:when test="${p.stock > 10}">
                                                                        <span style="color: #10b981;">● En Stock</span>
                                                                    </c:when>
                                                                    <c:when test="${p.stock > 0}">
                                                                        <span style="color: #f59e0b;">● Faible</span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span style="color: #ef4444;">● Rupture</span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                            </tbody>
                                        </table>
                                    </div>
                                </c:when>

                                <%-- CLIENTS VIEW --%>
                                    <c:when test="${param.view == 'clients'}">
                                        <div class="card">
                                            <table style="width: 100%;">
                                                <thead>
                                                    <tr>
                                                        <th>Client</th>
                                                        <th>Email</th>
                                                        <th>Dernière Commande</th>
                                                        <th>Total Dépensé</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <%-- Mock Data for Clients View --%>
                                                        <c:forEach var="i" begin="1" end="8">
                                                            <tr>
                                                                <td>
                                                                    <div class="product-cell">
                                                                        <div class="feed-icon icon-blue">
                                                                            <i class="fa-solid fa-user"></i>
                                                                        </div>
                                                                        Client Numéro ${i}
                                                                    </div>
                                                                </td>
                                                                <td>client${i}@email.com</td>
                                                                <td>Il y a ${i} jours</td>
                                                                <td style="font-weight: bold;">${i * 120},50 €</td>
                                                            </tr>
                                                        </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>

                                        <div class="card" style="margin-top: 30px;">
                                            <h3>Recommandations pour vous (Démo: user1)</h3>
                                            <p style="color: var(--text-muted); margin-bottom: 20px;">Basées sur vos
                                                achats précédents</p>

                                            <c:if test="${empty recommendations}">
                                                <div
                                                    style="padding: 20px; text-align: center; color: var(--text-muted);">
                                                    Aucune recommandation disponible pour le moment (Faites des achats
                                                    pour activer l'IA)
                                                </div>
                                            </c:if>

                                            <c:if test="${not empty recommendations}">
                                                <table style="width: 100%;">
                                                    <thead>
                                                        <tr>
                                                            <th>Produit</th>
                                                            <th>Raison</th>
                                                            <th>Action</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:forEach items="${recommendations}" var="rec">
                                                            <tr>
                                                                <td>
                                                                    <div class="product-cell">
                                                                        <div class="product-icon"
                                                                            style="background-color: #fce7f3; color: #db2777;">
                                                                            <i
                                                                                class="fa-solid fa-wand-magic-sparkles"></i>
                                                                        </div>
                                                                        ${rec.productName}
                                                                    </div>
                                                                </td>
                                                                <td>
                                                                    <span
                                                                        style="background: #fdf4ff; color: #86198f; padding: 4px 12px; border-radius: 20px; font-size: 0.85em; font-weight: 500;">
                                                                        ${rec.reason}
                                                                    </span>
                                                                </td>
                                                                <td>
                                                                    <button
                                                                        style="background: var(--primary); color: white; border: none; padding: 8px 16px; border-radius: 6px; cursor: pointer;">
                                                                        Voir
                                                                    </button>
                                                                </td>
                                                            </tr>
                                                        </c:forEach>
                                                    </tbody>
                                                </table>
                                            </c:if>
                                        </div>
                                    </c:when>

                                    <%-- SETTINGS VIEW --%>
                                        <c:when test="${param.view == 'settings'}">
                                            <div class="grid-split">
                                                <div class="card">
                                                    <h3>Préférences Générales</h3>
                                                    <form
                                                        style="display: flex; flex-direction: column; gap: 15px; margin-top: 20px;">
                                                        <div>
                                                            <label
                                                                style="display: block; margin-bottom: 5px; font-weight: 500;">Nom
                                                                de l'application</label>
                                                            <input type="text" value="E-Commerce Analytics"
                                                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px;">
                                                        </div>
                                                        <div>
                                                            <label
                                                                style="display: block; margin-bottom: 5px; font-weight: 500;">Email
                                                                administrateur</label>
                                                            <input type="email" value="admin@ecommerce.com"
                                                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px;">
                                                        </div>
                                                        <div>
                                                            <label
                                                                style="display: block; margin-bottom: 5px; font-weight: 500;">Thème</label>
                                                            <select id="themeSelect"
                                                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px;">
                                                                <option value="dark">Sombre</option>
                                                                <option value="light">Clair</option>
                                                            </select>
                                                        </div>
                                                        <button type="button" id="saveSettingsBtn"
                                                            style="background: var(--primary); color: white; border: none; padding: 10px; border-radius: 6px; cursor: pointer; align-self: flex-start; margin-top: 10px;">Sauvegarder</button>
                                                    </form>
                                                </div>

                                                <script>
                                                    document.addEventListener('DOMContentLoaded', () => {
                                                        const themeSelect = document.getElementById('themeSelect');
                                                        const root = document.documentElement;

                                                        // Load saved theme
                                                        const savedTheme = localStorage.getItem('theme') || 'dark';
                                                        themeSelect.value = savedTheme;
                                                        applyTheme(savedTheme);

                                                        document.getElementById('saveSettingsBtn').addEventListener('click', () => {
                                                            const selectedTheme = themeSelect.value;
                                                            localStorage.setItem('theme', selectedTheme);
                                                            applyTheme(selectedTheme);
                                                            alert('Préférences sauvegardées !');
                                                        });

                                                        function applyTheme(theme) {
                                                            if (theme === 'light') {
                                                                root.style.setProperty('--bg-body', '#f1f5f9');
                                                                root.style.setProperty('--bg-card', '#ffffff');
                                                                root.style.setProperty('--text-main', '#0f172a');
                                                                root.style.setProperty('--text-muted', '#64748b');
                                                                root.style.setProperty('--border', '#e2e8f0');
                                                            } else {
                                                                root.style.setProperty('--bg-body', '#0f172a');
                                                                root.style.setProperty('--bg-card', '#1e293b');
                                                                root.style.setProperty('--text-main', '#f1f5f9');
                                                                root.style.setProperty('--text-muted', '#94a3b8');
                                                                root.style.setProperty('--border', '#334155');
                                                            }
                                                        }
                                                    });
                                                </script>
                                                <div class="card">
                                                    <h3>Sécurité</h3>
                                                    <p style="color: var(--text-muted); margin-bottom: 20px;">Gérez vos
                                                        clés API et accès.</p>
                                                    <div
                                                        style="background: #fef2f2; color: #991b1b; padding: 15px; border-radius: 8px; border: 1px solid #fee2e2;">
                                                        <i class="fa-solid fa-triangle-exclamation"></i> Zone Sensible
                                                    </div>
                                                </div>
                                            </div>
                                        </c:when>

                    </c:choose>
                </main>

                <!-- Scripts -->
                <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
                <script>
                    // Theme Logic - Global
                    (function () {
                        const root = document.documentElement;
                        const savedTheme = localStorage.getItem('theme') || 'dark';

                        function applyTheme(theme) {
                            if (theme === 'light') {
                                root.style.setProperty('--bg-body', '#f1f5f9');
                                root.style.setProperty('--bg-card', '#ffffff');
                                root.style.setProperty('--text-main', '#0f172a');
                                root.style.setProperty('--text-muted', '#64748b');
                                root.style.setProperty('--border', '#e2e8f0');
                            } else {
                                root.style.setProperty('--bg-body', '#0f172a');
                                root.style.setProperty('--bg-card', '#1e293b');
                                root.style.setProperty('--text-main', '#f1f5f9');
                                root.style.setProperty('--text-muted', '#94a3b8');
                                root.style.setProperty('--border', '#334155');
                            }
                        }

                        // Apply immediately
                        applyTheme(savedTheme);

                        // If we are on the settings page, hook up the form
                        const themeSelect = document.getElementById('themeSelect');
                        const saveBtn = document.getElementById('saveSettingsBtn');

                        if (themeSelect && saveBtn) {
                            themeSelect.value = savedTheme;
                            saveBtn.addEventListener('click', () => {
                                const selectedTheme = themeSelect.value;
                                localStorage.setItem('theme', selectedTheme);
                                applyTheme(selectedTheme);
                                alert('Préférences sauvegardées !');
                            });
                        }
                    })();

                    // Only run Chart logic if on the dashboard view
                    const canvas = document.getElementById('categoryChart');
                    if (canvas) {
                        const ctx = canvas.getContext('2d');
                        const categoryLabels = [
                            <c:forEach items="${categoryStats}" var="cat" varStatus="loop">
                                '${cat.category}'${!loop.last ? ',' : ''}
                            </c:forEach>
                        ];
                        const categoryData = [
                            <c:forEach items="${categoryStats}" var="cat" varStatus="loop">
                                ${cat.revenue}${!loop.last ? ',' : ''}
                            </c:forEach>
                        ];

                        new Chart(ctx, {
                            type: 'doughnut',
                            data: {
                                labels: categoryLabels,
                                datasets: [{
                                    data: categoryData,
                                    backgroundColor: [
                                        '#6366f1', '#ec4899', '#f59e0b', '#10b981', '#8b5cf6', '#3b82f6'
                                    ],
                                    borderWidth: 0,
                                    hoverOffset: 4
                                }]
                            },
                            options: {
                                responsive: true,
                                maintainAspectRatio: false,
                                cutout: '70%',
                                plugins: {
                                    legend: {
                                        position: 'right',
                                        labels: {
                                            usePointStyle: true,
                                            font: { family: 'Inter', size: 12 },
                                            padding: 20,
                                            color: '#94a3b8'
                                        }
                                    }
                                }
                            }
                        });
                    }

                    // SSE Logic
                    const eventList = document.getElementById('events-list');
                    if (eventList && !!window.EventSource) {
                        // Use absolute path for debugging
                        const streamUrl = 'http://localhost:8080/analytics-api/api/stream';
                        console.log("Connecting to EventSource at " + streamUrl);
                        const source = new EventSource(streamUrl);

                        source.onopen = function (e) {
                            console.log("EventSource connected!", e);
                        };

                        source.onmessage = function (e) {
                            console.log("Event received raw:", e.data);
                            let data;
                            try {
                                data = JSON.parse(e.data);
                                // Handle potential double encoding if the server sent a stringified string
                                if (typeof data === 'string') {
                                    data = JSON.parse(data);
                                }
                                console.log("Parsed data:", data);
                            } catch (err) {
                                console.error("JSON Parse Error", err, e.data);
                                return;
                            }

                            // Clear "waiting" message
                            if (eventList.children.length > 0 && eventList.children[0].innerText.includes("En attente")) {
                                eventList.innerHTML = "";
                            }

                            const li = document.createElement('li');
                            li.className = 'feed-item';

                            // Icon selection
                            let iconName = 'fa-eye';
                            let colorClass = 'icon-blue';
                            let text = '';

                            console.log("Processing event:", data);

                            if (data.type === 'BATCH_UPDATE') {
                                iconName = 'fa-bolt';
                                colorClass = 'icon-purple';
                                text = '<strong>Batch Reçu</strong> <span style="color:var(--text-muted)">- ' + data.count + ' événements traités</span>';
                            } else if (data.eventType) {
                                if (data.eventType === 'PURCHASE') {
                                    iconName = 'fa-bag-shopping';
                                    colorClass = 'icon-green';
                                }
                                // Use productId if category is missing
                                const detail = data.category || data.productId || 'Produit inconnu';
                                text = '<strong>' + data.eventType + '</strong> <span style="color:var(--text-muted)">- ' + detail + '</span>';
                            } else {
                                // Fallback for debugging
                                iconName = 'fa-circle-exclamation';
                                text = '<strong>Inconnu:</strong> <span style="color:red; font-size:0.8em;">' + JSON.stringify(data) + '</span>';
                            }

                            console.log("Icon:", iconName, "Color:", colorClass);

                            li.innerHTML =
                                '<div class="feed-icon ' + colorClass + '">' +
                                '<i class="fa-solid ' + iconName + '"></i>' +
                                '</div>' +
                                '<div style="display:flex; flex-direction:column; justify-content:center;">' + text + '</div>';

                            eventList.insertBefore(li, eventList.firstChild);
                            if (eventList.children.length > 20) eventList.removeChild(eventList.lastChild);
                        };

                        source.onerror = function (err) {
                            console.error("EventSource failed:", err);
                        };
                    }
                </script>
            </body>

            </html>