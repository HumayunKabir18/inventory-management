CREATE TABLE permissions
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    code VARCHAR(100) NOT NULL,

    name VARCHAR(150) NOT NULL,

    module VARCHAR(50) NOT NULL,

    description TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_permissions
        PRIMARY KEY (id),

    CONSTRAINT uq_permissions_code
        UNIQUE (code),

    CONSTRAINT chk_permissions_module
        CHECK (
            module IN (
            'DASHBOARD',
            'USER',
            'ROLE',
            'PRODUCT',
            'CATEGORY',
            'BRAND',
            'CUSTOMER',
            'SUPPLIER',
            'PURCHASE',
            'SALE',
            'STOCK',
            'REPORT',
            'SETTING'
            )
)
    );

CREATE INDEX idx_permissions_module
    ON permissions(module);