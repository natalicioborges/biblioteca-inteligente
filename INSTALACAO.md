# 📦 Guia de Instalação - Biblioteca Inteligente

Este guia fornece instruções detalhadas para instalar e configurar o sistema **Biblioteca Inteligente** em diferentes ambientes.

## 📋 Índice

1. [Requisitos do Sistema](#requisitos-do-sistema)
2. [Instalação do Java](#instalação-do-java)
3. [Instalação do Maven](#instalação-do-maven)
4. [Instalação do MySQL](#instalação-do-mysql)
5. [Configuração do Projeto](#configuração-do-projeto)
6. [Execução do Sistema](#execução-do-sistema)
7. [Solução de Problemas](#solução-de-problemas)

---

## 🖥️ Requisitos do Sistema

### Hardware Mínimo
- **Processador**: Dual Core 2.0 GHz
- **Memória RAM**: 4 GB
- **Espaço em Disco**: 500 MB livres

### Software Necessário
- **Java JDK**: 11 ou superior
- **Maven**: 3.6 ou superior
- **MySQL**: 8.0 ou superior
- **Navegador Web**: Chrome, Firefox, Edge ou Safari (versões recentes)

---

## ☕ Instalação do Java

### Windows

1. Acesse o site oficial da Oracle: https://www.oracle.com/java/technologies/downloads/
2. Baixe o **JDK 11** ou superior (Windows x64 Installer)
3. Execute o instalador e siga as instruções
4. Configure as variáveis de ambiente:
   - Adicione `JAVA_HOME` apontando para o diretório de instalação do JDK
   - Adicione `%JAVA_HOME%\bin` ao PATH

5. Verifique a instalação:
```cmd
java -version
javac -version
```

### Linux (Ubuntu/Debian)

```bash
sudo apt update
sudo apt install openjdk-11-jdk
java -version
```

### macOS

```bash
brew install openjdk@11
java -version
```

---

## 🔨 Instalação do Maven

### Windows

1. Acesse: https://maven.apache.org/download.cgi
2. Baixe o arquivo `apache-maven-x.x.x-bin.zip`
3. Extraia para `C:\Program Files\Apache\maven`
4. Configure as variáveis de ambiente:
   - Adicione `MAVEN_HOME` apontando para o diretório do Maven
   - Adicione `%MAVEN_HOME%\bin` ao PATH

5. Verifique a instalação:
```cmd
mvn -version
```

### Linux (Ubuntu/Debian)

```bash
sudo apt update
sudo apt install maven
mvn -version
```

### macOS

```bash
brew install maven
mvn -version
```

---

## 🗄️ Instalação do MySQL

### Windows

1. Acesse: https://dev.mysql.com/downloads/installer/
2. Baixe o **MySQL Installer**
3. Execute o instalador e escolha **Developer Default**
4. Configure a senha do usuário **root**
5. Conclua a instalação

### Linux (Ubuntu/Debian)

```bash
sudo apt update
sudo apt install mysql-server
sudo mysql_secure_installation
```

### macOS

```bash
brew install mysql
brew services start mysql
mysql_secure_installation
```

### Verificar Instalação

```bash
mysql --version
mysql -u root -p
```

---

## ⚙️ Configuração do Projeto

### 1. Baixar o Projeto

Se você recebeu o projeto em um arquivo ZIP:

```bash
unzip biblioteca-inteligente.zip
cd biblioteca-inteligente
```

Se está usando Git:

```bash
git clone <url-do-repositorio>
cd biblioteca-inteligente
```

### 2. Criar o Banco de Dados

Acesse o MySQL:

```bash
mysql -u root -p
```

Execute os comandos:

```sql
CREATE DATABASE biblioteca_inteligente
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE biblioteca_inteligente;
```

Saia do MySQL:

```sql
EXIT;
```

### 3. Importar Dados de Exemplo (Opcional)

Para importar os dados de exemplo (usuários, livros e empréstimos):

```bash
mysql -u root -p biblioteca_inteligente < database.sql
```

### 4. Configurar Credenciais do Banco

Edite o arquivo `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/biblioteca_inteligente
spring.datasource.username=root
spring.datasource.password=SUA_SENHA_AQUI
```

**⚠️ IMPORTANTE**: Substitua `SUA_SENHA_AQUI` pela senha do seu MySQL!

---

## 🚀 Execução do Sistema

### Opção 1: Via Maven (Linha de Comando)

No diretório raiz do projeto:

```bash
mvn clean install
mvn spring-boot:run
```

### Opção 2: Via IDE (Eclipse)

1. Abra o Eclipse
2. Vá em **File > Import > Maven > Existing Maven Projects**
3. Selecione o diretório do projeto
4. Clique em **Finish**
5. Aguarde o Eclipse baixar as dependências
6. Clique com o botão direito em `BibliotecaInteligenteApplication.java`
7. Selecione **Run As > Java Application**

### Opção 3: Via IDE (IntelliJ IDEA)

1. Abra o IntelliJ IDEA
2. Vá em **File > Open**
3. Selecione o diretório do projeto
4. Aguarde o IntelliJ importar o projeto Maven
5. Clique com o botão direito em `BibliotecaInteligenteApplication.java`
6. Selecione **Run 'BibliotecaInteligenteApplication'**

### Acessar o Sistema

Após iniciar a aplicação, abra o navegador e acesse:

```
http://localhost:8080
```

Você verá a página inicial da Biblioteca Inteligente!

---

## 🔧 Solução de Problemas

### Erro: "Port 8080 is already in use"

**Solução 1**: Mude a porta no `application.properties`:

```properties
server.port=8081
```

**Solução 2**: Encerre o processo que está usando a porta 8080.

### Erro: "Access denied for user 'root'@'localhost'"

**Causa**: Senha incorreta do MySQL.

**Solução**: Verifique a senha no arquivo `application.properties`.

### Erro: "Unknown database 'biblioteca_inteligente'"

**Causa**: Banco de dados não foi criado.

**Solução**: Execute os comandos SQL para criar o banco:

```bash
mysql -u root -p
CREATE DATABASE biblioteca_inteligente;
EXIT;
```

### Erro: "Could not find or load main class"

**Causa**: Projeto não foi compilado corretamente.

**Solução**: Execute:

```bash
mvn clean install
```

### Erro: "Failed to configure a DataSource"

**Causa**: Configurações do banco de dados incorretas.

**Solução**: Verifique as configurações em `application.properties`:
- URL do banco
- Usuário
- Senha
- Driver do MySQL

### Páginas JSP não estão sendo encontradas (404)

**Causa**: Dependências JSP não foram carregadas.

**Solução**: Verifique se as dependências `tomcat-embed-jasper` e `jstl` estão no `pom.xml`.

### Erro: "java.lang.ClassNotFoundException: jakarta.servlet.jsp.jstl"

**Causa**: Dependências JSTL ausentes.

**Solução**: Execute:

```bash
mvn clean install -U
```

### Banco de dados não cria as tabelas automaticamente

**Causa**: Configuração do Hibernate incorreta.

**Solução**: Verifique no `application.properties`:

```properties
spring.jpa.hibernate.ddl-auto=update
```

### Caracteres especiais aparecem incorretamente

**Causa**: Encoding incorreto.

**Solução**: Verifique o charset no `application.properties`:

```properties
spring.http.encoding.charset=UTF-8
spring.http.encoding.enabled=true
```

---

## 📞 Suporte

Se você encontrar problemas não listados aqui:

1. Verifique os logs da aplicação no console
2. Verifique os logs do MySQL
3. Certifique-se de que todas as dependências foram instaladas corretamente
4. Verifique se as portas necessárias (8080, 3306) estão livres

---

## ✅ Checklist de Instalação

Antes de executar o sistema, verifique:

- [ ] Java JDK 11+ instalado e configurado
- [ ] Maven 3.6+ instalado e configurado
- [ ] MySQL 8.0+ instalado e rodando
- [ ] Banco de dados `biblioteca_inteligente` criado
- [ ] Credenciais do MySQL configuradas em `application.properties`
- [ ] Dependências Maven baixadas (`mvn clean install`)
- [ ] Porta 8080 disponível

---

**Pronto!** Agora você está pronto para usar a Biblioteca Inteligente! 🎉

