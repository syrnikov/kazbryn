FROM eclipse-temurin:17-jre
WORKDIR /app
COPY server/server.jar ./
CMD ["sh", "-c", "cp /app/server.jar /data/server.jar && cd /data && exec java -Xms256M -Xmx512M -jar server.jar nogui"]