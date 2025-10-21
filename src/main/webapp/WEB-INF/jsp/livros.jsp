<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Livros - Biblioteca Inteligente</title>
    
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
                        <a class="nav-link active" href="/livros">Livros</a>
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
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="text-primary-custom">
                    <i class="bi bi-book"></i> Gerenciamento de Livros
                </h2>
                <c:if test="${not empty usuarioLogado && usuarioLogado.tipo == 'BIBLIOTECARIO'}">
                    <a href="/livros/novo" class="btn btn-success">
                        <i class="bi bi-plus-circle"></i> Novo Livro
                    </a>
                </c:if>
            </div>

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
            <div class="card mb-4">
                <div class="card-body">
                    <form action="/livros" method="get" class="row g-3">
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
            </div>

            <!-- Tabela de Livros -->
            <div class="table-responsive">
                <table class="table table-custom" id="tabelaLivros">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Título</th>
                            <th>Autor</th>
                            <th>Ano</th>
                            <th>Categoria</th>
                            <th>Status</th>
                            <th>Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty livros}">
                                <tr>
                                    <td colspan="7" class="text-center">
                                        <i class="bi bi-info-circle"></i> Nenhum livro encontrado.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="livro" items="${livros}">
                                    <tr>
                                        <td>${livro.id}</td>
                                        <td><strong>${livro.titulo}</strong></td>
                                        <td>${livro.autor}</td>
                                        <td>${livro.ano}</td>
                                        <td><span class="badge bg-info">${livro.categoria}</span></td>
                                        <td>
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
                                        </td>
                                        <td>
                                            <a href="/livros/detalhes/${livro.id}" class="btn btn-sm btn-info" 
                                               data-bs-toggle="tooltip" title="Ver detalhes">
                                                <i class="bi bi-eye"></i>
                                            </a>
                                            <c:if test="${not empty usuarioLogado && usuarioLogado.tipo == 'BIBLIOTECARIO'}">
                                                <a href="/livros/editar/${livro.id}" class="btn btn-sm btn-warning" 
                                                   data-bs-toggle="tooltip" title="Editar">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                                <a href="/livros/excluir/${livro.id}" class="btn btn-sm btn-danger" 
                                                   onclick="return confirmarExclusao('Deseja realmente excluir o livro ${livro.titulo}?')"
                                                   data-bs-toggle="tooltip" title="Excluir">
                                                    <i class="bi bi-trash"></i>
                                                </a>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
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

