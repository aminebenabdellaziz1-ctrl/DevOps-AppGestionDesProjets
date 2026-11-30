# Image de base Java 17 légère
FROM eclipse-temurin:17-jre-alpine

# Métadonnées
LABEL maintainer="benabdellaziz"
LABEL app="appgestion-backend"

# Répertoire de travail
WORKDIR /app

# Copie du livrable JAR
COPY target/*.jar app.jar

# Exposition du port de l application Spring Boot
EXPOSE 8080

# Variables d environnement pour la connexion MySQL
ENV SPRING_DATASOURCE_URL=jdbc:mysql://mysql-db:3306/appgestion?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true
ENV SPRING_DATASOURCE_USERNAME=root
ENV SPRING_DATASOURCE_PASSWORD=root123
ENV SPRING_JPA_HIBERNATE_DDL_AUTO=update

# Point d entrée pour lancer l application
ENTRYPOINT ["java", "-jar", "app.jar"]
