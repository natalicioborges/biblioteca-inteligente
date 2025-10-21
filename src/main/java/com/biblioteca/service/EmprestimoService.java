package com.biblioteca.service;

import com.biblioteca.model.Emprestimo;
import com.biblioteca.model.Livro;
import com.biblioteca.model.Usuario;
import com.biblioteca.repository.EmprestimoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

/**
 * Serviço para lógica de negócio relacionada a empréstimos
 */
@Service
@Transactional
public class EmprestimoService {

    @Autowired
    private EmprestimoRepository emprestimoRepository;

    @Autowired
    private LivroService livroService;

    @Autowired
    private UsuarioService usuarioService;

    /**
     * Lista todos os empréstimos
     * @return Lista de todos os empréstimos
     */
    public List<Emprestimo> listarTodos() {
        return emprestimoRepository.findAllWithUsuarioAndLivro();
    }

    /**
     * Busca um empréstimo por ID
     * @param id ID do empréstimo
     * @return Optional contendo o empréstimo se encontrado
     */
    public Optional<Emprestimo> buscarPorId(Long id) {
        return emprestimoRepository.findById(id);
    }

    /**
     * Busca empréstimos por usuário
     * @param usuario Usuário
     * @return Lista de empréstimos do usuário
     */
    public List<Emprestimo> buscarPorUsuario(Usuario usuario) {
        return emprestimoRepository.findByUsuario(usuario);
    }

    /**
     * Busca empréstimos por livro
     * @param livro Livro
     * @return Lista de empréstimos do livro
     */
    public List<Emprestimo> buscarPorLivro(Livro livro) {
        return emprestimoRepository.findByLivro(livro);
    }

    /**
     * Busca empréstimos por status
     * @param status Status do empréstimo (ATIVO ou DEVOLVIDO)
     * @return Lista de empréstimos com o status especificado
     */
    public List<Emprestimo> buscarPorStatus(String status) {
        return emprestimoRepository.findByStatus(status);
    }

    /**
     * Busca empréstimos ativos
     * @return Lista de empréstimos ativos
     */
    public List<Emprestimo> buscarAtivos() {
        return emprestimoRepository.findByStatus("ATIVO");
    }

    /**
     * Busca empréstimos ativos de um usuário
     * @param usuario Usuário
     * @return Lista de empréstimos ativos do usuário
     */
    public List<Emprestimo> buscarAtivosPorUsuario(Usuario usuario) {
        return emprestimoRepository.findByUsuarioAndStatus(usuario, "ATIVO");
    }

    /**
     * Registra um novo empréstimo
     * @param usuarioId ID do usuário
     * @param livroId ID do livro
     * @return Empréstimo registrado
     * @throws IllegalArgumentException se o usuário ou livro não for encontrado, ou se o livro não estiver disponível
     */
    public Emprestimo registrarEmprestimo(Long usuarioId, Long livroId) {
        Usuario usuario = usuarioService.buscarPorId(usuarioId)
                .orElseThrow(() -> new IllegalArgumentException("Usuário não encontrado"));

        Livro livro = livroService.buscarPorId(livroId)
                .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));

        if (!livro.isDisponivel()) {
            throw new IllegalArgumentException("Livro não está disponível para empréstimo");
        }

        // Cria o empréstimo
        Emprestimo emprestimo = new Emprestimo();
        emprestimo.setUsuario(usuario);
        emprestimo.setLivro(livro);
        emprestimo.setDataEmprestimo(LocalDate.now());
        emprestimo.setStatus("ATIVO");

        // Marca o livro como emprestado
        livroService.marcarComoEmprestado(livroId);

        return emprestimoRepository.save(emprestimo);
    }

    /**
     * Registra a devolução de um empréstimo
     * @param emprestimoId ID do empréstimo
     * @return Empréstimo atualizado
     * @throws IllegalArgumentException se o empréstimo não for encontrado ou já estiver devolvido
     */
    public Emprestimo registrarDevolucao(Long emprestimoId) {
        Emprestimo emprestimo = emprestimoRepository.findById(emprestimoId)
                .orElseThrow(() -> new IllegalArgumentException("Empréstimo não encontrado"));

        if (emprestimo.isDevolvido()) {
            throw new IllegalArgumentException("Este empréstimo já foi devolvido");
        }

        // Marca o empréstimo como devolvido
        emprestimo.marcarComoDevolvido();

        // Marca o livro como disponível
        livroService.marcarComoDisponivel(emprestimo.getLivro().getId());

        return emprestimoRepository.save(emprestimo);
    }

    /**
     * Exclui um empréstimo
     * @param id ID do empréstimo a ser excluído
     * @throws IllegalArgumentException se o empréstimo não for encontrado
     */
    public void excluir(Long id) {
        Emprestimo emprestimo = emprestimoRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Empréstimo não encontrado"));

        // Se o empréstimo estiver ativo, marca o livro como disponível
        if (emprestimo.isAtivo()) {
            livroService.marcarComoDisponivel(emprestimo.getLivro().getId());
        }

        emprestimoRepository.deleteById(id);
    }

    /**
     * Conta quantos empréstimos estão ativos
     * @return Número de empréstimos ativos
     */
    public long contarAtivos() {
        return emprestimoRepository.countByStatus("ATIVO");
    }

    /**
     * Busca empréstimos atrasados
     * @return Lista de empréstimos atrasados
     */
    public List<Emprestimo> buscarAtrasados() {
        List<Emprestimo> ativos = buscarAtivos();
        return ativos.stream()
                .filter(Emprestimo::isAtrasado)
                .toList();
    }

    /**
     * Verifica se um livro tem empréstimos ativos
     * @param livroId ID do livro
     * @return true se o livro tem empréstimos ativos, false caso contrário
     */
    public boolean livroTemEmprestimoAtivo(Long livroId) {
        Livro livro = livroService.buscarPorId(livroId)
                .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));
        
        List<Emprestimo> emprestimosAtivos = emprestimoRepository.findByLivroAndStatus(livro, "ATIVO");
        return !emprestimosAtivos.isEmpty();
    }

    /**
     * Busca histórico de empréstimos de um usuário
     * @param usuarioId ID do usuário
     * @return Lista de empréstimos do usuário
     */
    public List<Emprestimo> buscarHistoricoPorUsuario(Long usuarioId) {
        Usuario usuario = usuarioService.buscarPorId(usuarioId)
                .orElseThrow(() -> new IllegalArgumentException("Usuário não encontrado"));
        
        return emprestimoRepository.findByUsuario(usuario);
    }
}

