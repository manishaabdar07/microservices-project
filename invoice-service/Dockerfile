# syntax=docker/dockerfile:1
# Builds invoice-service from source and runs it. Used by infra/docker-compose.yml.

# ---- build stage: compile the Spring Boot jar with the project's Gradle wrapper ----
FROM eclipse-temurin:17-jdk AS build
WORKDIR /workspace
COPY gradlew settings.gradle build.gradle ./
COPY gradle gradle
RUN sed -i 's/\r$//' gradlew && chmod +x gradlew
COPY src src
# The cache mount keeps downloaded Gradle and dependencies between builds.
RUN --mount=type=cache,id=gradle-invoice-service,target=/root/.gradle     ./gradlew bootJar -x test --no-daemon --console=plain  && find build/libs -name '*.jar' ! -name '*-plain.jar' -exec cp {} app.jar \;

# ---- run stage ----
# A JDK (not a JRE) is needed: the Elastic APM agent attaches itself at startup
# (ElasticApmAttacher in main()), which uses the JDK's attach API.
FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY --from=build /workspace/app.jar app.jar
EXPOSE 7002
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
