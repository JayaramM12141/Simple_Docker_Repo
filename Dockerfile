# 1️⃣ Start from a lightweight Java runtime image
FROM eclipse-temurin:17-jre-jammy

# 2️⃣ Create a non-root user for security
RUN useradd -m appuser

# 3️⃣ Set the working directory inside the container
WORKDIR /home/appuser

# 4️⃣ Copy your JAR file into the container
#    (Make sure the JAR name matches your actual file name)
COPY app.jar app.jar

# 5️⃣ Expose the port your Spring Boot app runs on
#    By default, Spring Boot uses 8080
EXPOSE 8080

# 6️⃣ Optional: allow custom Java options (like memory limits)
ENV JAVA_OPTS=""

# 7️⃣ Switch to non-root user
USER appuser

# 8️⃣ Start the application
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
