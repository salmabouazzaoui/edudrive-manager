package com.edudrive.packages.domain.model;

public class NoActivePackageException extends RuntimeException {
    public NoActivePackageException(long studentId) {
        super("Aucun forfait actif pour l'élève " + studentId);
    }
}