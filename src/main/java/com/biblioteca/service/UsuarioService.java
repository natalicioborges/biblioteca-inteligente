package com.biblioteca.service;

import com.biblioteca.model.Usuario;
import com.biblioteca.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

/**
 * Serviço para lógica de negócio relacionada a usuários
 */
@Service
@Transactional
public class UsuarioService {

    @Autowired
    private UsuarioRepository usuarioRepository;

    /**
     * Lista todos os usuários
     * @return Lista de todos os usuários
     */
    public List<Usuario> listarTodos() {
        return usuarioRepository.findAll();
    }

    /**
     * Busca um usuário por ID
     * @param id ID do usuário
     * @return Optional contendo o usuário se encontrado
     */
    public Optional<Usuario> buscarPorId(Long id) {
        return usuarioRepository.findById(id);
    }

    /**
     * Busca um usuário por email
     * @param email Email do usuário
     * @return Optional contendo o usuário se encontrado
     */
    public Optional<Usuario> buscarPorEmail(String email) {
        return usuarioRepository.findByEmail(email);
    }

    /**
     * Busca usuários por tipo
     * @param tipo Tipo do usuário (ALUNO ou BIBLIOTECARIO)
     * @return Lista de usuários do tipo especificado
     */
    public List<Usuario> buscarPorTipo(String tipo) {
        return usuarioRepository.findByTipo(tipo);
    }

    /**
     * Busca usuários por nome
     * @param nome Nome ou parte do nome do usuário
     * @return Lista de usuários encontrados
     */
    public List<Usuario> buscarPorNome(String nome) {
        return usuarioRepository.findByNomeContainingIgnoreCase(nome);
    }

    /**
     * Salva ou atualiza um usuário
     * @param usuario Usuário a ser salvo
     * @return Usuário salvo
     */
    public Usuario salvar(Usuario usuario) {
        // Em um sistema real, a senha deveria ser criptografada aqui
        // Por simplicidade, estamos salvando em texto plano
        return usuarioRepository.save(usuario);
    }

    /**
     * Cadastra um novo usuário
     * @param usuario Usuário a ser cadastrado
     * @return Usuário cadastrado
     * @throws IllegalArgumentException se o email já estiver cadastrado
     */
    public Usuario cadastrar(Usuario usuario) {
        if (usuarioRepository.existsByEmail(usuario.getEmail())) {
            throw new IllegalArgumentException("Email já cadastrado no sistema");
        }
        return salvar(usuario);
    }

    /**
     * Atualiza um usuário existente
     * @param id ID do usuário a ser atualizado
     * @param usuarioAtualizado Dados atualizados do usuário
     * @return Usuário atualizado
     * @throws IllegalArgumentException se o usuário não for encontrado
     */
    public Usuario atualizar(Long id, Usuario usuarioAtualizado) {
        Usuario usuario = usuarioRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Usuário não encontrado"));

        usuario.setNome(usuarioAtualizado.getNome());
        usuario.setEmail(usuarioAtualizado.getEmail());
        usuario.setTipo(usuarioAtualizado.getTipo());
        
        // Só atualiza a senha se uma nova senha foi fornecida
        if (usuarioAtualizado.getSenha() != null && !usuarioAtualizado.getSenha().isEmpty()) {
            usuario.setSenha(usuarioAtualizado.getSenha());
        }

        return usuarioRepository.save(usuario);
    }

    /**
     * Exclui um usuário
     * @param id ID do usuário a ser excluído
     * @throws IllegalArgumentException se o usuário não for encontrado
     */
    public void excluir(Long id) {
        if (!usuarioRepository.existsById(id)) {
            throw new IllegalArgumentException("Usuário não encontrado");
        }
        usuarioRepository.deleteById(id);
    }

    /**
     * Autentica um usuário
     * @param email Email do usuário
     * @param senha Senha do usuário
     * @return Optional contendo o usuário se autenticado com sucesso
     */
    public Optional<Usuario> autenticar(String email, String senha) {
        Optional<Usuario> usuario = usuarioRepository.findByEmail(email);
        
        // Em um sistema real, a senha deveria ser comparada usando hash
        if (usuario.isPresent() && usuario.get().getSenha().equals(senha)) {
            return usuario;
        }
        
        return Optional.empty();
    }

    /**
     * Verifica se um email já está cadastrado
     * @param email Email a ser verificado
     * @return true se o email já existe, false caso contrário
     */
    public boolean emailJaCadastrado(String email) {
        return usuarioRepository.existsByEmail(email);
    }
}

