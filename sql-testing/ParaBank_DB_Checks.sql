-- ParaBank DB checks (local ParaBank only, HyperSQL database)
-- Replace 'your_username' and 12345 with your own username / account id.
-- Account.type: 0 = CHECKING, 1 = SAVINGS, 2 = LOAN
-- Transaction.type: 0 = Credit, 1 = Debit

-- DB_01 (TC_001): registered user is saved correctly. Expected: 1 row
SELECT id, first_name, last_name, city, zip_code, phone_number, username
FROM Customer
WHERE username = 'your_username';

-- DB_02 (TC_007): no duplicate usernames. Expected: 0 rows
SELECT username, COUNT(*) AS total
FROM Customer
GROUP BY username
HAVING COUNT(*) > 1;

-- DB_03 (TC_011 / BUG-004): users saved with blank names. Expected: 0 rows
SELECT id, first_name, last_name, username
FROM Customer
WHERE TRIM(first_name) = '' OR TRIM(last_name) = '' OR TRIM(username) = '';

-- DB_04 (TC_022): accounts of the user. Expected: same as Accounts Overview
SELECT a.id, a.type, a.balance
FROM Customer c
JOIN Account a ON a.customer_id = c.id
WHERE c.username = 'your_username'
ORDER BY a.id;

-- DB_05 (TC_023): total balance. Expected: same as Total on the UI
SELECT c.username, SUM(a.balance) AS total_balance
FROM Customer c
JOIN Account a ON a.customer_id = c.id
WHERE c.username = 'your_username'
GROUP BY c.username;

-- DB_06 (TC_028): latest entries of one account. Expected after a transfer:
-- 'Funds Transfer Sent' on From account, 'Funds Transfer Received' on To account
SELECT id, account_id, type, amount, description
FROM Transaction
WHERE account_id = 12345
ORDER BY id DESC;

-- DB_07 (TC_048 / BUG-011): bill payment is saved. Expected: 1 row per payment
SELECT id, account_id, type, amount, description
FROM Transaction
WHERE description LIKE 'Bill Payment to%'
ORDER BY id DESC;

-- DB_08 (BUG-005, 006, 008, 009): zero or negative amounts. Expected: 0 rows
SELECT id, account_id, amount, description
FROM Transaction
WHERE amount <= 0;

-- DB_09 (TC_035, TC_046): overdrawn accounts of the user. Expected: 0 rows
SELECT a.id, a.balance
FROM Customer c
JOIN Account a ON a.customer_id = c.id
WHERE c.username = 'your_username' AND a.balance < 0;
