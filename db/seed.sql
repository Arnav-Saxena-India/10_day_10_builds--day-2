TRUNCATE transactions, accounts RESTART IDENTITY;
SELECT setseed(0.42);

INSERT INTO accounts (holder_name)
SELECT 'Customer ' || i
FROM generate_series(1, 100000) AS i;

INSERT INTO transactions
    (account_id, reference, amount, status, merchant, description, metadata, created_at)
SELECT
    1 + floor(random() * 100000)::int,
    'TXN' || lpad(i::text, 10, '0'),
    round((10 + random() * 9990)::numeric, 2),
    CASE WHEN dice < 0.01 THEN 'pending'
         WHEN dice < 0.04 THEN 'failed'
         ELSE 'completed' END::txn_status,
    shop,
    'Payment to ' || shop || ', order ' || i,
    jsonb_build_object(
        'channel', (ARRAY['upi', 'card', 'netbanking'])[1 + floor(random() * 3)::int],
        'terminal', 'T' || floor(random() * 50000)::int),
    now() - interval '2 years' * (1 - i / 10000000.0)
FROM (
    SELECT i,
           random() AS dice,
           (ARRAY['Coffee House', 'Book Store', 'Pizza Place', 'Grocery Mart', 'Fuel Station'])
               [1 + floor(random() * 5)::int] || ' ' || floor(random() * 10000)::int AS shop
    FROM generate_series(1, 10000000) AS i
) AS fake;

VACUUM ANALYZE accounts, transactions;