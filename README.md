# 📚 Biblioteca Inteligente

Sistema web completo para gerenciamento de biblioteca escolar, desenvolvido com **Spring Boot**, **JSP**, **Bootstrap 5** e **MySQL**.

## 🎯 Sobre o Projeto

A **Biblioteca Inteligente** é um sistema de gerenciamento de biblioteca que permite o controle completo de livros, usuários e empréstimos. O projeto foi desenvolvido como **Projeto Integrador** para demonstrar habilidades em desenvolvimento web full-stack com Java.

### Funcionalidades Principais

- ✅ **Autenticação de Usuários**: Login e cadastro com dois tipos de perfil (Aluno e Bibliotecário)
- ✅ **Gerenciamento de Livros**: CRUD completo (Cadastrar, Listar, Editar, Excluir)
- ✅ **Sistema de Empréstimos**: Registro de empréstimos e devoluções
- ✅ **Busca Inteligente**: Pesquisa por título, autor ou categoria
- ✅ **Controle de Status**: Livros disponíveis e emprestados
- ✅ **Interface Responsiva**: Design moderno com Bootstrap 5
- ✅ **Histórico de Empréstimos**: Consulta de empréstimos por usuário

## 🛠️ Tecnologias Utilizadas

### Backend
- **Java 11+**
- **Spring Boot 3.2.0**
- **Spring Data JPA**
- **Spring MVC**
- **Maven**

### Frontend
- **JSP (JavaServer Pages)**
- **HTML5**
- **CSS3**
- **JavaScript**
- **Bootstrap 5.3.0**
- **Bootstrap Icons**

### Banco de Dados
- **MySQL 8.0+**

### Arquitetura
- **MVC (Model-View-Controller)**
- **POO (Programação Orientada a Objetos)**
- **Repository Pattern**
- **Service Layer**

## 📋 Pré-requisitos

Antes de executar o projeto, certifique-se de ter instalado:

- **Java JDK 11** ou superior
- **Maven 3.6+**
- **MySQL 8.0+**
- **IDE** (Eclipse, IntelliJ IDEA ou VS Code)

## 🚀 Como Executar o Projeto

### 1. Clonar o Repositório

```bash
git clone <url-do-repositorio>
cd biblioteca-inteligente
```

### 2. Configurar o Banco de Dados

#### Criar o banco de dados MySQL:

```bash
mysql -u root -p
```

```sql
CREATE DATABASE biblioteca_inteligente;
```

#### Importar os dados de exemplo (opcional):

```bash
mysql -u root -p biblioteca_inteligente < database.sql
```

### 3. Configurar as Credenciais do Banco

