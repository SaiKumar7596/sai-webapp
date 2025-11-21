# Stage 1: Build WAR
FROM maven:3.9.6-eclipse-temurin-17 AS builder
WORKDIR /workspace
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -DskipTests

# Stage 2: Tomcat Runtime
FROM tomcat:9.0-jdk17

RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=builder /workspace/target/sai-webapp-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/sai-webapp.war

EXPOSE 8080
CMD ["catalina.sh", "run"]

