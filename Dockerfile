FROM eclipse-temurin:25-jdk AS build
WORKDIR /build
COPY mvnw pom.xml ./
COPY .mvn .mvn
RUN ./mvnw -B -q dependency:go-offline
COPY src src
RUN ./mvnw -B -q package -DskipTests

FROM eclipse-temurin:25-jre
WORKDIR /app
RUN useradd --system fiambre
COPY --from=build /build/target/fiambre-*.jar fiambre.jar
USER fiambre
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "fiambre.jar"]
