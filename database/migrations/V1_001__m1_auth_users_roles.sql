-- ============================================================
-- M1 - Comptes, rôles (RBAC), jetons et codes à usage unique
-- ============================================================

-- Rôles
CREATE TABLE roles (
    id          SMALLSERIAL PRIMARY KEY,
    code        VARCHAR(30)  NOT NULL UNIQUE,
    label       VARCHAR(100) NOT NULL
);

-- Permissions (RBAC granulaire, §3.4.1)
CREATE TABLE permissions (
    id          SERIAL PRIMARY KEY,
    code        VARCHAR(80)  NOT NULL UNIQUE,
    description VARCHAR(255)
);

CREATE TABLE role_permissions (
    role_id       SMALLINT NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    permission_id INTEGER  NOT NULL REFERENCES permissions(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

-- Utilisateurs
CREATE TABLE users (
    id                    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email                 VARCHAR(255),
    phone                 VARCHAR(20),
    password_hash         VARCHAR(100) NOT NULL,          -- BCrypt
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    photo_url             VARCHAR(500),
    status                VARCHAR(20)  NOT NULL DEFAULT 'PENDING',
    failed_login_attempts INTEGER      NOT NULL DEFAULT 0,
    locked_until          TIMESTAMPTZ,
    totp_secret           VARCHAR(255),                   -- chiffré côté application
    totp_enabled          BOOLEAN      NOT NULL DEFAULT FALSE,
    last_login_at         TIMESTAMPTZ,
    created_at            TIMESTAMPTZ  NOT NULL DEFAULT now(),
    updated_at            TIMESTAMPTZ  NOT NULL DEFAULT now(),
    version               INTEGER      NOT NULL DEFAULT 0, -- verrou optimiste JPA

    CONSTRAINT chk_users_contact CHECK (email IS NOT NULL OR phone IS NOT NULL),
    CONSTRAINT chk_users_status  CHECK (status IN ('PENDING', 'ACTIVE', 'DISABLED', 'LOCKED'))
);

CREATE UNIQUE INDEX ux_users_email ON users (LOWER(email)) WHERE email IS NOT NULL;
CREATE UNIQUE INDEX ux_users_phone ON users (phone)        WHERE phone IS NOT NULL;

CREATE TABLE user_roles (
    user_id BIGINT   NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id SMALLINT NOT NULL REFERENCES roles(id),
    PRIMARY KEY (user_id, role_id)
);

-- Jetons de rafraîchissement JWT (stockés hachés)
CREATE TABLE refresh_tokens (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id     BIGINT       NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    token_hash  VARCHAR(128) NOT NULL UNIQUE,
    expires_at  TIMESTAMPTZ  NOT NULL,
    revoked_at  TIMESTAMPTZ,
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE INDEX ix_refresh_tokens_user ON refresh_tokens (user_id);

-- Codes à usage unique : activation, OTP, réinitialisation du mot de passe
CREATE TABLE one_time_codes (
    id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id     BIGINT       NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    purpose     VARCHAR(30)  NOT NULL,
    code_hash   VARCHAR(128) NOT NULL,
    expires_at  TIMESTAMPTZ  NOT NULL,
    used_at     TIMESTAMPTZ,
    attempts    INTEGER      NOT NULL DEFAULT 0,
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now(),

    CONSTRAINT chk_otc_purpose CHECK (purpose IN ('ACTIVATION', 'LOGIN_OTP', 'PASSWORD_RESET'))
);

CREATE INDEX ix_otc_user_purpose ON one_time_codes (user_id, purpose);

-- Rôles par défaut (§2.2)
INSERT INTO roles (code, label) VALUES
    ('STUDENT',    'Élève'),
    ('INSTRUCTOR', 'Moniteur'),
    ('SECRETARY',  'Secrétaire / Gestionnaire'),
    ('ADMIN',      'Administrateur');