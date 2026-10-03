# ETAPA 1: COMPILACION
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY . .
RUN mvn -f pom.xml clean package -DskipTests


# ETAPA 2: CREACION DE LA IMAGEN FINAL
FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
COPY --from=build /app/target/*.jar ./app.jar
EXPOSE 80
ENTRYPOINT ["java","-jar","app.jar"]