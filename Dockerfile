# syntax=docker/dockerfile:1
FROM maven:3.9.11-eclipse-temurin-21-alpine AS build
WORKDIR /build
COPY pom.xml .
COPY src/ ./src
RUN mvn clean package -DskipTests


FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY --from=build  /build/target/spring-petclinic-rest-3.4.3.jar ./app.jar
ENTRYPOINT ["java"]
CMD ["-jar", "/app/app.jar"]

EXPOSE 9966


