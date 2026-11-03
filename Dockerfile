# Stage 1: Build
FROM eclipse-temurin:17-jdk AS build

WORKDIR /app

COPY . .

RUN chmod +x mvnw

RUN ./mvnw clean package -DskipTests


# Stage 2: Runtime
FROM eclipse-temurin:17-jre

RUN useradd -m appuser

WORKDIR /app

COPY --from=build /app/target/apidereservas-0.0.1-SNAPSHOT.jar app.jar

RUN chown appuser:appuser app.jar

USER appuser

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]