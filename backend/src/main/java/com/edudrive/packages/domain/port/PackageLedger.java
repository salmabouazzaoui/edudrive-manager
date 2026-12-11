package com.edudrive.packages.domain.port;

import com.edudrive.packages.domain.model.*;

/**
 * Port public M1 : M2 décide du cycle de la leçon, M1 écrit le registre.
 * Toutes les écritures sont idempotentes (même clé = même résultat, sans double écriture).
 */
public interface PackageLedger {

    PackageBalance getBalance(long studentId);

    /** Réservation : retient les minutes. Lève InsufficientBalanceException ou NoActivePackageException. */
    PackageBalance reserve(ReserveHoursCommand command);

    /** Annulation gratuite : libère la retenue de la leçon. */
    PackageBalance release(long lessonId, String idempotencyKey);

    /** Leçon terminée : transforme la retenue en consommation, avec la durée facturée. */
    PackageBalance consume(long lessonId, int billedMinutes, String idempotencyKey);

    /** Annulation tardive ou absence : décompte la retenue. */
    PackageBalance penalize(long lessonId, PenaltyReason reason, String idempotencyKey);
}