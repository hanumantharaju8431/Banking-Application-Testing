SELECT customer_id, full_name FROM qa_customer ORDER BY full_name;
SELECT account_id, account_number_masked, balance FROM qa_account WHERE customer_id = 1001;
SELECT transfer_id, amount, status, created_at FROM qa_transfer
WHERE created_at >= CURRENT_TIMESTAMP - INTERVAL '30' DAY
ORDER BY created_at DESC;
