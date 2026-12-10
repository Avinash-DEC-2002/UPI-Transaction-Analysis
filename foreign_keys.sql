-- Define FK---


show tables;
describe customer_master;
describe device_info;

ALTER TABLE device_info
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customer_master (customer_id);
SHOW CREATE TABLE device_info;

ALTER TABLE upi_account_details
ADD CONSTRAINT upi_account_details_customer_id
FOREIGN KEY (customer_id)
REFERENCES customer_master (customer_id);
SHOW CREATE TABLE upi_account_details;
describe upi_account_details;

ALTER TABLE fraud_alert_history
ADD CONSTRAINT fraud_alert_history_transaction_id
FOREIGN KEY (transaction_id)
REFERENCES upi_transaction_history (transaction_id);
SHOW CREATE TABLE fraud_alert_history;
describe fraud_alert_history;

UPDATE upi_transaction_history
SET merchant_id = NULL
WHERE merchant_id = '';

ALTER TABLE upi_transaction_history
ADD CONSTRAINT merchant_info_merchant_id
FOREIGN KEY (merchant_id)
REFERENCES merchant_info (merchant_id);
SHOW CREATE TABLE merchant_info;
describe upi_transaction_history;

ALTER TABLE upi_transaction_history
ADD CONSTRAINT fk_transaction_customer
FOREIGN KEY (customer_id)
REFERENCES customer_master(customer_id);

ALTER TABLE upi_transaction_history
ADD CONSTRAINT fk_transaction_upi
FOREIGN KEY (upi_id)
REFERENCES upi_account_details(upi_id);

SELECT COUNT(*)
FROM upi_transaction_history
WHERE merchant_id = '';

ALTER TABLE customer_feedback_surveys
ADD CONSTRAINT customer_feedback_surveys_customer_id
FOREIGN KEY (customer_id)
REFERENCES customer_master (customer_id);
SHOW CREATE TABLE merchant_info;
describe upi_transaction_history;

ALTER TABLE upi_transaction_history
ADD CONSTRAINT fk_transaction_device
FOREIGN KEY (device_id)
REFERENCES device_info(device_id);


SELECT COUNT(*) AS unmatched_devices
FROM upi_transaction_history t
LEFT JOIN device_info d
    ON t.device_id = d.device_id
WHERE t.device_id IS NOT NULL
  AND d.device_id IS NULL;


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE CONSTRAINT_SCHEMA = 'upi_analysis'
AND REFERENCED_TABLE_NAME IS NOT NULL;
