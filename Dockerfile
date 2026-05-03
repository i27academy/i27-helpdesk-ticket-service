# =====================================================
# 🧱 STAGE 1 — Build
# =====================================================
FROM maven:3.9.6-eclipse-temurin-17 AS builder

WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src

RUN mvn clean package -DskipTests

# =====================================================
# 🚀 STAGE 2 — Runtime
# =====================================================
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copy the built jar (works even if jar name changes)
COPY --from=builder /app/target/*.jar app.jar

# Ticket service port (doc-only)
EXPOSE 8082

# Safe defaults (not environment-specific)
ENV JAVA_OPTS="-Xms256m -Xmx512m"

ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]