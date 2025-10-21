// ===== BIBLIOTECA INTELIGENTE - JAVASCRIPT =====

// Confirmação de exclusão
function confirmarExclusao(mensagem) {
    return confirm(mensagem || 'Tem certeza que deseja excluir este item?');
}

// Validação de formulário de cadastro
function validarCadastro() {
    const nome = document.getElementById('nome').value.trim();
    const email = document.getElementById('email').value.trim();
    const senha = document.getElementById('senha').value;
    const confirmarSenha = document.getElementById('confirmarSenha');

    if (nome.length < 3) {
        alert('O nome deve ter pelo menos 3 caracteres!');
        return false;
    }

    if (!validarEmail(email)) {
        alert('Por favor, insira um email válido!');
        return false;
    }

    if (senha.length < 6) {
        alert('A senha deve ter pelo menos 6 caracteres!');
        return false;
    }

    if (confirmarSenha && senha !== confirmarSenha.value) {
        alert('As senhas não coincidem!');
        return false;
    }

    return true;
}

// Validação de email
function validarEmail(email) {
    const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return regex.test(email);
}

// Validação de formulário de livro
function validarLivro() {
    const titulo = document.getElementById('titulo').value.trim();
    const autor = document.getElementById('autor').value.trim();
    const ano = document.getElementById('ano').value;
    const categoria = document.getElementById('categoria').value.trim();

    if (titulo.length < 2) {
        alert('O título deve ter pelo menos 2 caracteres!');
        return false;
    }

    if (autor.length < 2) {
        alert('O autor deve ter pelo menos 2 caracteres!');
        return false;
    }

    const anoAtual = new Date().getFullYear();
    if (ano < 1000 || ano > anoAtual + 1) {
        alert('Por favor, insira um ano válido!');
        return false;
    }

    if (categoria.length < 2) {
        alert('A categoria deve ter pelo menos 2 caracteres!');
        return false;
    }

    return true;
}

// Auto-hide de alertas após 5 segundos
document.addEventListener('DOMContentLoaded', function() {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function(alert) {
        setTimeout(function() {
            const bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        }, 5000);
    });
});

// Filtro de busca em tempo real (para tabelas)
function filtrarTabela(inputId, tabelaId) {
    const input = document.getElementById(inputId);
    const tabela = document.getElementById(tabelaId);
    
    if (!input || !tabela) return;

    input.addEventListener('keyup', function() {
        const filtro = this.value.toLowerCase();
        const linhas = tabela.getElementsByTagName('tr');

        for (let i = 1; i < linhas.length; i++) {
            const linha = linhas[i];
            const texto = linha.textContent.toLowerCase();
            
            if (texto.includes(filtro)) {
                linha.style.display = '';
            } else {
                linha.style.display = 'none';
            }
        }
    });
}

// Máscara para ano (apenas números)
function aplicarMascaraAno(inputId) {
    const input = document.getElementById(inputId);
    if (!input) return;

    input.addEventListener('input', function() {
        this.value = this.value.replace(/\D/g, '');
        if (this.value.length > 4) {
            this.value = this.value.slice(0, 4);
        }
    });
}

// Contador de caracteres
function contarCaracteres(inputId, contadorId, max) {
    const input = document.getElementById(inputId);
    const contador = document.getElementById(contadorId);
    
    if (!input || !contador) return;

    input.addEventListener('input', function() {
        const atual = this.value.length;
        contador.textContent = `${atual}/${max}`;
        
        if (atual >= max) {
            contador.style.color = 'red';
        } else {
            contador.style.color = '#6c757d';
        }
    });
}

// Confirmação de devolução
function confirmarDevolucao(livroTitulo) {
    return confirm(`Confirmar devolução do livro "${livroTitulo}"?`);
}

// Confirmação de empréstimo
function confirmarEmprestimo() {
    const usuarioSelect = document.getElementById('usuarioId');
    const livroSelect = document.getElementById('livroId');
    
    if (!usuarioSelect || !livroSelect) return true;

    const usuarioNome = usuarioSelect.options[usuarioSelect.selectedIndex].text;
    const livroTitulo = livroSelect.options[livroSelect.selectedIndex].text;

    return confirm(`Confirmar empréstimo do livro "${livroTitulo}" para ${usuarioNome}?`);
}

// Scroll suave para o topo
function scrollToTop() {
    window.scrollTo({
        top: 0,
        behavior: 'smooth'
    });
}

// Adiciona botão de voltar ao topo quando rolar a página
window.addEventListener('scroll', function() {
    const scrollBtn = document.getElementById('scrollTopBtn');
    if (!scrollBtn) return;

    if (window.pageYOffset > 300) {
        scrollBtn.style.display = 'block';
    } else {
        scrollBtn.style.display = 'none';
    }
});

// Destaque de campo com erro
function destacarCampoErro(campoId) {
    const campo = document.getElementById(campoId);
    if (!campo) return;

    campo.classList.add('is-invalid');
    campo.focus();

    campo.addEventListener('input', function() {
        this.classList.remove('is-invalid');
    });
}

// Formatar data para exibição
function formatarData(dataString) {
    const data = new Date(dataString);
    const dia = String(data.getDate()).padStart(2, '0');
    const mes = String(data.getMonth() + 1).padStart(2, '0');
    const ano = data.getFullYear();
    return `${dia}/${mes}/${ano}`;
}

// Calcular dias restantes para devolução
function calcularDiasRestantes(dataEmprestimo) {
    const emprestimo = new Date(dataEmprestimo);
    const devolucao = new Date(emprestimo);
    devolucao.setDate(devolucao.getDate() + 14); // 14 dias de prazo
    
    const hoje = new Date();
    const diferenca = devolucao - hoje;
    const dias = Math.ceil(diferenca / (1000 * 60 * 60 * 24));
    
    return dias;
}

// Exibir status de atraso
function verificarAtraso(dataEmprestimo) {
    const dias = calcularDiasRestantes(dataEmprestimo);
    
    if (dias < 0) {
        return `<span class="badge bg-danger">Atrasado (${Math.abs(dias)} dias)</span>`;
    } else if (dias <= 3) {
        return `<span class="badge bg-warning">Vence em ${dias} dias</span>`;
    } else {
        return `<span class="badge bg-success">No prazo (${dias} dias)</span>`;
    }
}

// Inicialização de tooltips do Bootstrap
document.addEventListener('DOMContentLoaded', function() {
    const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });
});

// Inicialização de popovers do Bootstrap
document.addEventListener('DOMContentLoaded', function() {
    const popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'));
    popoverTriggerList.map(function (popoverTriggerEl) {
        return new bootstrap.Popover(popoverTriggerEl);
    });
});

console.log('Biblioteca Inteligente - Sistema carregado com sucesso!');

