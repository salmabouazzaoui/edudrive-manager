package com.edudrive.packages.domain.model;

import java.time.LocalDate;

public record PackageBalance(
        long studentId,
        long packageId,
        int totalMinutes,
        int reservedMinutes,
        int consumedMinutes,
        LocalDate expiresOn,
        String status
) {
    public int availableMinutes() {
        return totalMinutes - reservedMinutes - consumedMinutes;
    }
}