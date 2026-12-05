# ===== STAGE 1: Build =====
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn -B -DskipTests=false package && ls -la target


# ===== STAGE 2: Runtime =====
FROM eclipse-temurin:17.0.2_8-jre
WORKDIR /app

COPY --from=build /app/target/*.jar /app/app.jar

ENTRYPOINT ["java","-cp","/app/app.jar","com.example.cicd.App"]
