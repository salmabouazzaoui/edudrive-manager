package com.edudrive.users.domain.model;

public record StudentSummary(
        long studentId,
        String firstName,
        String lastName,
        String licenseCategoryCode,
        Long referentInstructorId,
        String status
) {}