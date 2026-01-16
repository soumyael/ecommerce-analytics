package com.ecommerce.analytics.api;

import com.ecommerce.analytics.model.Event;
import com.ecommerce.analytics.repository.EventRepository;
import com.ecommerce.analytics.repository.ProductRepository;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.util.List;
import java.util.Map;

@Path("/")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class AnalyticsResource {

    @Inject
    private EventRepository repository;

    @Inject
    private ProductRepository productRepository;

    @jakarta.ws.rs.core.Context
    private jakarta.ws.rs.sse.Sse sse;
    private static jakarta.ws.rs.sse.SseBroadcaster broadcaster;

    @jakarta.annotation.PostConstruct
    public void init() {
        // Broadcaster needs to be initialized once.
    }

    private synchronized void broadcast(Object data) {
        if (broadcaster != null && sse != null) {
            try {
                // Explicitly serialize to ensure JSON format
                String json = new com.fasterxml.jackson.databind.ObjectMapper().writeValueAsString(data);
                jakarta.ws.rs.sse.OutboundSseEvent event = sse.newEventBuilder()
                        .name("message")
                        .mediaType(MediaType.APPLICATION_JSON_TYPE)
                        .data(String.class, json)
                        .build();
                broadcaster.broadcast(event);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @GET
    @Path("/stream")
    @Produces(MediaType.SERVER_SENT_EVENTS)
    public void listen(@jakarta.ws.rs.core.Context jakarta.ws.rs.sse.SseEventSink eventSink) {
        if (broadcaster == null) {
            broadcaster = sse.newBroadcaster();
        }
        broadcaster.register(eventSink);
    }

    @GET
    @Path("/products")
    public Response getProducts() {
        return Response.ok(productRepository.findAll()).build();
    }

    @POST
    @Path("/events")
    public Response ingestEvent(Event event) {
        if (event.getTimestamp() == null) {
            event.setTimestamp(System.currentTimeMillis());
        }
        repository.save(event);

        // Decrement stock if PURCHASE
        if ("PURCHASE".equalsIgnoreCase(event.getEventType())) {
            productRepository.decrementStock(event.getProductId(),
                    event.getQuantity() != null ? event.getQuantity() : 1);
        }

        broadcast(event);
        return Response.ok(Map.of("status", "saved", "eventId", event.getEventId())).build();
    }

    @POST
    @Path("/events/batch")
    public Response ingestBatch(List<Event> events) {
        long start = System.currentTimeMillis();
        repository.saveBatch(events);

        // Decrement stock for batch and broadcast interesting events
        int i = 0;
        for (Event e : events) {
            boolean vital = false;
            if ("PURCHASE".equalsIgnoreCase(e.getEventType())) {
                productRepository.decrementStock(e.getProductId(), e.getQuantity() != null ? e.getQuantity() : 1);
                vital = true;
            }

            // Broadcast all purchases and 10% of views to keep feed alive but not flooded
            if (vital || (i % 10 == 0)) {
                broadcast(e);
            }
            i++;
        }

        // Broadcast a summary (kept for stats update trigger)
        broadcast(Map.of("type", "BATCH_UPDATE", "count", events.size()));
        long duration = System.currentTimeMillis() - start;
        return Response.ok(Map.of("status", "batch_saved", "count", events.size(), "duration_ms", duration)).build();
    }

    @GET
    @Path("/products/top")
    public Response getTopProducts(@QueryParam("limit") @DefaultValue("10") int limit) {
        List<Map<String, Object>> top = repository.getTopProducts(limit);
        return Response.ok(top).build();
    }

    @GET
    @Path("/stats/categories")
    public Response getCategoryStats() {
        return Response.ok(repository.getCategoryStats()).build();
    }

    @GET
    @Path("/stats/revenue")
    public Response getRevenueStats() {
        Map<String, Object> stats = repository.getRevenueStats();
        return Response.ok(stats).build();
    }

    @GET
    @Path("/health")
    public Response health() {
        return Response.ok("OK").build();
    }
}
