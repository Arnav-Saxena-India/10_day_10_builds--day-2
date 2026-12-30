DROP TABLE IF EXISTS transactions,accounts;
DROP TYPE IF EXISTS txn_status;

CREATE TYPE txn_status AS ENUM('pending','completed','failed');

CREATE TABLE accounts(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    holder_name TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE transactions(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id INT  NOT NULL REFERENCES accounts(id),
    reference TEXT NOT NULL,
    amount NUMERIC (12,2) NOT NULL ,
    status txn_status NOT NULL DEFAULT 'pending' ,
    merchant TEXT NOT NULL,
    description TEXT NOT NULL,
    metadata JSONB NOT NULL DEFAULT '{}',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);