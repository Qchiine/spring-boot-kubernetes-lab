# Image de l'etape 2 de l'enonce.
# Build : le JAR est produit sur la machine hote (mvn package), puis copie.
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app
COPY target/demo-k8s.jar app.jar

EXPOSE 8080

# Limites memoire adaptees a un pod : evite que la JVM lise la RAM du noeud
ENV JAVA_OPTS="-XX:MaxRAMPercentage=70 -XX:+UseSerialGC"

ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar app.jar"]
