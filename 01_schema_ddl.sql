
-- ============================================
-- CORE BANKING FRAUD & AUDIT TRAIL
-- FILE 01: SCHEMA DDL
-- ============================================

-- Menghapus tabel lama jika ingin membuat ulang
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;

-- ============================================
-- TABLE 1: CUSTOMERS
-- ============================================

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- TABLE 2: ACCOUNTS
-- ============================================

CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance NUMERIC(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT chk_balance
        CHECK (balance >= 0),

    CONSTRAINT chk_account_type
        CHECK (account_type IN ('SAVINGS', 'CURRENT')),

    CONSTRAINT chk_account_status
        CHECK (status IN ('ACTIVE', 'INACTIVE', 'BLOCKED'))
);

-- ============================================
-- TABLE 3: TRANSACTIONS
-- ============================================

CREATE TABLE transactions (
    transaction_id INTEGER PRIMARY KEY,
    reference_no VARCHAR(30) UNIQUE NOT NULL,
    source_account_id INTEGER NOT NULL,
    destination_account_id INTEGER NOT NULL,
    amount NUMERIC(18,2) NOT NULL,
    channel VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,
    failure_reason VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_source_account
        FOREIGN KEY (source_account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_destination_account
        FOREIGN KEY (destination_account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT chk_amount
        CHECK (amount > 0),

    CONSTRAINT chk_channel
        CHECK (channel IN (
            'MOBILE_BANKING',
            'INTERNET_BANKING',
            'ATM',
            'TELLER'
        )),

    CONSTRAINT chk_transaction_status
        CHECK (status IN ('SUCCESS', 'FAILED')),

    CONSTRAINT chk_failure_reason
        CHECK (
            (status = 'SUCCESS' AND failure_reason IS NULL)
            OR
            (status = 'FAILED' AND failure_reason IS NOT NULL)
        )
);

-- ============================================
-- END OF DDL
-- ============================================
