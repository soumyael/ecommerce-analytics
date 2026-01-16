package com.ecommerce.test;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.concurrent.Flow;
import java.nio.ByteBuffer;
import java.util.List;

public class SSETestClient {
    public static void main(String[] args) {
        System.out.println("Starting SSE Test Client...");
        HttpClient client = HttpClient.newHttpClient();

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create("http://localhost:8080/analytics-api/api/stream"))
                .header("Accept", "text/event-stream")
                .build();

        System.out.println("Connecting to SSE Stream...");

        try {
            client.sendAsync(request, HttpResponse.BodyHandlers.ofLines())
                    .thenAccept(response -> {
                        System.out.println("Connected! Status: " + response.statusCode());
                        response.body().forEach(line -> {
                            if (!line.isEmpty()) {
                                System.out.println("Received: " + line);
                            }
                        });
                    })
                    .join(); // Wait indefinitely
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
