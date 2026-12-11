package com.edudrive.administration.domain.port;

import com.edudrive.administration.domain.model.AuditEntry;

/** Port public M1 : seul point d'écriture dans audit_logs. */
public interface AuditTrail {
    void record(AuditEntry entry);
}