package com.biblioteca.repository;

import com.biblioteca.model.Emprestimo;
import com.biblioteca.model.Livro;
import com.biblioteca.model.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repositório para operações de banco de dados da entidade Emprestimo
 */
@Repository
public interface EmprestimoRepository extends JpaRepository<Emprestimo, Long> {

    /**
     * Busca empréstimos por usuário
     * @param usuario Usuário
     * @return Lista de empréstimos do usuário
     */
    List<Emprestimo> findByUsuario(Usuario usuario);

    /**
     * Busca empréstimos por livro
     * @param livro Livro
     * @return Lista de empréstimos do livro
     */
    List<Emprestimo> findByLivro(Livro livro);

    /**
     * Busca empréstimos por status
     * @param status Status do empréstimo (ATIVO ou DEVOLVIDO)
     * @return Lista de empréstimos com o status especificado
     */
    List<Emprestimo> findByStatus(String status);

    /**
     * Busca empréstimos ativos de um usuário
     * @param usuario Usuário
     * @param status Status (ATIVO)
     * @return Lista de empréstimos ativos do usuário
     */
    List<Emprestimo> findByUsuarioAndStatus(Usuario usuario, String status);

    /**
     * Busca empréstimos ativos de um livro
     * @param livro Livro
     * @param status Status (ATIVO)
     * @return Lista de empréstimos ativos do livro
     */
    List<Emprestimo> findByLivroAndStatus(Livro livro, String status);

    /**
     * Busca todos os empréstimos ordenados por data de empréstimo decrescente
     * @return Lista de empréstimos ordenados
     */
    List<Emprestimo> findAllByOrderByDataEmprestimoDesc();

    /**
     * Conta quantos empréstimos estão ativos
     * @param status Status (ATIVO)
     * @return Número de empréstimos ativos
     */
    long countByStatus(String status);

    /**
     * Busca empréstimos com join fetch para evitar N+1 queries
     * @return Lista de empréstimos com usuário e livro carregados
     */
    @Query("SELECT e FROM Emprestimo e " +
           "JOIN FETCH e.usuario " +
           "JOIN FETCH e.livro " +
           "ORDER BY e.dataEmprestimo DESC")
    List<Emprestimo> findAllWithUsuarioAndLivro();
}

