CREATE TABLE roles
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    uuid UUID NOT NULL DEFAULT gen_random_uuid(),

    tenant_id BIGINT NOT NULL,

    code VARCHAR(50) NOT NULL,

    name VARCHAR(100) NOT NULL,

    description TEXT,

    is_system BOOLEAN NOT NULL DEFAULT FALSE,

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_roles
        PRIMARY KEY (id),

    CONSTRAINT uq_roles_uuid
        UNIQUE (uuid),

    CONSTRAINT uq_roles_tenant_code
        UNIQUE (tenant_id, code),

    CONSTRAINT uq_roles_tenant_name
        UNIQUE (tenant_id, name),

    CONSTRAINT fk_roles_tenant
        FOREIGN KEY (tenant_id)
            REFERENCES tenants(id),

    CONSTRAINT chk_roles_status
        CHECK (status IN ('ACTIVE', 'INACTIVE'))
);

CREATE INDEX idx_roles_tenant
    ON roles (tenant_id);

CREATE INDEX idx_roles_status
    ON roles (status);

CREATE INDEX idx_roles_name
    ON roles (name);