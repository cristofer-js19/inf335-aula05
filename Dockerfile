FROM eclipse-temurin:11-jdk-focal

WORKDIR /app

COPY src .

RUN javac main/java/br/unicamp/ic/inf335/HelloUnicamp.java

CMD ["java", "-classpath", "main/java", "br.unicamp.ic.inf335.HelloUnicamp"]