ALTER TABLE hs.user
ADD COLUMN stripe_customer_id VARCHAR(255) UNIQUE;

CREATE TABLE hs.stripe_customer_payment_methods (
    user_id BIGINT REFERENCES hs.user(id),
    payment_method_id VARCHAR(255)
);