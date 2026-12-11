package com.edudrive.packages.domain.model;

public record ReserveHoursCommand(
        long studentId,
        long lessonId,
        int minutes,
        String idempotencyKey,
        boolean overdraftAuthorized,   // dépassement autorisé par le secrétaire (§4)
        Long authorizedBy
) {}