CREATE TABLE tenants
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    uuid UUID NOT NULL DEFAULT gen_random_uuid(),

    code VARCHAR(20) NOT NULL,

    shop_name VARCHAR(200) NOT NULL,

    legal_name VARCHAR(200),

    slug VARCHAR(120) NOT NULL,

    email VARCHAR(150),

    phone VARCHAR(30),

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_tenants
        PRIMARY KEY (id),

    CONSTRAINT uq_tenants_uuid
        UNIQUE (uuid),

    CONSTRAINT uq_tenants_code
        UNIQUE (code),

    CONSTRAINT uq_tenants_slug
        UNIQUE (slug),

    CONSTRAINT chk_tenants_status
        CHECK (status IN ('ACTIVE', 'SUSPENDED', 'DELETED'))
);

CREATE INDEX idx_tenants_status
    ON tenants (status);

CREATE INDEX idx_tenants_shop_name
    ON tenants (shop_name);