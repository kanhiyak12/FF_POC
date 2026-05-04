# Use the official OpenJDK 17 base image with Alpine Linux
FROM mcr.microsoft.com/openjdk/jdk:21-ubuntu

# Set the working directory in the container
WORKDIR /app

COPY build/libs/home-services-audio.jar /app/home-services-audio.jar
# COPY src/main/resources/certs.json /app/

# Expose the port that your Spring  application is listening on (if applicable)
EXPOSE 8082

# Set the entry point for the container
ENTRYPOINT ["java", "-jar", "home-services-audio.jar"]
