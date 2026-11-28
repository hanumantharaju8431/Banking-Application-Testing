-- Fictional QA training schema. Do not use with a real bank.
CREATE TABLE qa_customer (
  customer_id BIGINT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL
);
CREATE TABLE qa_account (
  account_id BIGINT PRIMARY KEY,
  customer_id BIGINT NOT NULL,
  account_number_masked VARCHAR(24) NOT NULL,
  balance DECIMAL(14,2) NOT NULL CHECK (balance >= 0),
  currency CHAR(3) NOT NULL DEFAULT 'INR',
  FOREIGN KEY (customer_id) REFERENCES qa_customer(customer_id)
);
CREATE TABLE qa_transfer (
  transfer_id BIGINT PRIMARY KEY,
  from_account_id BIGINT NOT NULL,
  to_account_id BIGINT NOT NULL,
  amount DECIMAL(14,2) NOT NULL CHECK (amount > 0),
  status VARCHAR(20) NOT NULL,
  created_at TIMESTAMP NOT NULL,
  FOREIGN KEY (from_account_id) REFERENCES qa_account(account_id),
  FOREIGN KEY (to_account_id) REFERENCES qa_account(account_id)
);
