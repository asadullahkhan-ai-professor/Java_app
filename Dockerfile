#----Stage 1 : Build Stage only -----
FROM maven:3.9 AS builder
WORKDIR /app
copy . .
RUN mvn clean package -DskipTests=true

#---Stage 2 : Execute jar file from stage

FROM openjdk:17-jdk-slim
WORKDIR /app
COPY --from=builder /app/target/*.jar /app/testing_app.jar
CMD ["java", "-jar", "testing_app.jar"]
