package com.biblioteca.controller;

import com.biblioteca.model.Livro;
import com.biblioteca.model.Usuario;
import com.biblioteca.service.LivroService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

/**
 * Controller para a página inicial e navegação geral
 */
@Controller
public class HomeController {

    @Autowired
    private LivroService livroService;

    /**
     * Página inicial com busca de livros
     */
    @GetMapping("/")
    public String index(
            @RequestParam(value = "busca", required = false) String busca,
            Model model,
            HttpSession session) {
        
        // Verifica se há usuário logado
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        model.addAttribute("usuarioLogado", usuarioLogado);

        // Busca livros
        List<Livro> livros;
        if (busca != null && !busca.trim().isEmpty()) {
            livros = livroService.buscar(busca);
            model.addAttribute("termoBusca", busca);
        } else {
            livros = livroService.listarTodos();
        }

        model.addAttribute("livros", livros);
        model.addAttribute("totalLivros", livros.size());
        model.addAttribute("livrosDisponiveis", livroService.contarDisponiveis());
        model.addAttribute("livrosEmprestados", livroService.contarEmprestados());

        return "index";
    }

    /**
     * Página sobre o sistema
     */
    @GetMapping("/sobre")
    public String sobre(Model model, HttpSession session) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        model.addAttribute("usuarioLogado", usuarioLogado);
        return "sobre";
    }

    /**
     * Página de contato
     */
    @GetMapping("/contato")
    public String contato(Model model, HttpSession session) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        model.addAttribute("usuarioLogado", usuarioLogado);
        return "contato";
    }
}

