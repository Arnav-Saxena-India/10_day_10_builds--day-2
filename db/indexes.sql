-- Q1: an account's latest transactions
CREATE INDEX idx_txn_account_created
ON transactions (account_id, created_at DESC);