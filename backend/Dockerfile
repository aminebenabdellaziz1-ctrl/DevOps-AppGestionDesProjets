FROM eclipse-temurin:25-jre

WORKDIR /app

COPY target/backend-1.0.0.jar app.jar

EXPOSE 8088

ENTRYPOINT ["java", "-jar", "app.jar"]
