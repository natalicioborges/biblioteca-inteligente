package com.biblioteca.controller;

import com.biblioteca.model.Usuario;
import com.biblioteca.service.UsuarioService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

/**
 * Controller para gerenciamento de usuários, login e cadastro
 */
@Controller
@RequestMapping("/usuarios")
public class UsuarioController {

    @Autowired
    private UsuarioService usuarioService;

    /**
     * Exibe a página de login
     */
    @GetMapping("/login")
    public String login(HttpSession session, Model model) {
        // Se já estiver logado, redireciona para a home
        if (session.getAttribute("usuarioLogado") != null) {
            return "redirect:/";
        }
        return "login";
    }

    /**
     * Processa o login do usuário
     */
    @PostMapping("/login")
    public String processarLogin(
            @RequestParam String email,
            @RequestParam String senha,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Optional<Usuario> usuario = usuarioService.autenticar(email, senha);

        if (usuario.isPresent()) {
            session.setAttribute("usuarioLogado", usuario.get());
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Bem-vindo(a), " + usuario.get().getNome() + "!");
            return "redirect:/";
        } else {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Email ou senha inválidos!");
            return "redirect:/usuarios/login";
        }
    }

    /**
     * Exibe a página de cadastro
     */
    @GetMapping("/cadastro")
    public String cadastro(Model model) {
        model.addAttribute("usuario", new Usuario());
        return "cadastro";
    }

    /**
     * Processa o cadastro de um novo usuário
     */
    @PostMapping("/cadastro")
    public String processarCadastro(
            @ModelAttribute Usuario usuario,
            RedirectAttributes redirectAttributes) {

        try {
            usuarioService.cadastrar(usuario);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Cadastro realizado com sucesso! Faça login para continuar.");
            return "redirect:/usuarios/login";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
            return "redirect:/usuarios/cadastro";
        }
    }

    /**
     * Realiza o logout do usuário
     */
    @GetMapping("/logout")
    public String logout(HttpSession session, RedirectAttributes redirectAttributes) {
        session.invalidate();
        redirectAttributes.addFlashAttribute("mensagemSucesso", 
            "Logout realizado com sucesso!");
        return "redirect:/";
    }

    /**
     * Exibe o perfil do usuário logado
     */
    @GetMapping("/perfil")
    public String perfil(HttpSession session, Model model, RedirectAttributes redirectAttributes) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Você precisa estar logado para acessar esta página!");
            return "redirect:/usuarios/login";
        }

        model.addAttribute("usuarioLogado", usuarioLogado);
        return "perfil";
    }

    /**
     * Exibe a página de edição de perfil
     */
    @GetMapping("/editar")
    public String editarPerfil(HttpSession session, Model model, RedirectAttributes redirectAttributes) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Você precisa estar logado para acessar esta página!");
            return "redirect:/usuarios/login";
        }

        model.addAttribute("usuario", usuarioLogado);
        return "editar-perfil";
    }

    /**
     * Processa a atualização do perfil
     */
    @PostMapping("/editar")
    public String processarEdicaoPerfil(
            @ModelAttribute Usuario usuario,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Você precisa estar logado para realizar esta ação!");
            return "redirect:/usuarios/login";
        }

        try {
            Usuario usuarioAtualizado = usuarioService.atualizar(usuarioLogado.getId(), usuario);
            session.setAttribute("usuarioLogado", usuarioAtualizado);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Perfil atualizado com sucesso!");
            return "redirect:/usuarios/perfil";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
            return "redirect:/usuarios/editar";
        }
    }
}

