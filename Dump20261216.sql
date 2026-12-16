-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: job_tracker
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `application_skills`
--

DROP TABLE IF EXISTS `application_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_skills` (
  `application_id` int NOT NULL,
  `skill_id` int NOT NULL,
  `match_level` enum('Required','Nice-to-have','Bonus') COLLATE utf8mb4_unicode_ci DEFAULT 'Required',
  PRIMARY KEY (`application_id`,`skill_id`),
  KEY `fk_as_skill` (`skill_id`),
  CONSTRAINT `fk_as_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`application_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_as_skill` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_skills`
--

LOCK TABLES `application_skills` WRITE;
/*!40000 ALTER TABLE `application_skills` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `applications` (
  `application_id` int NOT NULL AUTO_INCREMENT,
  `posting_id` int NOT NULL,
  `applied_date` date NOT NULL,
  `status` enum('Bookmarked','Applied','Phone Screen','Technical Round','HR Round','Final Round','Offer Received','Offer Accepted','Offer Declined','Rejected','Withdrawn','No Response') COLLATE utf8mb4_unicode_ci DEFAULT 'Applied',
  `priority` enum('Low','Medium','High','Critical') COLLATE utf8mb4_unicode_ci DEFAULT 'Medium',
  `resume_version` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_letter` tinyint(1) DEFAULT '0',
  `referral_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` enum('Company Website','LinkedIn','Naukri','Indeed','Referral','Recruiter','Campus','Job Fair','Other') COLLATE utf8mb4_unicode_ci DEFAULT 'LinkedIn',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `follow_up_date` date DEFAULT NULL,
  `last_updated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`application_id`),
  KEY `fk_app_posting` (`posting_id`),
  KEY `idx_app_status` (`status`),
  KEY `idx_app_date` (`applied_date`),
  CONSTRAINT `fk_app_posting` FOREIGN KEY (`posting_id`) REFERENCES `job_postings` (`posting_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
INSERT INTO `applications` VALUES (1,1,'2026-01-07','Rejected','Low','v1',0,NULL,'LinkedIn',NULL,'2026-01-21','2026-04-08 08:59:22','2026-04-08 08:59:22'),(2,2,'2026-01-10','No Response','Low','v1',0,NULL,'Naukri',NULL,'2026-01-24','2026-04-08 08:59:22','2026-04-08 08:59:22'),(3,3,'2026-01-12','Phone Screen','Medium','v2',0,NULL,'LinkedIn',NULL,'2026-01-26','2026-04-08 08:59:22','2026-04-08 08:59:22'),(4,4,'2026-01-14','Technical Round','High','v2',1,NULL,'Company Website',NULL,'2026-01-28','2026-04-08 08:59:22','2026-04-08 08:59:22'),(5,5,'2026-01-16','Rejected','Medium','v2',0,NULL,'Indeed',NULL,'2026-01-30','2026-04-08 08:59:22','2026-04-08 08:59:22'),(6,6,'2026-01-20','Offer Accepted','Critical','v3',1,NULL,'Referral',NULL,'2026-02-03','2026-04-08 08:59:22','2026-04-08 08:59:22'),(7,7,'2026-01-22','Final Round','Critical','v3',1,NULL,'Company Website',NULL,'2026-02-05','2026-04-08 08:59:22','2026-04-08 08:59:22'),(8,8,'2026-01-24','HR Round','High','v2',0,NULL,'LinkedIn',NULL,'2026-02-07','2026-04-08 08:59:22','2026-04-08 08:59:22'),(9,9,'2026-01-26','Applied','Medium','v2',0,NULL,'Naukri',NULL,'2026-02-09','2026-04-08 08:59:22','2026-04-08 08:59:22'),(10,10,'2026-01-28','Technical Round','High','v3',1,NULL,'LinkedIn',NULL,'2026-02-11','2026-04-08 08:59:22','2026-04-08 08:59:22'),(11,11,'2026-02-02','Phone Screen','High','v3',0,NULL,'Company Website',NULL,'2026-02-16','2026-04-08 08:59:22','2026-04-08 08:59:22'),(12,12,'2026-02-04','Rejected','Low','v1',0,NULL,'Naukri',NULL,'2026-02-18','2026-04-08 08:59:22','2026-04-08 08:59:22'),(13,13,'2026-02-06','Applied','Medium','v2',0,NULL,'LinkedIn',NULL,'2026-02-20','2026-04-08 08:59:22','2026-04-08 08:59:22'),(14,14,'2026-02-08','Technical Round','High','v3',1,NULL,'Company Website',NULL,'2026-02-22','2026-04-08 08:59:22','2026-04-08 08:59:22'),(15,15,'2026-02-10','HR Round','High','v3',1,NULL,'Referral',NULL,'2026-02-24','2026-04-08 08:59:22','2026-04-08 08:59:22'),(16,16,'2026-02-12','Final Round','Critical','v3',1,NULL,'LinkedIn',NULL,'2026-02-26','2026-04-08 08:59:22','2026-04-08 08:59:22'),(17,17,'2026-02-14','Offer Received','Critical','v3',1,NULL,'Company Website',NULL,'2026-02-28','2026-04-08 08:59:22','2026-04-08 08:59:22'),(18,18,'2026-02-16','Technical Round','Critical','v3',1,NULL,'Company Website',NULL,'2026-03-02','2026-04-08 08:59:22','2026-04-08 08:59:22'),(19,19,'2026-02-18','Phone Screen','Medium','v2',0,NULL,'LinkedIn',NULL,'2026-03-04','2026-04-08 08:59:22','2026-04-08 08:59:22'),(20,20,'2026-02-20','Applied','Low','v1',0,NULL,'Naukri',NULL,'2026-03-06','2026-04-08 08:59:22','2026-04-08 08:59:22'),(21,21,'2026-02-22','Applied','Low','v2',0,NULL,'Indeed',NULL,'2026-03-08','2026-04-08 08:59:22','2026-04-08 08:59:22'),(22,22,'2026-02-24','Technical Round','High','v3',1,NULL,'Company Website',NULL,'2026-03-10','2026-04-08 08:59:22','2026-04-08 08:59:22'),(23,23,'2026-02-26','Phone Screen','High','v3',0,NULL,'LinkedIn',NULL,'2026-03-12','2026-04-08 08:59:22','2026-04-08 08:59:22'),(24,24,'2026-03-01','Applied','Medium','v2',0,NULL,'Naukri',NULL,'2026-03-15','2026-04-08 08:59:22','2026-04-08 08:59:22'),(25,25,'2026-03-03','Withdrawn','Low','v2',0,NULL,'Indeed',NULL,'2026-03-17','2026-04-08 08:59:22','2026-04-08 08:59:22'),(26,26,'2026-03-05','Technical Round','Critical','v3',1,NULL,'Company Website',NULL,'2026-03-19','2026-04-08 08:59:22','2026-04-08 08:59:22'),(27,27,'2026-03-07','Phone Screen','High','v3',0,NULL,'LinkedIn',NULL,'2026-03-21','2026-04-08 08:59:22','2026-04-08 08:59:22'),(28,28,'2026-03-09','Applied','Medium','v2',0,NULL,'Naukri',NULL,'2026-03-23','2026-04-08 08:59:22','2026-04-08 08:59:22'),(29,29,'2026-03-11','Applied','Medium','v2',0,NULL,'LinkedIn',NULL,'2026-03-25','2026-04-08 08:59:22','2026-04-08 08:59:22'),(30,30,'2026-03-13','Bookmarked','Low','v3',0,NULL,'Company Website',NULL,'2026-03-27','2026-04-08 08:59:22','2026-04-08 08:59:22'),(31,31,'2026-03-01','Technical Round','High','v3',0,NULL,'LinkedIn',NULL,'2026-03-15','2026-04-08 08:59:22','2026-04-08 08:59:22'),(32,32,'2026-03-02','HR Round','Critical','v3',1,NULL,'LinkedIn',NULL,'2026-03-16','2026-04-08 08:59:22','2026-04-08 08:59:22'),(33,33,'2026-03-03','Bookmarked','Critical','v3',0,NULL,'Company Website',NULL,'2026-03-17','2026-04-08 08:59:22','2026-04-08 08:59:22'),(34,34,'2026-03-04','Applied','High','v3',1,NULL,'LinkedIn',NULL,'2026-03-18','2026-04-08 08:59:22','2026-04-08 08:59:22'),(35,35,'2026-03-05','Applied','Critical','v3',1,NULL,'Company Website',NULL,'2026-03-19','2026-04-08 08:59:22','2026-04-08 08:59:22'),(36,36,'2026-03-06','Phone Screen','High','v3',0,NULL,'LinkedIn',NULL,'2026-03-20','2026-04-08 08:59:22','2026-04-08 08:59:22'),(37,37,'2026-03-07','Applied','High','v3',0,NULL,'Company Website',NULL,'2026-03-21','2026-04-08 08:59:22','2026-04-08 08:59:22'),(38,38,'2026-03-08','Applied','High','v3',0,NULL,'LinkedIn',NULL,'2026-03-22','2026-04-08 08:59:22','2026-04-08 08:59:22'),(39,39,'2026-03-09','Applied','Medium','v2',0,NULL,'Naukri',NULL,'2026-03-23','2026-04-08 08:59:22','2026-04-08 08:59:22'),(40,40,'2026-03-10','Technical Round','Critical','v3',1,NULL,'Company Website',NULL,'2026-03-24','2026-04-08 08:59:22','2026-04-08 08:59:22'),(41,1,'2026-02-01','No Response','Low','v1',0,NULL,'Indeed',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(42,3,'2026-02-05','Rejected','Low','v2',0,NULL,'Naukri',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(43,6,'2026-02-15','Withdrawn','Medium','v2',0,NULL,'LinkedIn',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(44,7,'2026-02-18','Applied','High','v3',1,NULL,'Company Website',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(45,10,'2026-02-20','Applied','High','v3',0,NULL,'LinkedIn',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(46,11,'2026-02-22','Applied','Medium','v2',0,NULL,'Naukri',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(47,16,'2026-02-25','Phone Screen','High','v3',1,NULL,'LinkedIn',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(48,17,'2026-02-28','Applied','Critical','v3',1,NULL,'Company Website',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(49,22,'2026-03-01','Applied','High','v3',0,NULL,'LinkedIn',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27'),(50,23,'2026-03-02','Applied','High','v3',1,NULL,'Company Website',NULL,NULL,'2026-04-08 08:59:27','2026-04-08 08:59:27');
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `table_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `record_id` int NOT NULL,
  `action` enum('INSERT','UPDATE','DELETE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `changed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `companies` (
  `company_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `industry` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `glassdoor_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hq_city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hq_country` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT 'India',
  `size_range` enum('1-10','11-50','51-200','201-500','501-1000','1000+') COLLATE utf8mb4_unicode_ci DEFAULT '51-200',
  `rating` decimal(3,1) DEFAULT NULL,
  `is_dream_company` tinyint(1) DEFAULT '0',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`company_id`),
  UNIQUE KEY `name` (`name`),
  CONSTRAINT `companies_chk_1` CHECK ((`rating` between 1.0 and 5.0))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `companies`
--

LOCK TABLES `companies` WRITE;
/*!40000 ALTER TABLE `companies` DISABLE KEYS */;
INSERT INTO `companies` VALUES (1,'Infosys','IT Services','https://infosys.com','https://glassdoor.com/infosys','Bengaluru','India','1000+',3.8,0,NULL,'2026-04-08 08:58:57'),(2,'TCS','IT Services','https://tcs.com','https://glassdoor.com/tcs','Mumbai','India','1000+',3.7,0,NULL,'2026-04-08 08:58:57'),(3,'Wipro','IT Services','https://wipro.com','https://glassdoor.com/wipro','Bengaluru','India','1000+',3.6,0,NULL,'2026-04-08 08:58:57'),(4,'HCL Technologies','IT Services','https://hcltech.com','https://glassdoor.com/hcltech','Noida','India','1000+',3.7,0,NULL,'2026-04-08 08:58:57'),(5,'Tech Mahindra','IT Services','https://techmahindra.com','https://glassdoor.com/techmahindra','Pune','India','1000+',3.5,0,NULL,'2026-04-08 08:58:57'),(6,'Flipkart','E-commerce','https://flipkart.com','https://glassdoor.com/flipkart','Bengaluru','India','1000+',4.1,1,NULL,'2026-04-08 08:58:57'),(7,'Swiggy','Food Tech','https://swiggy.com','https://glassdoor.com/swiggy','Bengaluru','India','1000+',4.0,1,NULL,'2026-04-08 08:58:57'),(8,'Zomato','Food Tech','https://zomato.com','https://glassdoor.com/zomato','Gurugram','India','1000+',3.9,0,NULL,'2026-04-08 08:58:57'),(9,'Paytm','FinTech','https://paytm.com','https://glassdoor.com/paytm','Noida','India','1000+',3.6,0,NULL,'2026-04-08 08:58:57'),(10,'PhonePe','FinTech','https://phonepe.com','https://glassdoor.com/phonepe','Bengaluru','India','501-1000',4.2,1,NULL,'2026-04-08 08:58:57'),(11,'Razorpay','FinTech','https://razorpay.com','https://glassdoor.com/razorpay','Bengaluru','India','501-1000',4.3,1,NULL,'2026-04-08 08:58:57'),(12,'BYJU\'S','EdTech','https://byjus.com','https://glassdoor.com/byjus','Bengaluru','India','1000+',3.2,0,NULL,'2026-04-08 08:58:57'),(13,'Unacademy','EdTech','https://unacademy.com','https://glassdoor.com/unacademy','Bengaluru','India','501-1000',3.5,0,NULL,'2026-04-08 08:58:57'),(14,'Ola','Mobility','https://olacabs.com','https://glassdoor.com/ola','Bengaluru','India','1000+',3.4,0,NULL,'2026-04-08 08:58:57'),(15,'Uber India','Mobility','https://uber.com','https://glassdoor.com/uber','Bengaluru','India','1000+',4.0,0,NULL,'2026-04-08 08:58:57'),(16,'Amazon India','E-commerce/Cloud','https://amazon.in','https://glassdoor.com/amazon','Bengaluru','India','1000+',4.1,1,NULL,'2026-04-08 08:58:57'),(17,'Microsoft India','Technology','https://microsoft.com','https://glassdoor.com/microsoft','Hyderabad','India','1000+',4.4,1,NULL,'2026-04-08 08:58:57'),(18,'Google India','Technology','https://google.com','https://glassdoor.com/google','Bengaluru','India','1000+',4.5,1,NULL,'2026-04-08 08:58:57'),(19,'IBM India','Technology','https://ibm.com','https://glassdoor.com/ibm','Bengaluru','India','1000+',3.9,0,NULL,'2026-04-08 08:58:57'),(20,'Accenture India','Consulting','https://accenture.com','https://glassdoor.com/accenture','Mumbai','India','1000+',3.8,0,NULL,'2026-04-08 08:58:57'),(21,'Deloitte India','Consulting','https://deloitte.com','https://glassdoor.com/deloitte','Mumbai','India','1000+',4.0,0,NULL,'2026-04-08 08:58:57'),(22,'Freshworks','SaaS','https://freshworks.com','https://glassdoor.com/freshworks','Chennai','India','1000+',4.2,1,NULL,'2026-04-08 08:58:57'),(23,'Zoho','SaaS','https://zoho.com','https://glassdoor.com/zoho','Chennai','India','1000+',4.1,1,NULL,'2026-04-08 08:58:57'),(24,'Myntra','Fashion Tech','https://myntra.com','https://glassdoor.com/myntra','Bengaluru','India','1000+',3.9,0,NULL,'2026-04-08 08:58:57'),(25,'Nykaa','Beauty Tech','https://nykaa.com','https://glassdoor.com/nykaa','Mumbai','India','501-1000',3.8,0,NULL,'2026-04-08 08:58:57'),(26,'CRED','FinTech','https://cred.club','https://glassdoor.com/cred','Bengaluru','India','201-500',4.3,1,NULL,'2026-04-08 08:58:57'),(27,'Dream11','Fantasy Sports','https://dream11.com','https://glassdoor.com/dream11','Mumbai','India','501-1000',4.0,0,NULL,'2026-04-08 08:58:57'),(28,'MakeMyTrip','Travel Tech','https://makemytrip.com','https://glassdoor.com/makemytrip','Gurugram','India','1000+',3.7,0,NULL,'2026-04-08 08:58:57'),(29,'ShareChat','Social Media','https://sharechat.com','https://glassdoor.com/sharechat','Bengaluru','India','201-500',3.9,0,NULL,'2026-04-08 08:58:57'),(30,'Meesho','Social Commerce','https://meesho.com','https://glassdoor.com/meesho','Bengaluru','India','201-500',4.1,1,NULL,'2026-04-08 08:58:57');
/*!40000 ALTER TABLE `companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `contact_id` int NOT NULL AUTO_INCREMENT,
  `company_id` int NOT NULL,
  `full_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(25) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `relationship` enum('Recruiter','Hiring Manager','Referral','Employee','Alumni','Other') COLLATE utf8mb4_unicode_ci DEFAULT 'Other',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`contact_id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_contact_company` (`company_id`),
  CONSTRAINT `fk_contact_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,1,'Ananya Krishnan','Senior Recruiter','ananya.k@infosys.com','9876501001',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(2,2,'Rajesh Mehta','HR Manager','rajesh.m@tcs.com','9876502002',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(3,3,'Priya Sundaram','Talent Acquisition','priya.s@wipro.com','9876503003',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(4,4,'Vikram Nair','Engineering Manager','vikram.n@hcltech.com','9876504004',NULL,'Hiring Manager',NULL,'2026-04-08 08:59:03'),(5,5,'Deepa Iyer','HR Specialist','deepa.i@techmahindra.com','9876505005',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(6,6,'Arjun Sharma','Engineering Lead','arjun.s@flipkart.com','9876506006',NULL,'Hiring Manager',NULL,'2026-04-08 08:59:03'),(7,7,'Neha Gupta','Recruiter','neha.g@swiggy.com','9876507007',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(8,8,'Saurabh Joshi','Product Manager','saurabh.j@zomato.com','9876508008',NULL,'Hiring Manager',NULL,'2026-04-08 08:59:03'),(9,9,'Kavitha Rao','HR Business Partner','kavitha.r@paytm.com','9876509009',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(10,10,'Manish Kumar','Senior Engineer','manish.k@phonepe.com','9876510010',NULL,'Employee',NULL,'2026-04-08 08:59:03'),(11,11,'Ritika Desai','Technical Recruiter','ritika.d@razorpay.com','9876511011',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(12,12,'Amol Patil','HR Manager','amol.p@byjus.com','9876512012',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(13,13,'Sneha Verma','Talent Partner','sneha.v@unacademy.com','9876513013',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(14,14,'Ravi Teja','Engineering Manager','ravi.t@olacabs.com','9876514014',NULL,'Hiring Manager',NULL,'2026-04-08 08:59:03'),(15,15,'Pooja Menon','Recruiter','pooja.m@uber.com','9876515015',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(16,16,'Suresh Pillai','Senior SDE','suresh.p@amazon.in','9876516016',NULL,'Referral',NULL,'2026-04-08 08:59:03'),(17,17,'Lakshmi Prasad','HR Lead','lakshmi.p@microsoft.com','9876517017',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(18,18,'Aditya Banerjee','Tech Lead','aditya.b@google.com','9876518018',NULL,'Hiring Manager',NULL,'2026-04-08 08:59:03'),(19,19,'Meera Singh','Recruiter','meera.s@ibm.com','9876519019',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(20,20,'Karthik Subramanian','Senior Consultant','karthik.s@accenture.com','9876520020',NULL,'Employee',NULL,'2026-04-08 08:59:03'),(21,21,'Divya Ramesh','Analyst','divya.r@deloitte.com','9876521021',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(22,22,'Ganesh Babu','Engineering Manager','ganesh.b@freshworks.com','9876522022',NULL,'Hiring Manager',NULL,'2026-04-08 08:59:03'),(23,23,'Lavanya Suresh','HR Partner','lavanya.s@zoho.com','9876523023',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(24,24,'Chandra Sekhar','Tech Recruiter','chandra.s@myntra.com','9876524024',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(25,25,'Bhavana Reddy','HR Executive','bhavana.r@nykaa.com','9876525025',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(26,26,'Nitesh Agarwal','Engineering Lead','nitesh.a@cred.club','9876526026',NULL,'Hiring Manager',NULL,'2026-04-08 08:59:03'),(27,27,'Pallavi Jain','Talent Acquisition','pallavi.j@dream11.com','9876527027',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(28,28,'Sandeep Tripathi','HR Manager','sandeep.t@makemytrip.com','9876528028',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(29,29,'Harini Gopal','Recruiter','harini.g@sharechat.com','9876529029',NULL,'Recruiter',NULL,'2026-04-08 08:59:03'),(30,30,'Rohit Yadav','Senior Recruiter','rohit.y@meesho.com','9876530030',NULL,'Recruiter',NULL,'2026-04-08 08:59:03');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents` (
  `document_id` int NOT NULL AUTO_INCREMENT,
  `application_id` int DEFAULT NULL,
  `doc_type` enum('Resume','Cover Letter','Portfolio','Certificate','Reference Letter','Assessment','Other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `version_label` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_path` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`document_id`),
  KEY `fk_doc_app` (`application_id`),
  CONSTRAINT `fk_doc_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`application_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documents`
--

LOCK TABLES `documents` WRITE;
/*!40000 ALTER TABLE `documents` DISABLE KEYS */;
/*!40000 ALTER TABLE `documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `interviews`
--

DROP TABLE IF EXISTS `interviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interviews` (
  `interview_id` int NOT NULL AUTO_INCREMENT,
  `application_id` int NOT NULL,
  `contact_id` int DEFAULT NULL,
  `round_number` tinyint NOT NULL DEFAULT '1',
  `interview_type` enum('Phone','Video','On-site','Technical','Behavioral','Case Study','Panel','HR','Assessment','Other') COLLATE utf8mb4_unicode_ci DEFAULT 'Phone',
  `scheduled_at` datetime DEFAULT NULL,
  `duration_mins` smallint DEFAULT NULL,
  `platform` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Scheduled','Completed','Cancelled','Rescheduled','No-show') COLLATE utf8mb4_unicode_ci DEFAULT 'Scheduled',
  `feedback` text COLLATE utf8mb4_unicode_ci,
  `self_rating` tinyint DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`interview_id`),
  KEY `fk_int_app` (`application_id`),
  KEY `fk_int_contact` (`contact_id`),
  CONSTRAINT `fk_int_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`application_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_int_contact` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`contact_id`) ON DELETE SET NULL,
  CONSTRAINT `interviews_chk_1` CHECK ((`duration_mins` > 0)),
  CONSTRAINT `interviews_chk_2` CHECK ((`self_rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interviews`
--

LOCK TABLES `interviews` WRITE;
/*!40000 ALTER TABLE `interviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `interviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_postings`
--

DROP TABLE IF EXISTS `job_postings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_postings` (
  `posting_id` int NOT NULL AUTO_INCREMENT,
  `company_id` int NOT NULL,
  `job_title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `work_type` enum('On-site','Remote','Hybrid') COLLATE utf8mb4_unicode_ci DEFAULT 'Hybrid',
  `job_type` enum('Full-time','Part-time','Contract','Internship','Freelance') COLLATE utf8mb4_unicode_ci DEFAULT 'Full-time',
  `min_exp` tinyint unsigned DEFAULT '0',
  `max_exp` tinyint unsigned DEFAULT NULL,
  `salary_min` decimal(12,2) DEFAULT NULL,
  `salary_max` decimal(12,2) DEFAULT NULL,
  `currency` char(3) COLLATE utf8mb4_unicode_ci DEFAULT 'INR',
  `posting_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `posted_date` date DEFAULT NULL,
  `deadline` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`posting_id`),
  KEY `fk_posting_company` (`company_id`),
  CONSTRAINT `fk_posting_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`company_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_salary` CHECK (((`salary_max` is null) or (`salary_max` >= `salary_min`)))
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_postings`
--

LOCK TABLES `job_postings` WRITE;
/*!40000 ALTER TABLE `job_postings` DISABLE KEYS */;
INSERT INTO `job_postings` VALUES (1,1,'Java Backend Developer','Engineering','Bengaluru','Hybrid','Full-time',2,5,600000.00,1000000.00,'INR','https://infosys.com/j1',NULL,'2026-01-05','2026-02-05',1,'2026-04-08 08:59:17'),(2,2,'Full Stack Developer','Engineering','Mumbai','On-site','Full-time',3,6,700000.00,1200000.00,'INR','https://tcs.com/j1',NULL,'2026-01-08','2026-02-08',1,'2026-04-08 08:59:17'),(3,3,'Python Developer','Analytics','Hyderabad','Remote','Full-time',1,4,550000.00,900000.00,'INR','https://wipro.com/j1',NULL,'2026-01-10','2026-02-10',1,'2026-04-08 08:59:17'),(4,4,'React Developer','Frontend','Noida','Hybrid','Full-time',2,5,600000.00,1100000.00,'INR','https://hcltech.com/j1',NULL,'2026-01-12','2026-02-12',1,'2026-04-08 08:59:17'),(5,5,'Node.js Developer','Backend','Pune','On-site','Full-time',2,4,580000.00,950000.00,'INR','https://techmahindra.com/j1',NULL,'2026-01-15','2026-02-15',1,'2026-04-08 08:59:17'),(6,6,'Senior Software Engineer','Platform','Bengaluru','Hybrid','Full-time',4,8,1500000.00,2500000.00,'INR','https://flipkart.com/j1',NULL,'2026-01-18','2026-03-18',1,'2026-04-08 08:59:17'),(7,7,'Backend Engineer – Logistics','Engineering','Bengaluru','Hybrid','Full-time',3,7,1400000.00,2200000.00,'INR','https://swiggy.com/j1',NULL,'2026-01-20','2026-03-20',1,'2026-04-08 08:59:17'),(8,8,'Data Engineer','Data','Gurugram','Remote','Full-time',2,5,900000.00,1600000.00,'INR','https://zomato.com/j1',NULL,'2026-01-22','2026-03-01',1,'2026-04-08 08:59:17'),(9,9,'Android Developer','Mobile','Noida','On-site','Full-time',2,5,800000.00,1400000.00,'INR','https://paytm.com/j1',NULL,'2026-01-25','2026-03-01',1,'2026-04-08 08:59:17'),(10,10,'DevOps Engineer','Infrastructure','Bengaluru','Remote','Full-time',3,6,1200000.00,2000000.00,'INR','https://phonepe.com/j1',NULL,'2026-01-28','2026-03-10',1,'2026-04-08 08:59:17'),(11,11,'API Developer – Payments','Platform','Bengaluru','Hybrid','Full-time',2,5,1000000.00,1800000.00,'INR','https://razorpay.com/j1',NULL,'2026-02-01','2026-03-15',1,'2026-04-08 08:59:17'),(12,12,'Software Engineer','Product','Bengaluru','On-site','Full-time',1,3,600000.00,900000.00,'INR','https://byjus.com/j1',NULL,'2026-02-03','2026-03-03',1,'2026-04-08 08:59:17'),(13,13,'Frontend Developer','Engineering','Bengaluru','Remote','Full-time',1,3,550000.00,900000.00,'INR','https://unacademy.com/j1',NULL,'2026-02-05','2026-03-05',1,'2026-04-08 08:59:17'),(14,14,'Platform Engineer','Mobility','Bengaluru','Hybrid','Full-time',3,6,1100000.00,1900000.00,'INR','https://olacabs.com/j1',NULL,'2026-02-08','2026-03-08',1,'2026-04-08 08:59:17'),(15,15,'SDE-2','Maps','Bengaluru','Hybrid','Full-time',3,6,1300000.00,2100000.00,'INR','https://uber.com/j1',NULL,'2026-02-10','2026-03-20',1,'2026-04-08 08:59:17'),(16,16,'SDE-2 – AWS','Cloud','Hyderabad','Hybrid','Full-time',3,6,1600000.00,2600000.00,'INR','https://amazon.in/j1',NULL,'2026-02-12','2026-03-25',1,'2026-04-08 08:59:17'),(17,17,'Software Engineer II','Azure','Hyderabad','Hybrid','Full-time',3,6,2000000.00,3200000.00,'INR','https://microsoft.com/j1',NULL,'2026-02-14','2026-04-01',1,'2026-04-08 08:59:17'),(18,18,'L4 Software Engineer','Search','Bengaluru','On-site','Full-time',4,8,2500000.00,4000000.00,'INR','https://google.com/j1',NULL,'2026-02-16','2026-04-15',1,'2026-04-08 08:59:17'),(19,19,'Application Developer','Digital','Bengaluru','On-site','Full-time',2,5,800000.00,1300000.00,'INR','https://ibm.com/j1',NULL,'2026-02-18','2026-03-18',1,'2026-04-08 08:59:17'),(20,20,'Technology Analyst','Consulting','Mumbai','On-site','Full-time',1,3,700000.00,1100000.00,'INR','https://accenture.com/j1',NULL,'2026-02-20','2026-03-20',1,'2026-04-08 08:59:17'),(21,21,'Consultant – Technology','Advisory','Bengaluru','Hybrid','Full-time',2,4,900000.00,1400000.00,'INR','https://deloitte.com/j1',NULL,'2026-02-22','2026-03-22',1,'2026-04-08 08:59:17'),(22,22,'Software Engineer – Backend','Engineering','Chennai','Remote','Full-time',2,5,1000000.00,1700000.00,'INR','https://freshworks.com/j1',NULL,'2026-02-24','2026-03-31',1,'2026-04-08 08:59:17'),(23,23,'Product Engineer','Core Platform','Chennai','On-site','Full-time',3,6,1100000.00,1900000.00,'INR','https://zoho.com/j1',NULL,'2026-02-26','2026-03-31',1,'2026-04-08 08:59:17'),(24,24,'SDE – Catalog','Engineering','Bengaluru','Hybrid','Full-time',2,5,900000.00,1500000.00,'INR','https://myntra.com/j1',NULL,'2026-03-01','2026-04-01',1,'2026-04-08 08:59:17'),(25,25,'Full Stack Developer','Tech','Mumbai','Hybrid','Full-time',2,5,850000.00,1400000.00,'INR','https://nykaa.com/j1',NULL,'2026-03-03','2026-04-03',1,'2026-04-08 08:59:17'),(26,26,'Senior Backend Engineer','Core','Bengaluru','Remote','Full-time',3,7,1500000.00,2500000.00,'INR','https://cred.club/j1',NULL,'2026-03-05','2026-04-15',1,'2026-04-08 08:59:17'),(27,27,'Senior Software Engineer','Platform','Mumbai','Hybrid','Full-time',3,6,1200000.00,2000000.00,'INR','https://dream11.com/j1',NULL,'2026-03-07','2026-04-10',1,'2026-04-08 08:59:17'),(28,28,'Backend Developer','Booking','Gurugram','Hybrid','Full-time',2,5,900000.00,1500000.00,'INR','https://makemytrip.com/j1',NULL,'2026-03-10','2026-04-10',1,'2026-04-08 08:59:17'),(29,29,'Android Engineer','Mobile','Bengaluru','On-site','Full-time',2,5,1000000.00,1800000.00,'INR','https://sharechat.com/j1',NULL,'2026-03-12','2026-04-12',1,'2026-04-08 08:59:17'),(30,30,'SDE-2','Seller Platform','Bengaluru','Remote','Full-time',2,5,1000000.00,1800000.00,'INR','https://meesho.com/j1',NULL,'2026-03-14','2026-04-14',1,'2026-04-08 08:59:17'),(31,1,'DevOps Engineer','DevOps','Pune','Remote','Full-time',3,6,900000.00,1500000.00,'INR','https://infosys.com/j2',NULL,'2026-03-01','2026-04-01',1,'2026-04-08 08:59:17'),(32,6,'Data Scientist','Analytics','Bengaluru','Hybrid','Full-time',3,7,1600000.00,2800000.00,'INR','https://flipkart.com/j2',NULL,'2026-03-02','2026-04-15',1,'2026-04-08 08:59:17'),(33,17,'Cloud Architect','Azure','Hyderabad','Remote','Full-time',6,10,3000000.00,5000000.00,'INR','https://microsoft.com/j2',NULL,'2026-03-03','2026-05-01',1,'2026-04-08 08:59:17'),(34,22,'ML Engineer','AI','Chennai','Remote','Full-time',3,7,1400000.00,2400000.00,'INR','https://freshworks.com/j2',NULL,'2026-03-04','2026-04-20',1,'2026-04-08 08:59:17'),(35,18,'Staff SWE','Ads','Bengaluru','On-site','Full-time',6,10,4000000.00,7000000.00,'INR','https://google.com/j2',NULL,'2026-03-05','2026-05-01',1,'2026-04-08 08:59:17'),(36,10,'Security Engineer','Security','Bengaluru','Hybrid','Full-time',3,6,1300000.00,2200000.00,'INR','https://phonepe.com/j2',NULL,'2026-03-06','2026-04-20',1,'2026-04-08 08:59:17'),(37,11,'Frontend Engineer','Dashboard','Bengaluru','Remote','Full-time',2,5,1000000.00,1700000.00,'INR','https://razorpay.com/j2',NULL,'2026-03-07','2026-04-20',1,'2026-04-08 08:59:17'),(38,26,'iOS Engineer','Mobile','Bengaluru','Hybrid','Full-time',2,5,1400000.00,2200000.00,'INR','https://cred.club/j2',NULL,'2026-03-08','2026-04-25',1,'2026-04-08 08:59:17'),(39,30,'Data Analyst','Insights','Bengaluru','Remote','Full-time',1,4,700000.00,1200000.00,'INR','https://meesho.com/j2',NULL,'2026-03-09','2026-04-15',1,'2026-04-08 08:59:17'),(40,16,'SDE-3','Prime Video','Hyderabad','Hybrid','Full-time',5,9,2800000.00,4500000.00,'INR','https://amazon.in/j2',NULL,'2026-03-10','2026-05-01',1,'2026-04-08 08:59:17');
/*!40000 ALTER TABLE `job_postings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `offers`
--

DROP TABLE IF EXISTS `offers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `offers` (
  `offer_id` int NOT NULL AUTO_INCREMENT,
  `application_id` int NOT NULL,
  `offered_date` date NOT NULL,
  `deadline` date DEFAULT NULL,
  `base_salary` decimal(12,2) DEFAULT NULL,
  `bonus` decimal(12,2) DEFAULT '0.00',
  `equity` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notice_period` tinyint DEFAULT '30' COMMENT 'days',
  `start_date` date DEFAULT NULL,
  `status` enum('Pending','Accepted','Declined','Negotiating','Expired') COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `negotiation_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`offer_id`),
  UNIQUE KEY `application_id` (`application_id`),
  CONSTRAINT `fk_offer_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`application_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offers`
--

LOCK TABLES `offers` WRITE;
/*!40000 ALTER TABLE `offers` DISABLE KEYS */;
/*!40000 ALTER TABLE `offers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skills` (
  `skill_id` int NOT NULL AUTO_INCREMENT,
  `skill_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'General',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`skill_id`),
  UNIQUE KEY `skill_name` (`skill_name`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skills`
--

LOCK TABLES `skills` WRITE;
/*!40000 ALTER TABLE `skills` DISABLE KEYS */;
INSERT INTO `skills` VALUES (1,'Java','Backend','2026-04-08 08:58:47'),(2,'Python','Backend','2026-04-08 08:58:47'),(3,'JavaScript','Frontend','2026-04-08 08:58:47'),(4,'React.js','Frontend','2026-04-08 08:58:47'),(5,'Node.js','Backend','2026-04-08 08:58:47'),(6,'Spring Boot','Backend','2026-04-08 08:58:47'),(7,'MySQL','Database','2026-04-08 08:58:47'),(8,'PostgreSQL','Database','2026-04-08 08:58:47'),(9,'MongoDB','Database','2026-04-08 08:58:47'),(10,'Redis','Database','2026-04-08 08:58:47'),(11,'HTML5','Frontend','2026-04-08 08:58:47'),(12,'CSS3','Frontend','2026-04-08 08:58:47'),(13,'TypeScript','Frontend','2026-04-08 08:58:47'),(14,'Angular','Frontend','2026-04-08 08:58:47'),(15,'Vue.js','Frontend','2026-04-08 08:58:47'),(16,'Docker','DevOps','2026-04-08 08:58:47'),(17,'Kubernetes','DevOps','2026-04-08 08:58:47'),(18,'Git','Tools','2026-04-08 08:58:47'),(19,'AWS','Cloud','2026-04-08 08:58:47'),(20,'Azure','Cloud','2026-04-08 08:58:47'),(21,'GCP','Cloud','2026-04-08 08:58:47'),(22,'REST API','Backend','2026-04-08 08:58:47'),(23,'GraphQL','Backend','2026-04-08 08:58:47'),(24,'Microservices','Architecture','2026-04-08 08:58:47'),(25,'Machine Learning','AI/ML','2026-04-08 08:58:47'),(26,'Deep Learning','AI/ML','2026-04-08 08:58:47'),(27,'TensorFlow','AI/ML','2026-04-08 08:58:47'),(28,'Data Analysis','Analytics','2026-04-08 08:58:47'),(29,'Tableau','Analytics','2026-04-08 08:58:47'),(30,'Power BI','Analytics','2026-04-08 08:58:47'),(31,'Linux','System','2026-04-08 08:58:47'),(32,'Shell Scripting','System','2026-04-08 08:58:47'),(33,'CI/CD','DevOps','2026-04-08 08:58:47'),(34,'Agile','Methodology','2026-04-08 08:58:47'),(35,'Scrum','Methodology','2026-04-08 08:58:47'),(36,'Jira','Tools','2026-04-08 08:58:47'),(37,'Selenium','Testing','2026-04-08 08:58:47'),(38,'JUnit','Testing','2026-04-08 08:58:47'),(39,'C++','Backend','2026-04-08 08:58:47'),(40,'Oracle','Database','2026-04-08 08:58:47');
/*!40000 ALTER TABLE `skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks` (
  `task_id` int NOT NULL AUTO_INCREMENT,
  `application_id` int DEFAULT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `due_date` date DEFAULT NULL,
  `is_completed` tinyint(1) DEFAULT '0',
  `completed_at` datetime DEFAULT NULL,
  `priority` enum('Low','Medium','High') COLLATE utf8mb4_unicode_ci DEFAULT 'Medium',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`task_id`),
  KEY `fk_task_app` (`application_id`),
  CONSTRAINT `fk_task_app` FOREIGN KEY (`application_id`) REFERENCES `applications` (`application_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'job_tracker'
--

--
-- Dumping routines for database 'job_tracker'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16 12:56:35
