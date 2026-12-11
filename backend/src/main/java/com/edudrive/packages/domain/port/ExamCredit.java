package com.edudrive.packages.domain.port;

import com.edudrive.packages.domain.model.MockExamCredit;

/** Port public M1 : heures effectuées et quotas d'examens blancs, pour M3. */
public interface ExamCredit {

    /** Nombre d'examens blancs inclus, utilisés et restants. */
    MockExamCredit getMockExamCredit(long studentId);

    /** Consomme un examen blanc (idempotent : même clé = pas de double décompte). */
    void consumeMockExam(long studentId, long mockExamRef, String idempotencyKey);


    int getConsumedDrivingMinutes(long studentId);
}
