-- ===================================================
-- BIBLIOTECA INTELIGENTE - SCRIPT DE BANCO DE DADOS
-- ===================================================

-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS biblioteca_inteligente
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE biblioteca_inteligente;

-- Tabela de Usuários
CREATE TABLE IF NOT EXISTS usuarios (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    INDEX idx_email (email),
    INDEX idx_tipo (tipo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Livros
CREATE TABLE IF NOT EXISTS livros (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    ano INT NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'DISPONIVEL',
    INDEX idx_titulo (titulo),
    INDEX idx_autor (autor),
    INDEX idx_categoria (categoria),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabela de Empréstimos
CREATE TABLE IF NOT EXISTS emprestimos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    usuario_id BIGINT NOT NULL,
    livro_id BIGINT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVO',
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (livro_id) REFERENCES livros(id) ON DELETE CASCADE,
    INDEX idx_usuario (usuario_id),
    INDEX idx_livro (livro_id),
    INDEX idx_status (status),
    INDEX idx_data_emprestimo (data_emprestimo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ===================================================
-- DADOS DE EXEMPLO (OPCIONAL)
-- ===================================================

-- Inserir usuários de exemplo
INSERT INTO usuarios (nome, email, senha, tipo) VALUES
('Admin Bibliotecário', 'admin@biblioteca.com', 'admin123', 'BIBLIOTECARIO'),
('João Silva', 'joao@aluno.com', '123456', 'ALUNO'),
('Maria Santos', 'maria@aluno.com', '123456', 'ALUNO'),
('Pedro Oliveira', 'pedro@aluno.com', '123456', 'ALUNO');

-- Inserir livros de exemplo
INSERT INTO livros (titulo, autor, ano, categoria, status) VALUES
('Dom Casmurro', 'Machado de Assis', 1899, 'Romance', 'DISPONIVEL'),
('O Cortiço', 'Aluísio Azevedo', 1890, 'Romance', 'DISPONIVEL'),
('Grande Sertão: Veredas', 'Guimarães Rosa', 1956, 'Romance', 'DISPONIVEL'),
('Memórias Póstumas de Brás Cubas', 'Machado de Assis', 1881, 'Romance', 'DISPONIVEL'),
('O Alienista', 'Machado de Assis', 1882, 'Ficção', 'DISPONIVEL'),
('Capitães da Areia', 'Jorge Amado', 1937, 'Romance', 'DISPONIVEL'),
('Vidas Secas', 'Graciliano Ramos', 1938, 'Romance', 'DISPONIVEL'),
('A Moreninha', 'Joaquim Manuel de Macedo', 1844, 'Romance', 'DISPONIVEL'),
('Iracema', 'José de Alencar', 1865, 'Romance', 'DISPONIVEL'),
('O Guarani', 'José de Alencar', 1857, 'Romance', 'DISPONIVEL'),
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997, 'Fantasia', 'DISPONIVEL'),
('O Senhor dos Anéis', 'J.R.R. Tolkien', 1954, 'Fantasia', 'DISPONIVEL'),
('1984', 'George Orwell', 1949, 'Ficção', 'DISPONIVEL'),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943, 'Infantil', 'DISPONIVEL'),
('A Culpa é das Estrelas', 'John Green', 2012, 'Juvenil', 'DISPONIVEL'),
('Clean Code', 'Robert C. Martin', 2008, 'Tecnologia', 'DISPONIVEL'),
('Sapiens', 'Yuval Noah Harari', 2011, 'História', 'DISPONIVEL'),
('O Poder do Hábito', 'Charles Duhigg', 2012, 'Autoajuda', 'DISPONIVEL'),
('Steve Jobs', 'Walter Isaacson', 2011, 'Biografia', 'DISPONIVEL'),
('Breve História do Tempo', 'Stephen Hawking', 1988, 'Ciência', 'DISPONIVEL');

-- Inserir alguns empréstimos de exemplo
INSERT INTO emprestimos (usuario_id, livro_id, data_emprestimo, data_devolucao, status) VALUES
(2, 1, '2025-10-01', '2025-10-15', 'DEVOLVIDO'),
(3, 5, '2025-10-10', NULL, 'ATIVO'),
(4, 11, '2025-10-15', NULL, 'ATIVO');

-- Atualizar status dos livros emprestados
UPDATE livros SET status = 'EMPRESTADO' WHERE id IN (5, 11);

-- ===================================================
-- CONSULTAS ÚTEIS PARA VERIFICAÇÃO
-- ===================================================

-- Verificar todos os usuários
-- SELECT * FROM usuarios;

-- Verificar todos os livros
-- SELECT * FROM livros;

-- Verificar todos os empréstimos
-- SELECT * FROM emprestimos;

-- Verificar livros disponíveis
-- SELECT * FROM livros WHERE status = 'DISPONIVEL';

-- Verificar empréstimos ativos
-- SELECT e.*, u.nome as usuario_nome, l.titulo as livro_titulo 
-- FROM emprestimos e
-- JOIN usuarios u ON e.usuario_id = u.id
-- JOIN livros l ON e.livro_id = l.id
-- WHERE e.status = 'ATIVO';

-- ===================================================
-- FIM DO SCRIPT
-- ===================================================

