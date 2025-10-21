<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Novo Empréstimo - Biblioteca Inteligente</title>
    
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
                        <a class="nav-link" href="/usuarios/perfil">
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
                    <div class="form-custom">
                        <h2 class="text-primary-custom mb-4">
                            <i class="bi bi-bookmark-plus"></i> Registrar Novo Empréstimo
                        </h2>

                        <form action="/emprestimos/registrar" method="post" onsubmit="return confirmarEmprestimo()">
                            <div class="mb-3">
                                <label for="usuarioId" class="form-label">
                                    <i class="bi bi-person"></i> Aluno *
                                </label>
                                <select class="form-select" id="usuarioId" name="usuarioId" required>
                                    <option value="">Selecione o aluno...</option>
                                    <c:forEach var="aluno" items="${alunos}">
                                        <option value="${aluno.id}">${aluno.nome} - ${aluno.email}</option>
                                    </c:forEach>
                                </select>
                                <c:if test="${empty alunos}">
                                    <small class="text-danger">
                                        <i class="bi bi-exclamation-circle"></i> 
                                        Nenhum aluno cadastrado no sistema.
                                    </small>
                                </c:if>
                            </div>

                            <div class="mb-3">
                                <label for="livroId" class="form-label">
                                    <i class="bi bi-book"></i> Livro *
                                </label>
                                <select class="form-select" id="livroId" name="livroId" required>
                                    <option value="">Selecione o livro...</option>
                                    <c:forEach var="livro" items="${livrosDisponiveis}">
                                        <option value="${livro.id}">
                                            ${livro.titulo} - ${livro.autor} (${livro.ano})
                                        </option>
                                    </c:forEach>
                                </select>
                                <c:if test="${empty livrosDisponiveis}">
                                    <small class="text-danger">
                                        <i class="bi bi-exclamation-circle"></i> 
                                        Nenhum livro disponível para empréstimo.
                                    </small>
                                </c:if>
                            </div>

                            <div class="alert alert-info">
                                <i class="bi bi-info-circle"></i> 
                                <strong>Informação:</strong> O prazo de devolução é de 14 dias a partir da data do empréstimo.
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="/emprestimos" class="btn btn-secondary">
                                    <i class="bi bi-arrow-left"></i> Cancelar
                                </a>
                                <button type="submit" class="btn btn-primary" 
                                        ${empty alunos || empty livrosDisponiveis ? 'disabled' : ''}>
                                    <i class="bi bi-save"></i> Registrar Empréstimo
                                </button>
                            </div>
                        </form>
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

