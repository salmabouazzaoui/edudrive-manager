package com.edudrive.packages.domain.model;

/** Crédit d'examens blancs d'un élève, selon son forfait. */
public record MockExamCredit(long studentId, int total, int used) {

    public int remaining() {
        return total - used;
    }
}
