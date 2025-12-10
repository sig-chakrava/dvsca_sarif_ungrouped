# Damn Vulnerable SCA - Java Dockerfile
# Contains deliberately vulnerable Java base image and packages
# DO NOT USE IN PRODUCTION!

# Vulnerable base images - choose one:
# FROM openjdk:8u181-jdk-alpine  # Very old JDK 8
# FROM openjdk:11.0.4-jdk-slim   # Older JDK 11
FROM amazoncorretto:8u292
# Contains older Java version with known vulnerabilities

LABEL maintainer="SCAGoat Team"
LABEL description="Vulnerable Java/Spring application for SCA testing"
LABEL warning="DO NOT USE IN PRODUCTION"

# Install Maven with potential vulnerabilities
RUN yum install -y \
    maven-3.6.0 \
    wget \
    unzip \
    && yum clean all

WORKDIR /app

# Copy Maven configuration
COPY backend/pom.xml ./
COPY backend/build.gradle ./

# Download vulnerable dependencies
RUN mvn dependency:go-offline -B || true

# Copy source code
COPY backend/src ./src

# Build with vulnerable dependencies
RUN mvn package -DskipTests -B || true

# Alternative: Download specific vulnerable JARs directly
RUN mkdir -p /app/libs && \
    wget -q -O /app/libs/log4j-core-2.14.1.jar \
        https://repo1.maven.org/maven2/org/apache/logging/log4j/log4j-core/2.14.1/log4j-core-2.14.1.jar && \
    wget -q -O /app/libs/jackson-databind-2.9.10.jar \
        https://repo1.maven.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.9.10/jackson-databind-2.9.10.jar && \
    wget -q -O /app/libs/commons-collections-3.2.1.jar \
        https://repo1.maven.org/maven2/commons-collections/commons-collections/3.2.1/commons-collections-3.2.1.jar && \
    wget -q -O /app/libs/snakeyaml-1.30.jar \
        https://repo1.maven.org/maven2/org/yaml/snakeyaml/1.30/snakeyaml-1.30.jar

# Vulnerable environment variables
ENV JAVA_OPTS="-Dcom.sun.jndi.ldap.object.trustURLCodebase=true"
ENV LOG4J_FORMAT_MSG_NO_LOOKUPS=false
ENV SPRING_PROFILES_ACTIVE=dev

# Expose Spring Boot port
EXPOSE 8080

# Run vulnerable application
CMD ["java", "-jar", "target/springboot-app-0.0.1-SNAPSHOT.jar"]
