<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${livro.id != null ? 'Editar' : 'Novo'} Livro - Biblioteca Inteligente</title>
    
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
                            <i class="bi bi-book"></i> 
                            ${livro.id != null ? 'Editar Livro' : 'Cadastrar Novo Livro'}
                        </h2>

                        <form action="${livro.id != null ? '/livros/atualizar/'.concat(livro.id) : '/livros/salvar'}" 
                              method="post" onsubmit="return validarLivro()">
                            
                            <div class="mb-3">
                                <label for="titulo" class="form-label">
                                    <i class="bi bi-book"></i> Título *
                                </label>
                                <input type="text" class="form-control" id="titulo" name="titulo" 
                                       value="${livro.titulo}" placeholder="Digite o título do livro" required>
                            </div>

                            <div class="mb-3">
                                <label for="autor" class="form-label">
                                    <i class="bi bi-person"></i> Autor *
                                </label>
                                <input type="text" class="form-control" id="autor" name="autor" 
                                       value="${livro.autor}" placeholder="Digite o nome do autor" required>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="ano" class="form-label">
                                        <i class="bi bi-calendar"></i> Ano de Publicação *
                                    </label>
                                    <input type="number" class="form-control" id="ano" name="ano" 
                                           value="${livro.ano}" placeholder="Ex: 2024" 
                                           min="1000" max="2025" required>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="categoria" class="form-label">
                                        <i class="bi bi-tag"></i> Categoria *
                                    </label>
                                    <select class="form-select" id="categoria" name="categoria" required>
                                        <option value="">Selecione...</option>
                                        <option value="Ficção" ${livro.categoria == 'Ficção' ? 'selected' : ''}>Ficção</option>
                                        <option value="Romance" ${livro.categoria == 'Romance' ? 'selected' : ''}>Romance</option>
                                        <option value="Suspense" ${livro.categoria == 'Suspense' ? 'selected' : ''}>Suspense</option>
                                        <option value="Terror" ${livro.categoria == 'Terror' ? 'selected' : ''}>Terror</option>
                                        <option value="Fantasia" ${livro.categoria == 'Fantasia' ? 'selected' : ''}>Fantasia</option>
                                        <option value="Biografia" ${livro.categoria == 'Biografia' ? 'selected' : ''}>Biografia</option>
                                        <option value="História" ${livro.categoria == 'História' ? 'selected' : ''}>História</option>
                                        <option value="Ciência" ${livro.categoria == 'Ciência' ? 'selected' : ''}>Ciência</option>
                                        <option value="Tecnologia" ${livro.categoria == 'Tecnologia' ? 'selected' : ''}>Tecnologia</option>
                                        <option value="Autoajuda" ${livro.categoria == 'Autoajuda' ? 'selected' : ''}>Autoajuda</option>
                                        <option value="Infantil" ${livro.categoria == 'Infantil' ? 'selected' : ''}>Infantil</option>
                                        <option value="Juvenil" ${livro.categoria == 'Juvenil' ? 'selected' : ''}>Juvenil</option>
                                        <option value="Didático" ${livro.categoria == 'Didático' ? 'selected' : ''}>Didático</option>
                                        <option value="Outro" ${livro.categoria == 'Outro' ? 'selected' : ''}>Outro</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="status" class="form-label">
                                    <i class="bi bi-check-circle"></i> Status *
                                </label>
                                <select class="form-select" id="status" name="status" required>
                                    <option value="DISPONIVEL" ${livro.status == 'DISPONIVEL' || empty livro.status ? 'selected' : ''}>
                                        Disponível
                                    </option>
                                    <option value="EMPRESTADO" ${livro.status == 'EMPRESTADO' ? 'selected' : ''}>
                                        Emprestado
                                    </option>
                                </select>
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="/livros" class="btn btn-secondary">
                                    <i class="bi bi-arrow-left"></i> Cancelar
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-save"></i> ${livro.id != null ? 'Atualizar' : 'Cadastrar'}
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
    <script>
        // Aplica máscara para o campo de ano
        aplicarMascaraAno('ano');
    </script>
</body>
</html>

