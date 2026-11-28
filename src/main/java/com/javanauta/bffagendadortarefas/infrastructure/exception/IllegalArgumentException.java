package com.javanauta.bffagendadortarefas.infrastructure.exception;

// Exceção personalizada para representar argumentos inválidos.
public class IllegalArgumentException extends RuntimeException {

  // Cria uma exceção com uma mensagem de erro.
  public IllegalArgumentException(String mensagem) {
    super(mensagem);
  }

  // Cria uma exceção com uma mensagem e a causa do erro.
  public IllegalArgumentException(String mensagem, Throwable throwable) {
    super(mensagem, throwable);
  }
}