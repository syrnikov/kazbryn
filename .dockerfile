FROM eclipse-temurin:8-jre
WORKDIR /app
COPY server/server.jar server.properties ./
CMD ["sh", "-c", "cp /app/server.jar /data/server.jar && cp -n /app/server.properties /data/ ; cd /data && exec java -Xms256M -Xmx512M -jar server.jar nogui"]