# Primeira etapa: utiliza Maven e JDK 21 para compilar a aplicação.
FROM maven:3.8.8-eclipse-temurin-21 AS build

# Define o diretório de trabalho dentro do container.
WORKDIR /app

# Copia os arquivos do projeto para dentro do container.
COPY . .

# Limpa os arquivos de compilações anteriores e gera o JAR.
# -DskipTests ignora a execução dos testes automatizados.
RUN mvn clean install -DskipTests


# Segunda etapa: utiliza Java 21 para executar a aplicação.
FROM eclipse-temurin:21-jdk

# Define o diretório de trabalho da aplicação.
WORKDIR /app

# Copia o JAR gerado na etapa de compilação para a imagem final.
COPY --from=build /app/target/*.jar /app/bff-agendador-tarefas.jar

# Informa que a aplicação utiliza a porta 8083.
EXPOSE 8083

# Inicia a aplicação utilizando o arquivo JAR.
CMD ["java", "-jar", "/app/bff-agendador-tarefas.jar"]
