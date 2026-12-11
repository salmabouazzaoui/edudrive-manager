-- ============================================================
-- M1 - Forfaits de formation et registre des heures
-- ============================================================

-- Catalogue des forfaits configurés par l'admin (§3.4.2)
CREATE TABLE package_offers (
    id                  SERIAL PRIMARY KEY,
    code                VARCHAR(40)  NOT NULL UNIQUE,
    label               VARCHAR(150) NOT NULL,
    license_category_id SMALLINT     NOT NULL REFERENCES license_categories(id),
    driving_minutes     INTEGER      NOT NULL CHECK (driving_minutes > 0),
    mock_exams_count    INTEGER      NOT NULL DEFAULT 0 CHECK (mock_exams_count >= 0),
    validity_days       INTEGER      NOT NULL CHECK (validity_days > 0),
    active              BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at          TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- Forfait attribué à un élève (§3.3.2)
CREATE TABLE student_packages (
    id                   BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id           BIGINT      NOT NULL REFERENCES student_profiles(user_id) ON DELETE CASCADE,
    offer_id             INTEGER     NOT NULL REFERENCES package_offers(id),
    status               VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    starts_on            DATE        NOT NULL DEFAULT CURRENT_DATE,
    expires_on           DATE        NOT NULL,

    -- Soldes dénormalisés pour des contrôles rapides et concurrents.
    -- Le registre ci-dessous reste la source de vérité.
    total_minutes        INTEGER     NOT NULL,
    reserved_minutes     INTEGER     NOT NULL DEFAULT 0 CHECK (reserved_minutes >= 0),
    consumed_minutes     INTEGER     NOT NULL DEFAULT 0 CHECK (consumed_minutes >= 0),
    total_mock_exams     INTEGER     NOT NULL DEFAULT 0,
    used_mock_exams      INTEGER     NOT NULL DEFAULT 0 CHECK (used_mock_exams >= 0),

    assigned_by          BIGINT      REFERENCES users(id) ON DELETE SET NULL,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    version              INTEGER     NOT NULL DEFAULT 0,   -- verrou optimiste

    CONSTRAINT chk_pkg_status CHECK (status IN ('ACTIVE', 'EXHAUSTED', 'EXPIRED', 'CANCELLED')),
    CONSTRAINT chk_pkg_dates  CHECK (expires_on >= starts_on)
);

-- Un seul forfait actif par élève
CREATE UNIQUE INDEX ux_student_active_package
    ON student_packages (student_id) WHERE status = 'ACTIVE';

CREATE INDEX ix_student_packages_expires ON student_packages (expires_on) WHERE status = 'ACTIVE';

-- Registre des mouvements : append-only, jamais modifié ni supprimé
CREATE TABLE package_ledger_entries (
    id                 BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_package_id BIGINT      NOT NULL REFERENCES student_packages(id) ON DELETE CASCADE,
    entry_type         VARCHAR(20) NOT NULL,
    minutes_delta      INTEGER     NOT NULL DEFAULT 0,
    mock_exams_delta   INTEGER     NOT NULL DEFAULT 0,
    lesson_ref         BIGINT,                 -- id de leçon M2, sans FK (autre domaine)
    idempotency_key    VARCHAR(100) UNIQUE,    -- évite les doubles écritures en cas de reprise
    reason             VARCHAR(255),
    author_id          BIGINT      REFERENCES users(id) ON DELETE SET NULL,
    created_at         TIMESTAMPTZ NOT NULL DEFAULT now(),

    CONSTRAINT chk_ledger_type CHECK (entry_type IN (
        'CREDIT',          -- attribution initiale
        'RESERVE',         -- réservation d'une leçon
        'RELEASE',         -- annulation gratuite
        'CONSUME',         -- leçon terminée
        'PENALTY',         -- annulation tardive ou absence
        'ADJUST',          -- ajout ou retrait manuel
        'MOCK_EXAM_USE'    -- examen blanc consommé
    )),
    -- Ajustement manuel : motif obligatoire (§3.3.2)
    CONSTRAINT chk_ledger_adjust_reason CHECK (entry_type <> 'ADJUST' OR reason IS NOT NULL)
);

CREATE INDEX ix_ledger_package ON package_ledger_entries (student_package_id, created_at);
CREATE INDEX ix_ledger_lesson  ON package_ledger_entries (lesson_ref) WHERE lesson_ref IS NOT NULL;

-- Historique des prolongations de validité (§3.3.2)
CREATE TABLE package_extensions (
    id                 BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_package_id BIGINT       NOT NULL REFERENCES student_packages(id) ON DELETE CASCADE,
    old_expires_on     DATE         NOT NULL,
    new_expires_on     DATE         NOT NULL,
    reason             VARCHAR(255) NOT NULL,
    author_id          BIGINT       REFERENCES users(id) ON DELETE SET NULL,
    created_at         TIMESTAMPTZ  NOT NULL DEFAULT now(),

    CONSTRAINT chk_extension_dates CHECK (new_expires_on > old_expires_on)
);