CREATE TABLE subscriptions
(
    id BIGINT GENERATED ALWAYS AS IDENTITY,

    uuid UUID NOT NULL DEFAULT gen_random_uuid(),

    tenant_id BIGINT NOT NULL,

    subscription_plan_id BIGINT NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'TRIAL',

    billing_cycle VARCHAR(20) NOT NULL DEFAULT 'MONTHLY',

    monthly_price NUMERIC(12,2) NOT NULL,

    yearly_price NUMERIC(12,2) NOT NULL,

    start_date DATE NOT NULL,

    end_date DATE NOT NULL,

    next_billing_date DATE NOT NULL,

    auto_renew BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_subscriptions
        PRIMARY KEY (id),

    CONSTRAINT uq_subscriptions_uuid
        UNIQUE (uuid),

    CONSTRAINT fk_subscriptions_tenant
        FOREIGN KEY (tenant_id)
            REFERENCES tenants(id),

    CONSTRAINT fk_subscriptions_plan
        FOREIGN KEY (subscription_plan_id)
            REFERENCES subscription_plans(id),

    CONSTRAINT chk_subscriptions_status
        CHECK (status IN ('TRIAL', 'ACTIVE', 'GRACE_PERIOD', 'CANCELLED')),

    CONSTRAINT chk_subscriptions_billing_cycle
        CHECK (billing_cycle IN ('MONTHLY', 'YEARLY')),

    CONSTRAINT chk_subscriptions_monthly_price
        CHECK (monthly_price >= 0),

    CONSTRAINT chk_subscriptions_yearly_price
        CHECK (yearly_price >= 0),

    CONSTRAINT chk_subscriptions_dates
        CHECK (start_date <= end_date)
);

CREATE INDEX idx_subscriptions_tenant
    ON subscriptions (tenant_id);

CREATE INDEX idx_subscriptions_plan
    ON subscriptions (subscription_plan_id);

CREATE INDEX idx_subscriptions_status
    ON subscriptions (status);

CREATE INDEX idx_subscriptions_next_billing
    ON subscriptions (next_billing_date);