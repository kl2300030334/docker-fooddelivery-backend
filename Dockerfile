# syntax=docker/dockerfile:1

# ---------- Build stage ----------
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app

# Leverage Maven cache by copying pom first
COPY pom.xml .
RUN mvn -q -e -B -DskipTests dependency:go-offline

# Copy source and build
COPY src ./src
COPY src/main/resources/application.properties ./src/main/resources/application.properties
RUN mvn -q -e -B -DskipTests package

# ---------- Runtime stage ----------
FROM eclipse-temurin:17-jre
WORKDIR /app

# Create non-root user
RUN useradd -ms /bin/bash appuser

# Copy jar
COPY --from=build /app/target/*.jar app.jar

# Create uploads dir used by the app
RUN mkdir -p /app/uploads && chown -R appuser:appuser /app

USER appuser

ENV JAVA_OPTS=""
ENV SERVER_PORT=8085
EXPOSE 8085

ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar /app/app.jar --server.port=${SERVER_PORT}"]


