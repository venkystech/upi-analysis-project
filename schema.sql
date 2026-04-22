
create database upi_analysis ;
use upi_analysis;


CREATE TABLE `users` (
   `user_id` int NOT NULL,
   `age_group` varchar(10) DEFAULT NULL,
   `gender` varchar(10) DEFAULT NULL,
   `state` varchar(50) DEFAULT NULL,
   `primary_bank` varchar(50) DEFAULT NULL,
   `preferred_app` varchar(20) DEFAULT NULL,
   `kyc_verified` varchar(5) DEFAULT NULL,
   `account_type` varchar(10) DEFAULT NULL,
   `registration_year` int DEFAULT NULL,
   PRIMARY KEY (`user_id`)
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
 
CREATE TABLE `state_adoption` (
   `stat_id` int NOT NULL,
   `year` int DEFAULT NULL,
   `state` varchar(50) DEFAULT NULL,
   `population_lakhs` int DEFAULT NULL,
   `upi_adoption_pct` decimal(5,2) DEFAULT NULL,
   `total_transactions_lakhs` decimal(10,2) DEFAULT NULL,
   `total_value_cr` decimal(10,2) DEFAULT NULL,
   `avg_monthly_txn_per_user` decimal(5,2) DEFAULT NULL,
   `internet_penetration_pct` decimal(5,2) DEFAULT NULL,
   PRIMARY KEY (`stat_id`)
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci

CREATE TABLE `platform_stats` (
   `stat_id` int NOT NULL,
   `year` int DEFAULT NULL,
   `month` int DEFAULT NULL,
   `month_name` varchar(15) DEFAULT NULL,
   `upi_app` varchar(20) DEFAULT NULL,
   `active_users_lakhs` int DEFAULT NULL,
   `transaction_volume_cr` decimal(10,2) DEFAULT NULL,
   `avg_transaction_value` decimal(10,2) DEFAULT NULL,
   `success_rate_pct` decimal(5,2) DEFAULT NULL,
   `new_users_lakhs` int DEFAULT NULL,
   PRIMARY KEY (`stat_id`)
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci


CREATE TABLE `transactions` (
   `transaction_id` varchar(10) NOT NULL,
   `user_id` int DEFAULT NULL,
   `transaction_date` date DEFAULT NULL,
   `month` varchar(15) DEFAULT NULL,
   `year` int DEFAULT NULL,
   `quarter` varchar(5) DEFAULT NULL,
   `amount` decimal(10,2) DEFAULT NULL,
   `category` varchar(30) DEFAULT NULL,
   `merchant_type` varchar(20) DEFAULT NULL,
   `upi_app` varchar(20) DEFAULT NULL,
   `sender_bank` varchar(50) DEFAULT NULL,
   `receiver_bank` varchar(50) DEFAULT NULL,
   `status` varchar(10) DEFAULT NULL,
   `state` varchar(50) DEFAULT NULL,
   `device_type` varchar(15) DEFAULT NULL,
   PRIMARY KEY (`transaction_id`),
   KEY `user_id` (`user_id`),
   CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci