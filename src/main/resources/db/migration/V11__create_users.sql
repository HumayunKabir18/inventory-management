CREATE TABLE users
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    uuid UUID NOT NULL DEFAULT gen_random_uuid(),

    tenant_id BIGINT NOT NULL,

    branch_id BIGINT,

    username VARCHAR(50) NOT NULL,

    email VARCHAR(150),

    phone VARCHAR(30),

    password_hash VARCHAR(255) NOT NULL,

    full_name VARCHAR(200) NOT NULL,

    profile_image_url VARCHAR(500),

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',

    failed_login_attempts INTEGER NOT NULL DEFAULT 0,

    locked_until TIMESTAMPTZ,

    last_login_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_users
        PRIMARY KEY (id),

    CONSTRAINT uq_users_uuid
        UNIQUE (uuid),

    CONSTRAINT uq_users_tenant_username
        UNIQUE (tenant_id, username),

    CONSTRAINT uq_users_tenant_email
        UNIQUE (tenant_id, email),

    CONSTRAINT uq_users_tenant_phone
        UNIQUE (tenant_id, phone),

    CONSTRAINT fk_users_tenant
        FOREIGN KEY (tenant_id)
            REFERENCES tenants(id)
            ON UPDATE RESTRICT
            ON DELETE RESTRICT,

    CONSTRAINT fk_users_branch
        FOREIGN KEY (branch_id)
            REFERENCES branches(id)
            ON UPDATE RESTRICT
            ON DELETE RESTRICT,

    CONSTRAINT chk_users_status
        CHECK (status IN ('ACTIVE', 'LOCKED', 'DISABLED')),

    CONSTRAINT chk_users_failed_login_attempts
        CHECK (failed_login_attempts >= 0)
);

CREATE INDEX idx_users_tenant
    ON users (tenant_id);

CREATE INDEX idx_users_branch
    ON users (branch_id);

CREATE INDEX idx_users_status
    ON users (status);

CREATE INDEX idx_users_full_name
    ON users (full_name);