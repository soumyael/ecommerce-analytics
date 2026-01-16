package com.ecommerce.dashboard.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private com.ecommerce.dashboard.service.AnalyticsClientService analyticsService;

    @Override
    public void init() throws ServletException {
        this.analyticsService = new com.ecommerce.dashboard.service.AnalyticsClientService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.setAttribute("stats", analyticsService.getRevenueStats());
            req.setAttribute("topProducts", analyticsService.getTopProducts());
            req.setAttribute("categoryStats", analyticsService.getCategoryStats());
            req.setAttribute("products", analyticsService.getProducts());
            // Demo: Load recommendations for a specific user (e.g. user1)
            req.setAttribute("recommendations", analyticsService.getRecommendations("user1"));
        } catch (Exception e) {
            req.setAttribute("error", "Erreur lors du chargement des données.");
            e.printStackTrace();
        }

        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}
