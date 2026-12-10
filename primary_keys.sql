-- define PK--

show tables;

DESCRIBE customer_master;
ALTER TABLE customer_master
modify customer_id varchar(20)
primary key;
ALTER TABLE customer_master
 modify mobile_number varchar(10);
SHOW INDEX FROM customer_master;

DESCRIBE device_info;
ALTER TABLE device_info
modify device_id varchar(20)
primary key;
ALTER TABLE device_info
modify customer_id varchar(20); 

DESCRIBE fraud_alert_history;
ALTER TABLE fraud_alert_history
modify alert_id varchar(20)
primary key;
ALTER TABLE fraud_alert_history
modify transaction_id varchar(20);

DESCRIBE merchant_info;
ALTER TABLE merchant_info
modify merchant_id varchar(20)
primary key;

DESCRIBE upi_account_details;
ALTER TABLE upi_account_details
modify upi_id varchar(20)
primary key;
ALTER TABLE upi_account_details
modify customer_id varchar(20);

DESCRIBE upi_transaction_history;
ALTER TABLE upi_transaction_history
modify transaction_id varchar(20)
primary key;
ALTER TABLE upi_transaction_history
modify merchant_id varchar(20);
ALTER TABLE upi_transaction_history
MODIFY customer_id VARCHAR(20);
ALTER TABLE upi_transaction_history
MODIFY upi_id VARCHAR(20);
ALTER TABLE upi_transaction_history
MODIFY device_id VARCHAR(20);

DESCRIBE customer_feedback_surveys;
ALTER TABLE customer_feedback_surveys
modify feedback_id varchar(20)
primary key;
ALTER TABLE customer_feedback_surveys
modify customer_id varchar(20);
