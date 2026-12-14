
-- ============================================
-- FILE 03: QA VALIDATION QUERIES
-- ============================================

-- QUERY 1
-- Rekening aktif dengan saldo Rp1 juta - Rp20 juta
-- Urutkan saldo tertinggi ke terendah

SELECT
    account_number,
    account_type,
    balance,
    status
FROM accounts
WHERE status = 'ACTIVE'
AND balance BETWEEN 1000000 AND 20000000
ORDER BY balance DESC;


-- QUERY 2
-- Transaksi MOBILE_BANKING dengan status SUCCESS

SELECT
    reference_no,
    source_account_id,
    destination_account_id,
    amount,
    channel,
    status
FROM transactions
WHERE channel = 'MOBILE_BANKING'
AND status = 'SUCCESS';


-- QUERY 3
-- Nasabah dengan nama mengandung Hermawan atau Aminah
-- Tanpa memperhatikan huruf besar/kecil

SELECT
    customer_id,
    full_name,
    email,
    phone
FROM customers
WHERE full_name ILIKE '%Hermawan%'
OR full_name ILIKE '%Aminah%';


-- QUERY 4
-- Menampilkan 2 transaksi dengan nominal terbesar

SELECT
    reference_no,
    source_account_id,
    destination_account_id,
    amount,
    status
FROM transactions
ORDER BY amount DESC
LIMIT 2;


-- QUERY 5
-- Menampilkan transaksi gagal beserta alasannya
-- Nomor referensi diawali TRX-2026

SELECT
    reference_no,
    source_account_id,
    destination_account_id,
    amount,
    status,
    failure_reason
FROM transactions
WHERE status = 'FAILED'
AND reference_no LIKE 'TRX-2026%';


-- ============================================
-- END OF QA VALIDATION QUERIES
-- ============================================
