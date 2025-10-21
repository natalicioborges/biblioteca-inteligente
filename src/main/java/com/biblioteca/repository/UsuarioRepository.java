package com.biblioteca.repository;

import com.biblioteca.model.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repositório para operações de banco de dados da entidade Usuario
 */
@Repository
public interface UsuarioRepository extends JpaRepository<Usuario, Long> {

    /**
     * Busca um usuário pelo email
     * @param email Email do usuário
     * @return Optional contendo o usuário se encontrado
     */
    Optional<Usuario> findByEmail(String email);

    /**
     * Busca usuários por tipo (ALUNO ou BIBLIOTECARIO)
     * @param tipo Tipo do usuário
     * @return Lista de usuários do tipo especificado
     */
    List<Usuario> findByTipo(String tipo);

    /**
     * Busca usuários cujo nome contenha o texto especificado (case insensitive)
     * @param nome Texto a ser buscado no nome
     * @return Lista de usuários encontrados
     */
    List<Usuario> findByNomeContainingIgnoreCase(String nome);

    /**
     * Verifica se existe um usuário com o email especificado
     * @param email Email a ser verificado
     * @return true se existe, false caso contrário
     */
    boolean existsByEmail(String email);
}

