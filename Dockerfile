FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY gradlew build.gradle settings.gradle ./
COPY gradle ./gradle
COPY src ./src
RUN ./gradlew --no-daemon bootJar

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/build/libs/DistributedCacheCatalogService-0.0.1-SNAPSHOT.jar app.jar
USER 10001
CMD ["sh", "-c", "exec java -jar app.jar --server.port=${PORT:-8080}"]
