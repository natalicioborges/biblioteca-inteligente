package com.biblioteca.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.ArrayList;
import java.util.List;

/**
 * Entidade que representa um livro no acervo da biblioteca
 */
@Entity
@Table(name = "livros")
public class Livro {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Título é obrigatório")
    @Column(nullable = false, length = 255)
    private String titulo;

    @NotBlank(message = "Autor é obrigatório")
    @Column(nullable = false, length = 150)
    private String autor;

    @NotNull(message = "Ano é obrigatório")
    @Column(nullable = false)
    private Integer ano;

    @NotBlank(message = "Categoria é obrigatória")
    @Column(nullable = false, length = 100)
    private String categoria;

    @NotBlank(message = "Status é obrigatório")
    @Column(nullable = false, length = 20)
    private String status; // DISPONIVEL ou EMPRESTADO

    @OneToMany(mappedBy = "livro", cascade = CascadeType.ALL)
    private List<Emprestimo> emprestimos = new ArrayList<>();

    // Construtores
    public Livro() {
    }

    public Livro(String titulo, String autor, Integer ano, String categoria, String status) {
        this.titulo = titulo;
        this.autor = autor;
        this.ano = ano;
        this.categoria = categoria;
        this.status = status;
    }

    // Getters e Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getAutor() {
        return autor;
    }

    public void setAutor(String autor) {
        this.autor = autor;
    }

    public Integer getAno() {
        return ano;
    }

    public void setAno(Integer ano) {
        this.ano = ano;
    }

    public String getCategoria() {
        return categoria;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public List<Emprestimo> getEmprestimos() {
        return emprestimos;
    }

    public void setEmprestimos(List<Emprestimo> emprestimos) {
        this.emprestimos = emprestimos;
    }

    // Métodos auxiliares
    public boolean isDisponivel() {
        return "DISPONIVEL".equalsIgnoreCase(this.status);
    }

    public boolean isEmprestado() {
        return "EMPRESTADO".equalsIgnoreCase(this.status);
    }

    public void marcarComoDisponivel() {
        this.status = "DISPONIVEL";
    }

    public void marcarComoEmprestado() {
        this.status = "EMPRESTADO";
    }

    @Override
    public String toString() {
        return "Livro{" +
                "id=" + id +
                ", titulo='" + titulo + '\'' +
                ", autor='" + autor + '\'' +
                ", ano=" + ano +
                ", categoria='" + categoria + '\'' +
                ", status='" + status + '\'' +
                '}';
    }
}

