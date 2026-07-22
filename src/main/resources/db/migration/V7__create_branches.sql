CREATE TABLE branches
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    uuid UUID NOT NULL DEFAULT gen_random_uuid(),

    tenant_id BIGINT NOT NULL,

    code VARCHAR(20) NOT NULL,

    name VARCHAR(200) NOT NULL,

    email VARCHAR(150),

    phone VARCHAR(30),

    address TEXT,

    is_head_office BOOLEAN NOT NULL DEFAULT FALSE,

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_branches
        PRIMARY KEY (id),

    CONSTRAINT uq_branches_uuid
        UNIQUE (uuid),

    CONSTRAINT uq_branches_tenant_code
        UNIQUE (tenant_id, code),

    CONSTRAINT uq_branches_tenant_name
        UNIQUE (tenant_id, name),

    CONSTRAINT fk_branches_tenant
        FOREIGN KEY (tenant_id)
            REFERENCES tenants(id),

    CONSTRAINT chk_branches_status
        CHECK (status IN ('ACTIVE', 'INACTIVE'))
);

CREATE INDEX idx_branches_tenant
    ON branches (tenant_id);

CREATE INDEX idx_branches_status
    ON branches (status);

CREATE INDEX idx_branches_name
    ON branches (name);