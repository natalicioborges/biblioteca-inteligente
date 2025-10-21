package com.biblioteca.repository;

import com.biblioteca.model.Livro;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repositório para operações de banco de dados da entidade Livro
 */
@Repository
public interface LivroRepository extends JpaRepository<Livro, Long> {

    /**
     * Busca livros por status (DISPONIVEL ou EMPRESTADO)
     * @param status Status do livro
     * @return Lista de livros com o status especificado
     */
    List<Livro> findByStatus(String status);

    /**
     * Busca livros por categoria
     * @param categoria Categoria do livro
     * @return Lista de livros da categoria especificada
     */
    List<Livro> findByCategoria(String categoria);

    /**
     * Busca livros cujo título contenha o texto especificado (case insensitive)
     * @param titulo Texto a ser buscado no título
     * @return Lista de livros encontrados
     */
    List<Livro> findByTituloContainingIgnoreCase(String titulo);

    /**
     * Busca livros cujo autor contenha o texto especificado (case insensitive)
     * @param autor Texto a ser buscado no autor
     * @return Lista de livros encontrados
     */
    List<Livro> findByAutorContainingIgnoreCase(String autor);

    /**
     * Busca livros por ano de publicação
     * @param ano Ano de publicação
     * @return Lista de livros do ano especificado
     */
    List<Livro> findByAno(Integer ano);

    /**
     * Busca livros por múltiplos critérios (título, autor ou categoria)
     * @param termo Termo de busca
     * @return Lista de livros encontrados
     */
    @Query("SELECT l FROM Livro l WHERE " +
           "LOWER(l.titulo) LIKE LOWER(CONCAT('%', :termo, '%')) OR " +
           "LOWER(l.autor) LIKE LOWER(CONCAT('%', :termo, '%')) OR " +
           "LOWER(l.categoria) LIKE LOWER(CONCAT('%', :termo, '%'))")
    List<Livro> buscarPorTermo(@Param("termo") String termo);

    /**
     * Conta quantos livros estão disponíveis
     * @return Número de livros disponíveis
     */
    long countByStatus(String status);
}

