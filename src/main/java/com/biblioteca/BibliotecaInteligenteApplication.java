package com.biblioteca;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Classe principal da aplicação Biblioteca Inteligente
 * Sistema de gerenciamento de biblioteca escolar
 * 
 * @author Projeto Integrador
 * @version 1.0
 */
@SpringBootApplication
public class BibliotecaInteligenteApplication {

    public static void main(String[] args) {
        SpringApplication.run(BibliotecaInteligenteApplication.class, args);
        System.out.println("\n===========================================");
        System.out.println("   BIBLIOTECA INTELIGENTE INICIADA!");
        System.out.println("   Acesse: http://localhost:8080");
        System.out.println("===========================================\n");
    }
}

