package com.biblioteca.controller;

import com.biblioteca.model.Emprestimo;
import com.biblioteca.model.Livro;
import com.biblioteca.model.Usuario;
import com.biblioteca.service.EmprestimoService;
import com.biblioteca.service.LivroService;
import com.biblioteca.service.UsuarioService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * Controller para gerenciamento de empréstimos
 */
@Controller
@RequestMapping("/emprestimos")
public class EmprestimoController {

    @Autowired
    private EmprestimoService emprestimoService;

    @Autowired
    private LivroService livroService;

    @Autowired
    private UsuarioService usuarioService;

    /**
     * Lista todos os empréstimos
     */
    @GetMapping
    public String listar(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Você precisa estar logado para acessar esta página!");
            return "redirect:/usuarios/login";
        }

        model.addAttribute("usuarioLogado", usuarioLogado);

        List<Emprestimo> emprestimos;
        
        // Se for aluno, mostra apenas seus empréstimos
        if (usuarioLogado.isAluno()) {
            emprestimos = emprestimoService.buscarPorUsuario(usuarioLogado);
        } else {
            // Se for bibliotecário, mostra todos os empréstimos
            emprestimos = emprestimoService.listarTodos();
        }

        model.addAttribute("emprestimos", emprestimos);
        model.addAttribute("totalEmprestimos", emprestimos.size());
        model.addAttribute("emprestimosAtivos", emprestimoService.contarAtivos());

        return "emprestimos";
    }

    /**
     * Exibe o formulário para registrar um novo empréstimo
     */
    @GetMapping("/novo")
    public String novoEmprestimo(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem registrar empréstimos!");
            return "redirect:/emprestimos";
        }

        model.addAttribute("usuarioLogado", usuarioLogado);
        
        // Lista de livros disponíveis
        List<Livro> livrosDisponiveis = livroService.buscarDisponiveis();
        model.addAttribute("livrosDisponiveis", livrosDisponiveis);
        
        // Lista de usuários (alunos)
        List<Usuario> alunos = usuarioService.buscarPorTipo("ALUNO");
        model.addAttribute("alunos", alunos);

        return "emprestimo-form";
    }

    /**
     * Processa o registro de um novo empréstimo
     */
    @PostMapping("/registrar")
    public String registrar(
            @RequestParam Long usuarioId,
            @RequestParam Long livroId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem registrar empréstimos!");
            return "redirect:/emprestimos";
        }

        try {
            emprestimoService.registrarEmprestimo(usuarioId, livroId);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Empréstimo registrado com sucesso!");
            return "redirect:/emprestimos";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
            return "redirect:/emprestimos/novo";
        }
    }

    /**
     * Registra a devolução de um empréstimo
     */
    @GetMapping("/devolver/{id}")
    public String devolver(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem registrar devoluções!");
            return "redirect:/emprestimos";
        }

        try {
            emprestimoService.registrarDevolucao(id);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Devolução registrada com sucesso!");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
        }

        return "redirect:/emprestimos";
    }

    /**
     * Exclui um empréstimo
     */
    @GetMapping("/excluir/{id}")
    public String excluir(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null || !usuarioLogado.isBibliotecario()) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Apenas bibliotecários podem excluir empréstimos!");
            return "redirect:/emprestimos";
        }

        try {
            emprestimoService.excluir(id);
            redirectAttributes.addFlashAttribute("mensagemSucesso", 
                "Empréstimo excluído com sucesso!");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
        }

        return "redirect:/emprestimos";
    }

    /**
     * Exibe os detalhes de um empréstimo
     */
    @GetMapping("/detalhes/{id}")
    public String detalhes(
            @PathVariable Long id,
            Model model,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Você precisa estar logado para acessar esta página!");
            return "redirect:/usuarios/login";
        }

        model.addAttribute("usuarioLogado", usuarioLogado);

        try {
            Emprestimo emprestimo = emprestimoService.buscarPorId(id)
                    .orElseThrow(() -> new IllegalArgumentException("Empréstimo não encontrado"));
            
            model.addAttribute("emprestimo", emprestimo);
            return "emprestimo-detalhes";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensagemErro", e.getMessage());
            return "redirect:/emprestimos";
        }
    }

    /**
     * Exibe o histórico de empréstimos do usuário logado
     */
    @GetMapping("/historico")
    public String historico(Model model, HttpSession session, RedirectAttributes redirectAttributes) {
        Usuario usuarioLogado = (Usuario) session.getAttribute("usuarioLogado");
        
        if (usuarioLogado == null) {
            redirectAttributes.addFlashAttribute("mensagemErro", 
                "Você precisa estar logado para acessar esta página!");
            return "redirect:/usuarios/login";
        }

        model.addAttribute("usuarioLogado", usuarioLogado);
        
        List<Emprestimo> historico = emprestimoService.buscarHistoricoPorUsuario(usuarioLogado.getId());
        model.addAttribute("emprestimos", historico);

        return "historico-emprestimos";
    }
}

