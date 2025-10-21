<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Empréstimos - Biblioteca Inteligente</title>
    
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
                        <a class="nav-link active" href="/emprestimos">Empréstimos</a>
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
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="text-primary-custom">
                    <i class="bi bi-bookmark"></i> Gerenciamento de Empréstimos
                </h2>
                <c:if test="${usuarioLogado.tipo == 'BIBLIOTECARIO'}">
                    <a href="/emprestimos/novo" class="btn btn-success">
                        <i class="bi bi-plus-circle"></i> Novo Empréstimo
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

            <!-- Estatísticas -->
            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="stats-card">
                        <h3>${totalEmprestimos}</h3>
                        <p><i class="bi bi-bookmark"></i> Total de Empréstimos</p>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="stats-card">
                        <h3>${emprestimosAtivos}</h3>
                        <p><i class="bi bi-bookmark-check"></i> Empréstimos Ativos</p>
                    </div>
                </div>
            </div>

            <!-- Tabela de Empréstimos -->
            <div class="table-responsive">
                <table class="table table-custom" id="tabelaEmprestimos">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Usuário</th>
                            <th>Livro</th>
                            <th>Data Empréstimo</th>
                            <th>Data Devolução</th>
                            <th>Status</th>
                            <th>Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty emprestimos}">
                                <tr>
                                    <td colspan="7" class="text-center">
                                        <i class="bi bi-info-circle"></i> Nenhum empréstimo encontrado.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="emprestimo" items="${emprestimos}">
                                    <tr>
                                        <td>${emprestimo.id}</td>
                                        <td>${emprestimo.usuario.nome}</td>
                                        <td><strong>${emprestimo.livro.titulo}</strong></td>
                                        <td>${emprestimo.dataEmprestimo}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${emprestimo.dataDevolucao != null}">
                                                    ${emprestimo.dataDevolucao}
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">-</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${emprestimo.status == 'ATIVO'}">
                                                    <span class="badge badge-ativo">
                                                        <i class="bi bi-bookmark-fill"></i> Ativo
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-devolvido">
                                                        <i class="bi bi-check-circle"></i> Devolvido
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <c:if test="${usuarioLogado.tipo == 'BIBLIOTECARIO'}">
                                                <c:if test="${emprestimo.status == 'ATIVO'}">
                                                    <a href="/emprestimos/devolver/${emprestimo.id}" 
                                                       class="btn btn-sm btn-success"
                                                       onclick="return confirmarDevolucao('${emprestimo.livro.titulo}')"
                                                       data-bs-toggle="tooltip" title="Registrar devolução">
                                                        <i class="bi bi-check-circle"></i>
                                                    </a>
                                                </c:if>
                                                <a href="/emprestimos/excluir/${emprestimo.id}" 
                                                   class="btn btn-sm btn-danger"
                                                   onclick="return confirmarExclusao('Deseja realmente excluir este empréstimo?')"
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

