package com.api.gateway;

import co.elastic.apm.attach.ElasticApmAttacher;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import reactor.core.publisher.Hooks;

import java.util.Map;

@SpringBootApplication
public class ApiGatewayApplication {

	public static void main(String[] args) {
		// Start the Elastic APM agent before Spring. Set ELASTIC_APM_ENABLED=false to skip it,
		// and ELASTIC_APM_SERVER_URL to override the APM Server address (e.g. in Docker).
		if (!"false".equalsIgnoreCase(System.getenv("ELASTIC_APM_ENABLED"))) {
			ElasticApmAttacher.attach(Map.of(
					"service_name", "api-gateway",
					"server_url", System.getenv().getOrDefault("ELASTIC_APM_SERVER_URL", "http://localhost:8200"),
					"application_packages", "com.api.gateway",
					"environment", System.getenv().getOrDefault("ELASTIC_APM_ENVIRONMENT", "local")
			));
		}
		Hooks.enableAutomaticContextPropagation();
		SpringApplication.run(ApiGatewayApplication.class, args);
	}

}
