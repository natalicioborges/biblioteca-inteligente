package com.biblioteca.service;

import com.biblioteca.model.Livro;
import com.biblioteca.repository.LivroRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

/**
 * Serviço para lógica de negócio relacionada a livros
 */
@Service
@Transactional
public class LivroService {

    @Autowired
    private LivroRepository livroRepository;

    /**
     * Lista todos os livros
     * @return Lista de todos os livros
     */
    public List<Livro> listarTodos() {
        return livroRepository.findAll();
    }

    /**
     * Busca um livro por ID
     * @param id ID do livro
     * @return Optional contendo o livro se encontrado
     */
    public Optional<Livro> buscarPorId(Long id) {
        return livroRepository.findById(id);
    }

    /**
     * Busca livros por status
     * @param status Status do livro (DISPONIVEL ou EMPRESTADO)
     * @return Lista de livros com o status especificado
     */
    public List<Livro> buscarPorStatus(String status) {
        return livroRepository.findByStatus(status);
    }

    /**
     * Busca livros disponíveis
     * @return Lista de livros disponíveis
     */
    public List<Livro> buscarDisponiveis() {
        return livroRepository.findByStatus("DISPONIVEL");
    }

    /**
     * Busca livros por categoria
     * @param categoria Categoria do livro
     * @return Lista de livros da categoria especificada
     */
    public List<Livro> buscarPorCategoria(String categoria) {
        return livroRepository.findByCategoria(categoria);
    }

    /**
     * Busca livros por título
     * @param titulo Título ou parte do título do livro
     * @return Lista de livros encontrados
     */
    public List<Livro> buscarPorTitulo(String titulo) {
        return livroRepository.findByTituloContainingIgnoreCase(titulo);
    }

    /**
     * Busca livros por autor
     * @param autor Autor ou parte do nome do autor
     * @return Lista de livros encontrados
     */
    public List<Livro> buscarPorAutor(String autor) {
        return livroRepository.findByAutorContainingIgnoreCase(autor);
    }

    /**
     * Busca livros por ano
     * @param ano Ano de publicação
     * @return Lista de livros do ano especificado
     */
    public List<Livro> buscarPorAno(Integer ano) {
        return livroRepository.findByAno(ano);
    }

    /**
     * Busca livros por termo geral (título, autor ou categoria)
     * @param termo Termo de busca
     * @return Lista de livros encontrados
     */
    public List<Livro> buscar(String termo) {
        if (termo == null || termo.trim().isEmpty()) {
            return listarTodos();
        }
        return livroRepository.buscarPorTermo(termo.trim());
    }

    /**
     * Salva ou atualiza um livro
     * @param livro Livro a ser salvo
     * @return Livro salvo
     */
    public Livro salvar(Livro livro) {
        return livroRepository.save(livro);
    }

    /**
     * Cadastra um novo livro
     * @param livro Livro a ser cadastrado
     * @return Livro cadastrado
     */
    public Livro cadastrar(Livro livro) {
        // Define o status inicial como DISPONIVEL se não foi especificado
        if (livro.getStatus() == null || livro.getStatus().isEmpty()) {
            livro.setStatus("DISPONIVEL");
        }
        return salvar(livro);
    }

    /**
     * Atualiza um livro existente
     * @param id ID do livro a ser atualizado
     * @param livroAtualizado Dados atualizados do livro
     * @return Livro atualizado
     * @throws IllegalArgumentException se o livro não for encontrado
     */
    public Livro atualizar(Long id, Livro livroAtualizado) {
        Livro livro = livroRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));

        livro.setTitulo(livroAtualizado.getTitulo());
        livro.setAutor(livroAtualizado.getAutor());
        livro.setAno(livroAtualizado.getAno());
        livro.setCategoria(livroAtualizado.getCategoria());
        livro.setStatus(livroAtualizado.getStatus());

        return livroRepository.save(livro);
    }

    /**
     * Exclui um livro
     * @param id ID do livro a ser excluído
     * @throws IllegalArgumentException se o livro não for encontrado ou estiver emprestado
     */
    public void excluir(Long id) {
        Livro livro = livroRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));

        if (livro.isEmprestado()) {
            throw new IllegalArgumentException("Não é possível excluir um livro emprestado");
        }

        livroRepository.deleteById(id);
    }

    /**
     * Marca um livro como emprestado
     * @param id ID do livro
     * @throws IllegalArgumentException se o livro não for encontrado ou já estiver emprestado
     */
    public void marcarComoEmprestado(Long id) {
        Livro livro = livroRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));

        if (livro.isEmprestado()) {
            throw new IllegalArgumentException("Livro já está emprestado");
        }

        livro.marcarComoEmprestado();
        livroRepository.save(livro);
    }

    /**
     * Marca um livro como disponível
     * @param id ID do livro
     * @throws IllegalArgumentException se o livro não for encontrado
     */
    public void marcarComoDisponivel(Long id) {
        Livro livro = livroRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));

        livro.marcarComoDisponivel();
        livroRepository.save(livro);
    }

    /**
     * Conta quantos livros estão disponíveis
     * @return Número de livros disponíveis
     */
    public long contarDisponiveis() {
        return livroRepository.countByStatus("DISPONIVEL");
    }

    /**
     * Conta quantos livros estão emprestados
     * @return Número de livros emprestados
     */
    public long contarEmprestados() {
        return livroRepository.countByStatus("EMPRESTADO");
    }
}

