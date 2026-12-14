
-- ============================================
-- FILE 02: SEED DATA DML
-- ============================================

-- ============================================
-- INSERT CUSTOMERS
-- ============================================

INSERT INTO customers
(customer_id, full_name, email, phone)
VALUES
(1, 'Budi Hermawan', 'budi@gmail.com', '081234567801'),
(2, 'Siti Aminah', 'siti@gmail.com', '081234567802'),
(3, 'Andi Pratama', 'andi@gmail.com', '081234567803'),
(4, 'Rina Hermawan', 'rina@gmail.com', '081234567804');

-- ============================================
-- INSERT ACCOUNTS
-- ============================================

INSERT INTO accounts
(account_id, customer_id, account_number,
 account_type, balance, status)
VALUES
(101, 1, '1122334455', 'SAVINGS', 15000000, 'ACTIVE'),
(102, 2, '2233445566', 'SAVINGS', 3500000, 'ACTIVE'),
(103, 3, '3344556677', 'SAVINGS', 25000000, 'ACTIVE'),
(104, 4, '4455667788', 'SAVINGS', 8000000, 'INACTIVE');

-- ============================================
-- INSERT TRANSACTIONS
-- ============================================

INSERT INTO transactions
(transaction_id, reference_no, source_account_id,
 destination_account_id, amount, channel,
 status, failure_reason)
VALUES

-- 1. Transfer sukses
(1, 'TRX-2026-0001', 101, 102, 2500000,
 'MOBILE_BANKING', 'SUCCESS', NULL),

-- 2. Transfer sukses
(2, 'TRX-2026-0002', 102, 103, 750000,
 'ATM', 'SUCCESS', NULL),

-- 3. Gagal karena over limit
(3, 'TRX-2026-0003', 103, 101, 60000000,
 'MOBILE_BANKING', 'FAILED', 'OVER TRANSFER LIMIT'),

-- 4. Gagal karena saldo kurang
(4, 'TRX-2026-0004', 102, 101, 12000000,
 'MOBILE_BANKING', 'FAILED', 'INSUFFICIENT BALANCE'),

-- 5. Transfer sukses
(5, 'TRX-2026-0005', 101, 104, 5000000,
 'MOBILE_BANKING', 'SUCCESS', NULL),

-- 6. Gagal karena batas transaksi harian
(6, 'TRX-2026-0006', 104, 102, 1200000,
 'INTERNET_BANKING', 'FAILED', 'DAILY TRANSFER LIMIT EXCEEDED');

-- ============================================
-- END OF SEED DATA
-- ============================================
