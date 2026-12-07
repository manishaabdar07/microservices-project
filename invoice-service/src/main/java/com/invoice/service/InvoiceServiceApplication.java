package com.invoice.service;

import co.elastic.apm.attach.ElasticApmAttacher;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

import java.util.Map;


@SpringBootApplication
public class InvoiceServiceApplication {
	public static void main(String[] args) {
		// Start the Elastic APM agent before Spring. Set ELASTIC_APM_ENABLED=false to skip it,
		// and ELASTIC_APM_SERVER_URL to override the APM Server address (e.g. in Docker).
		if (!"false".equalsIgnoreCase(System.getenv("ELASTIC_APM_ENABLED"))) {
			ElasticApmAttacher.attach(Map.of(
					"service_name", "invoice-service",
					"server_url", System.getenv().getOrDefault("ELASTIC_APM_SERVER_URL", "http://localhost:8200"),
					"application_packages", "com.invoice.service",
					"environment", System.getenv().getOrDefault("ELASTIC_APM_ENVIRONMENT", "local")
			));
		}
		SpringApplication.run(InvoiceServiceApplication.class, args);
	}
}
