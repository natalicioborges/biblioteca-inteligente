<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${livro.titulo} - Biblioteca Inteligente</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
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
                        <a class="nav-link" href="/">Home</a>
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
                    </c:if>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="card-title text-primary-custom mb-4">
                                <i class="bi bi-book"></i> ${livro.titulo}
                            </h2>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <strong><i class="bi bi-person"></i> Autor:</strong>
                                </div>
                                <div class="col-md-8">
                                    ${livro.autor}
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <strong><i class="bi bi-calendar"></i> Ano:</strong>
                                </div>
                                <div class="col-md-8">
                                    ${livro.ano}
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <strong><i class="bi bi-tag"></i> Categoria:</strong>
                                </div>
                                <div class="col-md-8">
                                    <span class="badge bg-info">${livro.categoria}</span>
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <strong><i class="bi bi-check-circle"></i> Status:</strong>
                                </div>
                                <div class="col-md-8">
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
                                </div>
                            </div>

                            <hr>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="/livros" class="btn btn-secondary">
                                    <i class="bi bi-arrow-left"></i> Voltar
                                </a>
                                <c:if test="${not empty usuarioLogado && usuarioLogado.tipo == 'BIBLIOTECARIO'}">
                                    <a href="/livros/editar/${livro.id}" class="btn btn-warning">
                                        <i class="bi bi-pencil"></i> Editar
                                    </a>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container text-center">
            <p class="mb-0">
                &copy; 2025 Biblioteca Inteligente. Todos os direitos reservados.
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/script.js"></script>
</body>
</html>

