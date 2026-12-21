# ---- Build stage: compile the app into a single .jar ----
FROM eclipse-temurin:25-jdk AS build
WORKDIR /app
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -B -q dependency:go-offline
COPY src/ src/
RUN ./mvnw -B -q package -DskipTests

# ---- Run stage: only Java + the jar (smaller image) ----
FROM eclipse-temurin:25-jre
WORKDIR /app
RUN useradd --system --uid 1001 movieapp && mkdir -p /app/uploads && chown movieapp /app/uploads
COPY --from=build /app/target/*.jar app.jar
USER movieapp
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
