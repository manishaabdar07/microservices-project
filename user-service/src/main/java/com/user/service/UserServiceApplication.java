package com.user.service;

import co.elastic.apm.attach.ElasticApmAttacher;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.openfeign.EnableFeignClients;
import org.springframework.retry.annotation.EnableRetry;

import java.util.Map;


@EnableFeignClients("com.user.service.client")
@SpringBootApplication
public class UserServiceApplication {

	public static void main(String[] args) {
		// Start the Elastic APM agent before Spring. Set ELASTIC_APM_ENABLED=false to skip it,
		// and ELASTIC_APM_SERVER_URL to override the APM Server address (e.g. in Docker).
		if (!"false".equalsIgnoreCase(System.getenv("ELASTIC_APM_ENABLED"))) {
			ElasticApmAttacher.attach(Map.of(
					"service_name", "user-service",
					"server_url", System.getenv().getOrDefault("ELASTIC_APM_SERVER_URL", "http://localhost:8200"),
					"application_packages", "com.user.service",
					"environment", System.getenv().getOrDefault("ELASTIC_APM_ENVIRONMENT", "local")
			));
		}
		SpringApplication.run(UserServiceApplication.class, args);
	}

}
