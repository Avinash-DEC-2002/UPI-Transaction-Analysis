-- ADD CONSTRAINT Not null, unique and check --


show tables;

describe customer_master;
ALTER TABLE customer_master
MODIFY full_name VARCHAR(30) NOT NULL;
ALTER TABLE customer_master
ADD CONSTRAINT uq_mobile UNIQUE (mobile_number);
ALTER TABLE customer_master
ADD CONSTRAINT chk_age CHECK (age >= 18);
SHOW INDEX FROM customer_master;
SHOW CREATE TABLE customer_master;

describe device_info;
ALTER TABLE device_info
MODIFY device_id VARCHAR(20) NOT NULL;
ALTER TABLE device_info
ADD CONSTRAINT uq_device_id UNIQUE (device_id);
ALTER TABLE device_info
ADD CONSTRAINT chk_device_type
CHECK (device_type IN ('Android','feature_phone','tablet', 'iOS'));
SELECT DISTINCT device_type
FROM device_info;

DESCRIBE customer_feedback_surveys;
ALTER TABLE customer_feedback_surveys
MODIFY feedback_id VARCHAR(20) NOT NULL;
ALTER TABLE customer_feedback_surveys
ADD CONSTRAINT chk_satisfaction
CHECK (satisfaction_score BETWEEN 1 AND 5);

SELECT CONSTRAINT_NAME, CHECK_CLAUSE
FROM information_schema.CHECK_CONSTRAINTS
WHERE CONSTRAINT_NAME = 'chk_satisfaction';
SHOW CREATE TABLE customer_feedback_surveys;

describe device_info;
SHOW CREATE TABLE device_info;
ALTER TABLE device_info
ADD CONSTRAINT chk_is_rooted
CHECK (is_rooted IN ('true', 'false'));

describe fraud_alert_history;
SHOW CREATE TABLE fraud_alert_history;
SELECT DISTINCT resolved
FROM fraud_alert_history;
ALTER TABLE fraud_alert_history
ADD CONSTRAINT chk_fraud_resolved
CHECK (resolved IN ('TRUE', 'FALSE'));

describe merchant_info;
SELECT DISTINCT merchant_type
FROM merchant_info;
ALTER TABLE merchant_info
ADD CONSTRAINT chk_merchant_type
CHECK (merchant_type IN (
'grocery', 'online', 'food',
'electronics', 'apparel', 'transport'
));

describe upi_account_details;
SELECT DISTINCT account_type
FROM upi_account_details;
ALTER TABLE upi_account_details
ADD CONSTRAINT chk_account_type
CHECK (account_type IN (
    'credit_card_linked', 'current', 'savings'
));

describe upi_transaction_history;
SELECT DISTINCT status
FROM upi_transaction_history;
ALTER TABLE upi_transaction_history
ADD CONSTRAINT chk_transaction_status
CHECK (status IN ('success', 'failed', 'pending'));

describe upi_transaction_history;
SELECT DISTINCT transaction_type
FROM upi_transaction_history;
ALTER TABLE upi_transaction_history
ADD CONSTRAINT chk_transaction_type
CHECK (transaction_type IN (
    'send',
    'receive',
    'merchant_payment',
    'bill_pay'
));
SELECT DISTINCT channel
FROM upi_transaction_history;
ALTER TABLE upi_transaction_history
ADD CONSTRAINT chk_channel
CHECK (channel IN ('app', 'intent', 'qr_code'));

SELECT DISTINCT fraud_flag
FROM upi_transaction_history;
ALTER TABLE upi_transaction_history
ADD CONSTRAINT chk_fraud_flag
CHECK (fraud_flag IN ('true', 'false'));

SELECT DISTINCT reversal_flag
FROM upi_transaction_history;
ALTER TABLE upi_transaction_history
ADD CONSTRAINT chk_reversal_flag
CHECK (reversal_flag IN ('True', 'False'));

SELECT DISTINCT device_type
FROM upi_transaction_history;
ALTER TABLE upi_transaction_history
ADD CONSTRAINT chk_transaction_device_type
CHECK (device_type IN (
    'feature_phone',
    'ios',
    'android',
    'tablet'
));
SELECT DISTINCT failure_reason
FROM upi_transaction_history;


SELECT DISTINCT failure_reason
FROM upi_transaction_history
WHERE failure_reason IS NOT NULL
  AND failure_reason <> '';
  
  
  SELECT
    CONSTRAINT_NAME,
    CHECK_CLAUSE
FROM information_schema.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'upi_analysis';