Edite o arquivo `src/main/resources/application.properties` e ajuste as credenciais:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/biblioteca_inteligente
spring.datasource.username=root
spring.datasource.password=SUA_SENHA_AQUI
```

### 4. Compilar o Projeto

```bash
mvn clean install
```

### 5. Executar a Aplicação

```bash
mvn spring-boot:run
```

Ou execute a classe principal `BibliotecaInteligenteApplication.java` pela IDE.

### 6. Acessar o Sistema

Abra o navegador e acesse:

```
http://localhost:8080
```

## 👥 Usuários de Teste

Se você importou os dados de exemplo, pode usar estas credenciais:

### Bibliotecário
- **Email**: admin@biblioteca.com
- **Senha**: admin123

### Alunos
- **Email**: joao@aluno.com | **Senha**: 123456
- **Email**: maria@aluno.com | **Senha**: 123456
- **Email**: pedro@aluno.com | **Senha**: 123456

## 📁 Estrutura do Projeto

```
biblioteca-inteligente/
├── src/
│   ├── main/
│   │   ├── java/com/biblioteca/
│   │   │   ├── controller/          # Controladores MVC
│   │   │   │   ├── HomeController.java
│   │   │   │   ├── UsuarioController.java
│   │   │   │   ├── LivroController.java
│   │   │   │   └── EmprestimoController.java
│   │   │   ├── model/               # Entidades JPA
│   │   │   │   ├── Usuario.java
│   │   │   │   ├── Livro.java
│   │   │   │   └── Emprestimo.java
│   │   │   ├── repository/          # Repositórios Spring Data
│   │   │   │   ├── UsuarioRepository.java
│   │   │   │   ├── LivroRepository.java
│   │   │   │   └── EmprestimoRepository.java
│   │   │   ├── service/             # Lógica de negócio
│   │   │   │   ├── UsuarioService.java
│   │   │   │   ├── LivroService.java
│   │   │   │   └── EmprestimoService.java
│   │   │   └── BibliotecaInteligenteApplication.java
│   │   ├── resources/
│   │   │   ├── application.properties
│   │   │   └── static/
│   │   │       ├── css/
│   │   │       │   └── style.css
│   │   │       └── js/
│   │   │           └── script.js
│   │   └── webapp/WEB-INF/jsp/      # Views JSP
│   │       ├── index.jsp
│   │       ├── login.jsp
│   │       ├── cadastro.jsp
│   │       ├── livros.jsp
│   │       ├── livro-form.jsp
│   │       ├── livro-detalhes.jsp
│   │       ├── emprestimos.jsp
│   │       ├── emprestimo-form.jsp
│   │       └── perfil.jsp
├── database.sql                     # Script SQL
├── pom.xml                          # Dependências Maven
└── README.md                        # Este arquivo
```

## 🔐 Níveis de Acesso

### Aluno
- Visualizar livros disponíveis
- Buscar livros
- Ver seus próprios empréstimos
- Editar seu perfil

### Bibliotecário
- Todas as funcionalidades do Aluno
- Cadastrar, editar e excluir livros
- Registrar empréstimos
- Registrar devoluções
- Ver todos os empréstimos do sistema
- Gerenciar usuários

## 📊 Modelo de Dados

### Entidade Usuario
- `id`: Identificador único
- `nome`: Nome completo
- `email`: Email (único)
- `senha`: Senha do usuário
- `tipo`: ALUNO ou BIBLIOTECARIO

### Entidade Livro
- `id`: Identificador único
- `titulo`: Título do livro
- `autor`: Nome do autor
- `ano`: Ano de publicação
- `categoria`: Categoria do livro
- `status`: DISPONIVEL ou EMPRESTADO

### Entidade Emprestimo
- `id`: Identificador único
- `usuario_id`: Referência ao usuário
- `livro_id`: Referência ao livro
- `data_emprestimo`: Data do empréstimo
- `data_devolucao`: Data da devolução
- `status`: ATIVO ou DEVOLVIDO

## 🎨 Interface

O sistema possui uma interface moderna e responsiva, desenvolvida com Bootstrap 5:

- **Navbar**: Navegação intuitiva com links contextuais
- **Hero Section**: Destaque visual na página inicial
- **Cards**: Exibição elegante de livros
- **Tabelas**: Listagem organizada de dados
- **Formulários**: Interface amigável para entrada de dados
- **Alertas**: Feedback visual para ações do usuário
- **Footer**: Informações do projeto

## 🧪 Testes

Para testar o sistema:

1. Faça login como bibliotecário
2. Cadastre alguns livros
3. Cadastre alguns alunos
4. Registre empréstimos
5. Teste a busca de livros
6. Registre devoluções
7. Verifique o histórico

## 📝 Regras de Negócio

- O prazo de devolução é de **14 dias** após o empréstimo
- Apenas bibliotecários podem cadastrar, editar e excluir livros
- Apenas bibliotecários podem registrar empréstimos e devoluções
- Um livro só pode ser emprestado se estiver com status DISPONIVEL
- Ao registrar um empréstimo, o livro é marcado como EMPRESTADO
- Ao registrar uma devolução, o livro volta para DISPONIVEL
- Alunos só podem ver seus próprios empréstimos
- Bibliotecários podem ver todos os empréstimos

## 🔧 Configurações Adicionais

### Porta do Servidor

Para alterar a porta padrão (8080), edite `application.properties`:

```properties
server.port=8081
```

### Logging

Para ajustar o nível de log:

```properties
logging.level.com.biblioteca=DEBUG
```

### Pool de Conexões

Para ambientes de produção, configure o pool de conexões:

```properties
spring.datasource.hikari.maximum-pool-size=10
spring.datasource.hikari.minimum-idle=5
```

## 🚧 Melhorias Futuras

- [ ] Implementar criptografia de senhas (BCrypt)
- [ ] Adicionar paginação nas listagens
- [ ] Implementar sistema de multas por atraso
- [ ] Adicionar fotos de capa dos livros
- [ ] Implementar reserva de livros
- [ ] Adicionar relatórios em PDF
- [ ] Implementar notificações por email
- [ ] Adicionar sistema de avaliação de livros
- [ ] Implementar API REST
- [ ] Adicionar testes unitários e de integração

## 📄 Licença

Este projeto foi desenvolvido para fins educacionais como Projeto Integrador.

## 👨‍💻 Autor

Desenvolvido com ❤️ para o Projeto Integrador - Curso Técnico em Informática para Internet

---

**Biblioteca Inteligente** - Sistema de Gerenciamento de Biblioteca

