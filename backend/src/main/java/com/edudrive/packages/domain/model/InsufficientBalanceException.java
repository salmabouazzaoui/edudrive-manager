package com.edudrive.packages.domain.model;

public class InsufficientBalanceException extends RuntimeException {
    public InsufficientBalanceException(long studentId, int requested, int available) {
        super("Solde insuffisant pour l'élève " + studentId
                + " : demandé " + requested + " min, disponible " + available + " min");
    }
}