package com.edudrive.administration.domain.model;

import java.util.Map;

public record AuditEntry(
        Long actorId,
        String actorIp,
        String module,
        String action,
        String entityType,
        String entityId,
        Map<String, Object> oldValues,
        Map<String, Object> newValues
) {}