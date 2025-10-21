<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Meu Perfil - Biblioteca Inteligente</title>
    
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
                    <li class="nav-item">
                        <a class="nav-link" href="/emprestimos">Empréstimos</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="/usuarios/perfil">
                            <i class="bi bi-person-circle"></i> ${usuarioLogado.nome}
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/usuarios/logout">
                            <i class="bi bi-box-arrow-right"></i> Sair
                        </a>
                    </li>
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
                            <div class="text-center mb-4">
                                <i class="bi bi-person-circle" style="font-size: 5rem; color: var(--primary-color);"></i>
                                <h2 class="mt-3">${usuarioLogado.nome}</h2>
                                <c:choose>
                                    <c:when test="${usuarioLogado.tipo == 'BIBLIOTECARIO'}">
                                        <span class="badge bg-primary">
                                            <i class="bi bi-shield-check"></i> Bibliotecário
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-info">
                                            <i class="bi bi-person"></i> Aluno
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <hr>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <strong><i class="bi bi-person"></i> Nome:</strong>
                                </div>
                                <div class="col-md-8">
                                    ${usuarioLogado.nome}
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <strong><i class="bi bi-envelope"></i> Email:</strong>
                                </div>
                                <div class="col-md-8">
                                    ${usuarioLogado.email}
                                </div>
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <strong><i class="bi bi-person-badge"></i> Tipo:</strong>
                                </div>
                                <div class="col-md-8">
                                    ${usuarioLogado.tipo}
                                </div>
                            </div>

                            <hr>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                                <a href="/emprestimos/historico" class="btn btn-info">
                                    <i class="bi bi-clock-history"></i> Meu Histórico
                                </a>
                                <a href="/usuarios/editar" class="btn btn-warning">
                                    <i class="bi bi-pencil"></i> Editar Perfil
                                </a>
                                <a href="/" class="btn btn-secondary">
                                    <i class="bi bi-arrow-left"></i> Voltar
                                </a>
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

