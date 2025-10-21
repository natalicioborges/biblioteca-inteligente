package com.biblioteca.controller;

import com.biblioteca.model.Livro;
import com.biblioteca.model.Usuario;
import com.biblioteca.service.LivroService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * Controller para gerenciamento de livros (CRUD)
 */
@Controller
@RequestMapping("/livros")
public class LivroController {

    @Autowired
    private LivroService livroService;

    /**
     * Lista todos os livros
     */
    @GetMapping
    public String listar(
            @RequestParam(value = "busca", required = false) String busca,
            @RequestParam(value = "categoria", required = false) String categoria,
            Model model,
            HttpSession session) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        model.addAttribute("usuarioLogado", usuarioLogado);

        List<Livro> livros;
        
        if (busca != null && !busca.trim().isEmpty()) {
            livros = livroService.buscar(busca);
            model.addAttribute("termoBusca", busca);
        } else if (categoria != null && !categoria.trim().isEmpty()) {
            livros = livroService.buscarPorCategoria(categoria);
            model.addAttribute("categoriaFiltro", categoria);
        } else {
            livros = livroService.listarTodos();
        }

        model.addAttribute("livros", livros);
        return "livros";
    }

    /**
     * Exibe o formulário para cadastrar um novo livro
     */
    @GetMapping("/novo")
    public String novoLivro(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem cadastrar livros!");
            return "redirect:/livros";
        }

        model.addAttribute("usuarioLogado", usuarioLogado);
        model.addAttribute("livro", new Livro());
        return "livro-form";
    }

    /**
     * Processa o cadastro de um novo livro
     */
    @PostMapping("/salvar")
    public String salvar(
            @ModelAttribute Livro livro,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem cadastrar livros!");
            return "redirect:/livros";
        }

        try {
            livroService.cadastrar(livro);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Livro cadastrado com sucesso!");
            return "redirect:/livros";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Erro ao cadastrar livro: " + e.getMessage());
            return "redirect:/livros/novo";
        }
    }

    /**
     * Exibe o formulário para editar um livro
     */
    @GetMapping("/editar/{id}")
    public String editar(
            @PathVariable Long id,
            Model model,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem editar livros!");
            return "redirect:/livros";
        }

        try {
            Livro livro = livroService.buscarPorId(id)
                    .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));
            
            model.addAttribute("usuarioLogado", usuarioLogado);
            model.addAttribute("livro", livro);
            return "livro-form";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
            return "redirect:/livros";
        }
    }

    /**
     * Processa a atualização de um livro
     */
    @PostMapping("/atualizar/{id}")
    public String atualizar(
            @PathVariable Long id,
            @ModelAttribute Livro livro,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem editar livros!");
            return "redirect:/livros";
        }

        try {
            livroService.atualizar(id, livro);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Livro atualizado com sucesso!");
            return "redirect:/livros";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
            return "redirect:/livros/editar/" + id;
        }
    }

    /**
     * Exclui um livro
     */
    @GetMapping("/excluir/{id}")
    public String excluir(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem excluir livros!");
            return "redirect:/livros";
        }

        try {
            livroService.excluir(id);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Livro excluído com sucesso!");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
        }

        return "redirect:/livros";
    }

    /**
     * Exibe os detalhes de um livro
     */
    @GetMapping("/detalhes/{id}")
    public String detalhes(
            @PathVariable Long id,
            Model model,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        model.addAttribute("usuarioLogado", usuarioLogado);

        try {
            Livro livro = livroService.buscarPorId(id)
                    .orElseThrow(() -> new IllegalArgumentException("Livro não encontrado"));
            
            model.addAttribute("livro", livro);
            return "livro-detalhes";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
            return "redirect:/livros";
        }
    }
}

