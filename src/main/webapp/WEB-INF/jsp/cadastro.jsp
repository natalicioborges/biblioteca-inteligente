<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cadastro - Biblioteca Inteligente</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>
    <div class="auth-container">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="auth-card">
                        <div class="text-center mb-4">
                            <i class="bi bi-person-plus-fill" style="font-size: 3rem; color: var(--primary-color);"></i>
                            <h2>Cadastro</h2>
                            <p class="text-muted">Crie sua conta na Biblioteca Inteligente</p>
                        </div>

                        <!-- Alertas -->
                        <c:if test="${not empty mensagemErro}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="bi bi-exclamation-triangle-fill"></i> ${mensagemErro}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <form action="/usuarios/cadastro" method="post" onsubmit="return validarCadastro()">
                            <div class="mb-3">
                                <label for="nome" class="form-label">
                                    <i class="bi bi-person"></i> Nome Completo
                                </label>
                                <input type="text" class="form-control" id="nome" name="nome" 
                                       placeholder="Seu nome completo" required>
                            </div>

                            <div class="mb-3">
                                <label for="email" class="form-label">
                                    <i class="bi bi-envelope"></i> Email
                                </label>
                                <input type="email" class="form-control" id="email" name="email" 
                                       placeholder="seu@email.com" required>
                            </div>

                            <div class="mb-3">
                                <label for="senha" class="form-label">
                                    <i class="bi bi-lock"></i> Senha
                                </label>
                                <input type="password" class="form-control" id="senha" name="senha" 
                                       placeholder="Mínimo 6 caracteres" required minlength="6">
                                <small class="text-muted">A senha deve ter pelo menos 6 caracteres</small>
                            </div>

                            <div class="mb-3">
                                <label for="confirmarSenha" class="form-label">
                                    <i class="bi bi-lock-fill"></i> Confirmar Senha
                                </label>
                                <input type="password" class="form-control" id="confirmarSenha" 
                                       placeholder="Digite a senha novamente" required>
                            </div>

                            <div class="mb-3">
                                <label for="tipo" class="form-label">
                                    <i class="bi bi-person-badge"></i> Tipo de Usuário
                                </label>
                                <select class="form-select" id="tipo" name="tipo" required>
                                    <option value="">Selecione...</option>
                                    <option value="ALUNO">Aluno</option>
                                    <option value="BIBLIOTECARIO">Bibliotecário</option>
                                </select>
                            </div>

                            <div class="d-grid gap-2 mb-3">
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="bi bi-person-plus"></i> Cadastrar
                                </button>
                            </div>

                            <div class="text-center">
                                <p class="mb-0">Já tem uma conta? 
                                    <a href="/usuarios/login" class="text-decoration-none">
                                        Faça login aqui
                                    </a>
                                </p>
                                <a href="/" class="text-decoration-none">
                                    <i class="bi bi-arrow-left"></i> Voltar para Home
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="/js/script.js"></script>
</body>
</html>

