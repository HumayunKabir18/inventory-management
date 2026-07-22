CREATE TABLE subscription_plans
(
    id BIGSERIAL NOT NULL,

    code VARCHAR(30) NOT NULL,

    name VARCHAR(100) NOT NULL,

    description TEXT,

    monthly_price NUMERIC(12,2) NOT NULL DEFAULT 0,

    yearly_price NUMERIC(12,2) NOT NULL DEFAULT 0,

    max_branches INTEGER NOT NULL,

    max_users INTEGER NOT NULL,

    max_products INTEGER NOT NULL,

    trial_days INTEGER NOT NULL DEFAULT 14,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    display_order INTEGER NOT NULL DEFAULT 1,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_subscription_plans
        PRIMARY KEY (id),

    CONSTRAINT uq_subscription_plans_code
        UNIQUE (code),

    CONSTRAINT uq_subscription_plans_name
        UNIQUE (name),

    CONSTRAINT chk_subscription_plans_monthly_price
        CHECK (monthly_price >= 0),

    CONSTRAINT chk_subscription_plans_yearly_price
        CHECK (yearly_price >= 0),

    CONSTRAINT chk_subscription_plans_trial_days
        CHECK (trial_days >= 0)
);

CREATE INDEX idx_subscription_plans_code
    ON subscription_plans(code);

CREATE INDEX idx_subscription_plans_active
    ON subscription_plans(is_active);