<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biblioteca Inteligente - Home</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <!-- CSS Customizado -->
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
        <div class="container">
            <a class="navbar-brand" href="/">
                <i class="bi bi-book-fill"></i> Biblioteca Inteligente
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="/">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/livros">Livros</a>
                    </li>
                    <c:if test="${not empty usuarioLogado}">
                        <li class="nav-item">
                            <a class="nav-link" href="/emprestimos">Empréstimos</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="/usuarios/perfil">
                                <i class="bi bi-person-circle"></i> ${usuarioLogado.nome}
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="/usuarios/logout">
                                <i class="bi bi-box-arrow-right"></i> Sair
                            </a>
                        </li>
                    </c:if>
                    <c:if test="${empty usuarioLogado}">
                        <li class="nav-item">
                            <a class="nav-link" href="/usuarios/login">
                                <i class="bi bi-box-arrow-in-right"></i> Login
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="/usuarios/cadastro">
                                <i class="bi bi-person-plus"></i> Cadastro
                            </a>
                        </li>
                    </c:if>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <div class="hero-section">
        <div class="container text-center">
            <h1><i class="bi bi-book"></i> Bem-vindo à Biblioteca Inteligente</h1>
            <p>Explore nosso acervo e encontre o livro perfeito para você!</p>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <!-- Alertas -->
            <c:if test="${not empty mensagemSucesso}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle-fill"></i> ${mensagemSucesso}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${not empty mensagemErro}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle-fill"></i> ${mensagemErro}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Barra de Busca -->
            <div class="search-box">
                <form action="/" method="get" class="row g-3">
                    <div class="col-md-10">
                        <input type="text" class="form-control" name="busca" 
                               placeholder="Buscar por título, autor ou categoria..." 
                               value="${termoBusca}">
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="bi bi-search"></i> Buscar
                        </button>
                    </div>
                </form>
            </div>

            <!-- Estatísticas -->
            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="stats-card">
                        <h3>${totalLivros}</h3>
                        <p><i class="bi bi-book"></i> Total de Livros</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stats-card">
                        <h3>${livrosDisponiveis}</h3>
                        <p><i class="bi bi-check-circle"></i> Livros Disponíveis</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stats-card">
                        <h3>${livrosEmprestados}</h3>
                        <p><i class="bi bi-bookmark"></i> Livros Emprestados</p>
                    </div>
                </div>
            </div>

            <!-- Lista de Livros -->
            <h2 class="mb-4 text-primary-custom">
                <c:choose>
                    <c:when test="${not empty termoBusca}">
                        Resultados da Busca: "${termoBusca}"
                    </c:when>
                    <c:otherwise>
                        Acervo Completo
                    </c:otherwise>
                </c:choose>
            </h2>

            <c:choose>
                <c:when test="${empty livros}">
                    <div class="alert alert-info">
                        <i class="bi bi-info-circle"></i> Nenhum livro encontrado.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row">
                        <c:forEach var="livro" items="${livros}">
                            <div class="col-md-4 mb-4 fade-in">
                                <div class="card card-livro">
                                    <div class="card-body">
                                        <h5 class="card-title">${livro.titulo}</h5>
                                        <p class="card-text">
                                            <strong>Autor:</strong> ${livro.autor}<br>
                                            <strong>Ano:</strong> ${livro.ano}<br>
                                            <strong>Categoria:</strong> ${livro.categoria}
                                        </p>
                                        <c:choose>
                                            <c:when test="${livro.status == 'DISPONIVEL'}">
                                                <span class="badge badge-disponivel">
                                                    <i class="bi bi-check-circle"></i> Disponível
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-emprestado">
                                                    <i class="bi bi-bookmark-fill"></i> Emprestado
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                        <div class="mt-3">
                                            <a href="/livros/detalhes/${livro.id}" class="btn btn-sm btn-primary">
                                                <i class="bi bi-eye"></i> Detalhes
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container text-center">
            <p class="mb-0">
                &copy; 2025 Biblioteca Inteligente. Todos os direitos reservados.
            </p>
            <p class="mb-0">
                Desenvolvido com <i class="bi bi-heart-fill text-danger"></i> para o Projeto Integrador
            </p>
        </div>
    </footer>

    <!-- Bootstrap 5 JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- JavaScript Customizado -->
    <script src="/js/script.js"></script>
</body>
</html>

