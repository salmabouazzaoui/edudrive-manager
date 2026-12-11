-- ============================================================
-- M1 - Configuration de l'auto-école, audit, tentatives de connexion
-- ============================================================

-- Informations de l'auto-école (une seule ligne)
CREATE TABLE driving_school (
    id          SMALLINT PRIMARY KEY DEFAULT 1,
    name        VARCHAR(150) NOT NULL,
    address     VARCHAR(255),
    city        VARCHAR(100),
    phone       VARCHAR(20),
    email       VARCHAR(255),
    timezone    VARCHAR(50)  NOT NULL DEFAULT 'Africa/Casablanca',
    logo_url    VARCHAR(500),
    updated_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),
    version     INTEGER      NOT NULL DEFAULT 0,

    CONSTRAINT chk_single_school CHECK (id = 1)
);

-- Horaires d'ouverture (1 = lundi ... 7 = dimanche)
CREATE TABLE opening_hours (
    day_of_week SMALLINT PRIMARY KEY CHECK (day_of_week BETWEEN 1 AND 7),
    closed      BOOLEAN NOT NULL DEFAULT FALSE,
    opens_at    TIME,
    closes_at   TIME,

    CONSTRAINT chk_opening_hours CHECK (
        closed = TRUE OR (opens_at IS NOT NULL AND closes_at IS NOT NULL AND closes_at > opens_at)
    )
);

-- Lieux de rendez-vous
CREATE TABLE meeting_points (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(150)   NOT NULL,
    address     VARCHAR(255)   NOT NULL,
    latitude    NUMERIC(9, 6),
    longitude   NUMERIC(9, 6),
    active      BOOLEAN        NOT NULL DEFAULT TRUE,
    created_at  TIMESTAMPTZ    NOT NULL DEFAULT now()
);

-- Journal d'audit : ajout seul (§3.4.1)
CREATE TABLE audit_logs (
    id           BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    occurred_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),
    actor_id     BIGINT       REFERENCES users(id) ON DELETE SET NULL,
    actor_ip     INET,
    user_agent   VARCHAR(255),
    module       VARCHAR(30)  NOT NULL,   -- auth, users, packages, booking, fleet...
    action       VARCHAR(50)  NOT NULL,   -- LOGIN, PACKAGE_ADJUST, LESSON_UPDATE, DELETE, DATA_ACCESS...
    entity_type  VARCHAR(50),
    entity_id    VARCHAR(50),
    old_values   JSONB,                   -- valeurs avant
    new_values   JSONB                    -- valeurs après
);

CREATE INDEX ix_audit_occurred ON audit_logs (occurred_at DESC);
CREATE INDEX ix_audit_actor    ON audit_logs (actor_id, occurred_at DESC);
CREATE INDEX ix_audit_entity   ON audit_logs (entity_type, entity_id);
CREATE INDEX ix_audit_action   ON audit_logs (action);

-- Tentatives de connexion : détection et verrouillage
CREATE TABLE login_attempts (
    id              BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    identifier      VARCHAR(255) NOT NULL,   -- email ou téléphone saisi
    user_id         BIGINT       REFERENCES users(id) ON DELETE SET NULL,
    ip_address      INET,
    success         BOOLEAN      NOT NULL,
    failure_reason  VARCHAR(50),             -- BAD_PASSWORD, LOCKED, DISABLED, BAD_TOTP...
    attempted_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE INDEX ix_login_attempts_identifier ON login_attempts (identifier, attempted_at DESC);
CREATE INDEX ix_login_attempts_ip         ON login_attempts (ip_address, attempted_at DESC);

-- Valeurs initiales
INSERT INTO driving_school (id, name, city) VALUES (1, 'EduDrive Auto-École', 'Rabat');

INSERT INTO opening_hours (day_of_week, closed, opens_at, closes_at) VALUES
    (1, FALSE, '08:00', '19:00'),
    (2, FALSE, '08:00', '19:00'),
    (3, FALSE, '08:00', '19:00'),
    (4, FALSE, '08:00', '19:00'),
    (5, FALSE, '08:00', '19:00'),
    (6, FALSE, '08:00', '13:00'),
    (7, TRUE,  NULL,    NULL);