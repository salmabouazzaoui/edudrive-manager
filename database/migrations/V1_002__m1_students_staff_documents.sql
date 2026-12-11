-- ============================================================
-- M1 - Catégories de permis, élèves, personnel, pièces justificatives
-- ============================================================

-- Catégories de permis proposées par l'auto-école (§3.4.2)
CREATE TABLE license_categories (
    id          SMALLSERIAL PRIMARY KEY,
    code        VARCHAR(10)  NOT NULL UNIQUE,
    label       VARCHAR(100) NOT NULL,
    active      BOOLEAN      NOT NULL DEFAULT TRUE
);

-- Profil élève : 1-1 avec users
CREATE TABLE student_profiles (
    user_id                BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    license_category_id    SMALLINT    NOT NULL REFERENCES license_categories(id),
    referent_instructor_id BIGINT      REFERENCES users(id) ON DELETE SET NULL,
    birth_date             DATE,
    address                VARCHAR(255),
    city                   VARCHAR(100),
    registration_date      DATE        NOT NULL DEFAULT CURRENT_DATE,
    status                 VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at             TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at             TIMESTAMPTZ NOT NULL DEFAULT now(),
    version                INTEGER     NOT NULL DEFAULT 0,

    CONSTRAINT chk_student_status CHECK (status IN ('ACTIVE', 'SUSPENDED', 'COMPLETED', 'ARCHIVED'))
);

CREATE INDEX ix_student_referent ON student_profiles (referent_instructor_id);

-- Profil du personnel (moniteurs, secrétaires, admins)
CREATE TABLE staff_profiles (
    user_id             BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    hire_date           DATE,
    instructor_license  VARCHAR(50),        -- numéro d'autorisation d'enseigner
    active              BOOLEAN     NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
    version             INTEGER     NOT NULL DEFAULT 0
);

-- Catégories enseignées par un moniteur (habilitations)
CREATE TABLE staff_license_categories (
    staff_id            BIGINT   NOT NULL REFERENCES staff_profiles(user_id) ON DELETE CASCADE,
    license_category_id SMALLINT NOT NULL REFERENCES license_categories(id),
    PRIMARY KEY (staff_id, license_category_id)
);

-- Types de pièces justificatives
CREATE TABLE document_types (
    id               SMALLSERIAL PRIMARY KEY,
    code             VARCHAR(40)  NOT NULL UNIQUE,
    label            VARCHAR(100) NOT NULL,
    required         BOOLEAN      NOT NULL DEFAULT TRUE,
    validity_months  INTEGER                 -- NULL = pas d'expiration
);

-- Pièces du dossier d'un élève
CREATE TABLE student_documents (
    id               BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id       BIGINT      NOT NULL REFERENCES student_profiles(user_id) ON DELETE CASCADE,
    document_type_id SMALLINT    NOT NULL REFERENCES document_types(id),
    status           VARCHAR(20) NOT NULL DEFAULT 'MISSING',
    file_key         VARCHAR(500),           -- clé dans le stockage privé
    received_at      TIMESTAMPTZ,
    validated_at     TIMESTAMPTZ,
    validated_by     BIGINT      REFERENCES users(id) ON DELETE SET NULL,
    expires_at       DATE,
    comment          VARCHAR(255),
    created_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
    version          INTEGER     NOT NULL DEFAULT 0,

    CONSTRAINT chk_doc_status CHECK (status IN ('MISSING', 'RECEIVED', 'VALIDATED', 'EXPIRED')),
    CONSTRAINT ux_student_document UNIQUE (student_id, document_type_id)
);

CREATE INDEX ix_student_documents_status  ON student_documents (status);
CREATE INDEX ix_student_documents_expires ON student_documents (expires_at) WHERE expires_at IS NOT NULL;

-- Données de référence
INSERT INTO license_categories (code, label) VALUES
    ('A', 'Moto'),
    ('B', 'Voiture'),
    ('C', 'Poids lourd'),
    ('D', 'Transport en commun');

INSERT INTO document_types (code, label, required, validity_months) VALUES
    ('ID_CARD',             'Pièce d''identité',      TRUE,  NULL),
    ('MEDICAL_CERTIFICATE', 'Certificat médical',     TRUE,  12),
    ('PHOTO',               'Photos d''identité',     TRUE,  NULL),
    ('PROOF_OF_ADDRESS',    'Justificatif de domicile', FALSE, 3);