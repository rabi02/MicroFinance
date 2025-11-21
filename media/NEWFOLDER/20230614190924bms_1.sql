-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 14, 2023 at 01:24 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bms`
--

-- --------------------------------------------------------

--
-- Table structure for table `applicant_details_bankdetail`
--

CREATE TABLE `applicant_details_bankdetail` (
  `id` bigint(20) NOT NULL,
  `loan_type` varchar(200) DEFAULT NULL,
  `loan_amt` int(11) DEFAULT NULL,
  `loan_tenure` int(11) DEFAULT NULL,
  `bank_name` varchar(200) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `applicant_details_bankdetail`
--

INSERT INTO `applicant_details_bankdetail` (`id`, `loan_type`, `loan_amt`, `loan_tenure`, `bank_name`, `customer_id`) VALUES
(2, 'Personal', 10000, 8, 'XYZ', 2);

-- --------------------------------------------------------

--
-- Table structure for table `applicant_details_employmentdetail`
--

CREATE TABLE `applicant_details_employmentdetail` (
  `id` bigint(20) NOT NULL,
  `employment_type` varchar(200) DEFAULT NULL,
  `monthly_salary` int(11) DEFAULT NULL,
  `company_type` varchar(200) DEFAULT NULL,
  `industry` varchar(200) DEFAULT NULL,
  `desigination` varchar(200) DEFAULT NULL,
  `company_name` varchar(200) DEFAULT NULL,
  `company_address` varchar(200) DEFAULT NULL,
  `company_landmark` varchar(200) DEFAULT NULL,
  `company_city` varchar(200) DEFAULT NULL,
  `company_state` varchar(200) DEFAULT NULL,
  `company_pincode` int(11) DEFAULT NULL,
  `company_country` varchar(200) DEFAULT NULL,
  `company_tel` varchar(200) DEFAULT NULL,
  `company_email` varchar(200) DEFAULT NULL,
  `coapplicant_income` int(11) DEFAULT NULL,
  `cibil_score` int(11) DEFAULT NULL,
  `preferred_email` varchar(200) DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT NULL,
  `isdelete` tinyint(1) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `applicant_details_employmentdetail`
--

INSERT INTO `applicant_details_employmentdetail` (`id`, `employment_type`, `monthly_salary`, `company_type`, `industry`, `desigination`, `company_name`, `company_address`, `company_landmark`, `company_city`, `company_state`, `company_pincode`, `company_country`, `company_tel`, `company_email`, `coapplicant_income`, `cibil_score`, `preferred_email`, `isactive`, `isdelete`, `customer_id`) VALUES
(2, 'salaried', 50000, 'Private', 'IT', 'Analyst', 'ABC pvt ltd', 'Bengaluru', 'HSR ', 'Bengaluru', 'Karnataka', 562365, 'India', '08022558969', 'abc@gmail.com', 0, 800, 'residence', NULL, NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `applicant_details_existingloandetails`
--

CREATE TABLE `applicant_details_existingloandetails` (
  `id` bigint(20) NOT NULL,
  `existingloan_bankname` varchar(200) DEFAULT NULL,
  `existingloan_type` varchar(200) DEFAULT NULL,
  `existingloan_amount` int(11) DEFAULT NULL,
  `existingloan_emi` int(11) DEFAULT NULL,
  `existingloan_startdate` varchar(200) DEFAULT NULL,
  `existingloan_accountnumber` int(11) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `applicant_details_existingloandetails`
--

INSERT INTO `applicant_details_existingloandetails` (`id`, `existingloan_bankname`, `existingloan_type`, `existingloan_amount`, `existingloan_emi`, `existingloan_startdate`, `existingloan_accountnumber`, `customer_id`) VALUES
(2, 'XYZ', 'Personal', 5000, 5000, '2022-12-05', 1234456789, 2);

-- --------------------------------------------------------

--
-- Table structure for table `applicant_details_personaldetails`
--

CREATE TABLE `applicant_details_personaldetails` (
  `id` bigint(20) NOT NULL,
  `customer_id` varchar(200) DEFAULT NULL,
  `customer_loan_id` int(11) DEFAULT NULL,
  `customer_name` varchar(200) DEFAULT NULL,
  `customer_gender` varchar(200) DEFAULT NULL,
  `customer_maritalstatus` varchar(200) DEFAULT NULL,
  `customer_education` varchar(200) DEFAULT NULL,
  `customer_panno` varchar(200) DEFAULT NULL,
  `customer_dependentsnumber` int(11) DEFAULT NULL,
  `customer_city` varchar(200) DEFAULT NULL,
  `customer_state` varchar(200) DEFAULT NULL,
  `customer_dob` date DEFAULT NULL,
  `customer_address` varchar(200) DEFAULT NULL,
  `customer_residentialtype` varchar(200) DEFAULT NULL,
  `customer_phno` varchar(255) DEFAULT NULL,
  `customer_email` varchar(200) DEFAULT NULL,
  `customer_image` varchar(100) DEFAULT NULL,
  `customer_dos` datetime(6) DEFAULT NULL,
  `isnew_applicant` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `applicant_details_personaldetails`
--

INSERT INTO `applicant_details_personaldetails` (`id`, `customer_id`, `customer_loan_id`, `customer_name`, `customer_gender`, `customer_maritalstatus`, `customer_education`, `customer_panno`, `customer_dependentsnumber`, `customer_city`, `customer_state`, `customer_dob`, `customer_address`, `customer_residentialtype`, `customer_phno`, `customer_email`, `customer_image`, `customer_dos`, `isnew_applicant`) VALUES
(2, 'C0002', 102, 'Tanisha Kumari', 'female', 'unmarried', 'graduate', 'TGHTY1638Q', 0, 'Bengaluru', 'Karnataka', '1990-05-12', 'Bengaluru', 'urban', '7788959593', 'tanisha@gmail.com', 'NEWFOLDER/20230614163251_Passport_WOMAN_icon.jpg', '2023-05-29 17:35:42.000000', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `applicant_details_predictionai`
--

CREATE TABLE `applicant_details_predictionai` (
  `id` bigint(20) NOT NULL,
  `predictionai_panno` varchar(200) DEFAULT NULL,
  `predictionai_gender` int(11) DEFAULT NULL,
  `predictionai_maritalstatus` int(11) DEFAULT NULL,
  `predictionai_dependentsnumber` int(11) DEFAULT NULL,
  `predictionai_education` int(11) DEFAULT NULL,
  `predictionai_employmenttype` int(11) DEFAULT NULL,
  `predictionai_monthlyincome` int(11) DEFAULT NULL,
  `predictionai_coapplicantincome` int(11) DEFAULT NULL,
  `predictionai_loanamt` int(11) DEFAULT NULL,
  `predictionai_loantenure` int(11) DEFAULT NULL,
  `predictionai_cibilscore` int(11) DEFAULT NULL,
  `predictionai_residentialtype` int(11) DEFAULT NULL,
  `predictionai_mlscore` int(11) DEFAULT NULL,
  `predictionai_label` varchar(200) DEFAULT NULL,
  `predictionai_datetimecreated` datetime(6) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `applicant_details_predictionai`
--

INSERT INTO `applicant_details_predictionai` (`id`, `predictionai_panno`, `predictionai_gender`, `predictionai_maritalstatus`, `predictionai_dependentsnumber`, `predictionai_education`, `predictionai_employmenttype`, `predictionai_monthlyincome`, `predictionai_coapplicantincome`, `predictionai_loanamt`, `predictionai_loantenure`, `predictionai_cibilscore`, `predictionai_residentialtype`, `predictionai_mlscore`, `predictionai_label`, `predictionai_datetimecreated`, `customer_id`) VALUES
(2, 'TGHTY1638Q', NULL, 0, 0, 1, 0, 50000, 0, 10000, 8, 800, 2, 9, 'Low', '2023-05-29 17:35:43.000000', 2);

-- --------------------------------------------------------

--
-- Table structure for table `applicant_document_upload`
--

CREATE TABLE `applicant_document_upload` (
  `id` bigint(20) NOT NULL,
  `document_name` varchar(200) DEFAULT NULL,
  `document_file_type` varchar(200) DEFAULT NULL,
  `document_file` varchar(100) DEFAULT NULL,
  `modified_user_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created_date` datetime(6) NOT NULL,
  `modify_date` datetime(6) NOT NULL,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `applicant_document_upload`
--

INSERT INTO `applicant_document_upload` (`id`, `document_name`, `document_file_type`, `document_file`, `modified_user_id`, `user_id`, `created_date`, `modify_date`, `customer_id`) VALUES
(137, 'Aadhar Card', NULL, 'NEWFOLDER/20230614163402_Aadhaar_card_demo.pdf', NULL, NULL, '2023-06-14 16:34:02.764161', '2023-06-14 16:34:02.764161', 2),
(138, 'PAN Card', NULL, 'NEWFOLDER/20230614163436_PAN_Card_demo.pdf', NULL, NULL, '2023-06-14 16:34:36.039834', '2023-06-14 16:34:36.039834', 2),
(139, 'Passport', NULL, 'NEWFOLDER/20230614163436_International_Passport.pdf', NULL, NULL, '2023-06-14 16:34:36.190526', '2023-06-14 16:34:36.190526', 2);

-- --------------------------------------------------------

--
-- Table structure for table `authtoken_token`
--

CREATE TABLE `authtoken_token` (
  `key` varchar(40) NOT NULL,
  `created` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_group`
--

INSERT INTO `auth_group` (`id`, `name`) VALUES
(1, 'Admin'),
(3, 'credit'),
(4, 'newgroup'),
(2, 'staff');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_group_permissions`
--

INSERT INTO `auth_group_permissions` (`id`, `group_id`, `permission_id`) VALUES
(18064, 1, 25),
(18065, 1, 26),
(18066, 1, 27),
(18067, 1, 28),
(18068, 1, 29),
(18069, 1, 30),
(18070, 1, 31),
(18071, 1, 32),
(18072, 1, 33),
(10, 1, 39),
(11, 1, 40),
(12, 1, 41),
(13, 1, 42),
(14, 1, 83),
(15, 1, 84),
(16, 1, 85),
(17, 1, 86),
(12680, 1, 87),
(12681, 1, 88),
(12682, 1, 89),
(12683, 1, 90),
(18, 1, 91),
(19, 1, 92),
(20, 1, 93),
(21, 1, 94),
(18085, 2, 51),
(18086, 2, 52),
(18087, 2, 53),
(18088, 2, 54),
(18089, 2, 55),
(18090, 2, 56),
(18091, 2, 57),
(18092, 2, 58),
(18093, 2, 59),
(18061, 2, 60),
(18062, 2, 61),
(18063, 2, 62),
(126, 2, 63),
(127, 2, 64),
(128, 2, 65),
(129, 2, 66),
(130, 2, 67),
(131, 2, 68),
(18056, 2, 69),
(132, 2, 70),
(133, 2, 71),
(134, 2, 72),
(135, 2, 73),
(136, 2, 74),
(18057, 2, 75),
(18058, 2, 76),
(18059, 2, 77),
(18060, 2, 78),
(137, 2, 79),
(138, 2, 80),
(139, 2, 81),
(140, 2, 82),
(18094, 2, 95),
(18095, 2, 96),
(18096, 2, 97),
(18097, 2, 98),
(18098, 2, 99),
(18099, 2, 100),
(18100, 2, 101),
(18101, 2, 102),
(149, 2, 103),
(150, 2, 104),
(151, 2, 105),
(152, 2, 106),
(153, 2, 107),
(154, 2, 108),
(155, 2, 109),
(156, 2, 110),
(18102, 2, 115),
(18103, 2, 116),
(18104, 2, 117),
(18105, 2, 118),
(18694, 2, 139),
(18695, 2, 140),
(18696, 2, 141),
(18697, 2, 142),
(18698, 2, 143),
(13638, 3, 34),
(13639, 3, 35),
(13640, 3, 36),
(13641, 3, 37),
(291, 3, 38),
(13642, 3, 111),
(13643, 3, 112),
(13644, 3, 113),
(13645, 3, 114),
(292, 3, 119),
(293, 3, 120),
(294, 3, 121),
(295, 3, 122);

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add user', 6, 'add_user'),
(22, 'Can change user', 6, 'change_user'),
(23, 'Can delete user', 6, 'delete_user'),
(24, 'Can view user', 6, 'view_user'),
(25, 'Can add add_department', 7, 'add_add_department'),
(26, 'Can change add_department', 7, 'change_add_department'),
(27, 'Can delete add_department', 7, 'delete_add_department'),
(28, 'Can view add_department', 7, 'view_add_department'),
(29, 'Can add business_logic', 8, 'add_business_logic'),
(30, 'Can change business_logic', 8, 'change_business_logic'),
(31, 'Can delete business_logic', 8, 'delete_business_logic'),
(32, 'Can view business_logic', 8, 'view_business_logic'),
(33, 'Can view businesslogic page', 8, 'can_view_businesslogic_page'),
(34, 'Can add credit manager', 9, 'add_creditmanager'),
(35, 'Can change credit manager', 9, 'change_creditmanager'),
(36, 'Can delete credit manager', 9, 'delete_creditmanager'),
(37, 'Can view credit manager', 9, 'view_creditmanager'),
(38, 'Can view Credit Manager page', 9, 'can_view_credit_manager_page'),
(39, 'Can add department man', 10, 'add_departmentman'),
(40, 'Can change department man', 10, 'change_departmentman'),
(41, 'Can delete department man', 10, 'delete_departmentman'),
(42, 'Can view department man', 10, 'view_departmentman'),
(43, 'Can add designationmanager', 11, 'add_designationmanager'),
(44, 'Can change designationmanager', 11, 'change_designationmanager'),
(45, 'Can delete designationmanager', 11, 'delete_designationmanager'),
(46, 'Can view designationmanager', 11, 'view_designationmanager'),
(47, 'Can add documenttemplate', 12, 'add_documenttemplate'),
(48, 'Can change documenttemplate', 12, 'change_documenttemplate'),
(49, 'Can delete documenttemplate', 12, 'delete_documenttemplate'),
(50, 'Can view documenttemplate', 12, 'view_documenttemplate'),
(51, 'Can add email_template', 13, 'add_email_template'),
(52, 'Can change email_template', 13, 'change_email_template'),
(53, 'Can delete email_template', 13, 'delete_email_template'),
(54, 'Can view email_template', 13, 'view_email_template'),
(55, 'Can view emailtemplate page', 13, 'can_view_emailtemplate_page'),
(56, 'Can add email template', 14, 'add_emailtemplate'),
(57, 'Can change email template', 14, 'change_emailtemplate'),
(58, 'Can delete email template', 14, 'delete_emailtemplate'),
(59, 'Can view email template', 14, 'view_emailtemplate'),
(60, 'Can add loan_application_status', 15, 'add_loan_application_status'),
(61, 'Can change loan_application_status', 15, 'change_loan_application_status'),
(62, 'Can delete loan_application_status', 15, 'delete_loan_application_status'),
(63, 'Can view loan_application_status', 15, 'view_loan_application_status'),
(64, 'Can view Loanapplicationstatus page', 15, 'can_view_Loanapplicationstatus_page'),
(65, 'Can add loan_defaulter_list', 16, 'add_loan_defaulter_list'),
(66, 'Can change loan_defaulter_list', 16, 'change_loan_defaulter_list'),
(67, 'Can delete loan_defaulter_list', 16, 'delete_loan_defaulter_list'),
(68, 'Can view loan_defaulter_list', 16, 'view_loan_defaulter_list'),
(69, 'Can view Loandefaulterlist page', 16, 'can_view_Loandefaulterlist_page'),
(70, 'Can add loan_status', 17, 'add_loan_status'),
(71, 'Can change loan_status', 17, 'change_loan_status'),
(72, 'Can delete loan_status', 17, 'delete_loan_status'),
(73, 'Can view loan_status', 17, 'view_loan_status'),
(74, 'Can view Loanstatus page', 17, 'can_view_Loanstatus_page'),
(75, 'Can add payment master', 18, 'add_paymentmaster'),
(76, 'Can change payment master', 18, 'change_paymentmaster'),
(77, 'Can delete payment master', 18, 'delete_paymentmaster'),
(78, 'Can view payment master', 18, 'view_paymentmaster'),
(79, 'Can add personaldetails', 19, 'add_personaldetails'),
(80, 'Can change personaldetails', 19, 'change_personaldetails'),
(81, 'Can delete personaldetails', 19, 'delete_personaldetails'),
(82, 'Can view personaldetails', 19, 'view_personaldetails'),
(83, 'Can add subadmin', 20, 'add_subadmin'),
(84, 'Can change subadmin', 20, 'change_subadmin'),
(85, 'Can delete subadmin', 20, 'delete_subadmin'),
(86, 'Can view subadmin', 20, 'view_subadmin'),
(87, 'Can add subadminrights', 21, 'add_subadminrights'),
(88, 'Can change subadminrights', 21, 'change_subadminrights'),
(89, 'Can delete subadminrights', 21, 'delete_subadminrights'),
(90, 'Can view subadminrights', 21, 'view_subadminrights'),
(91, 'Can add user man', 22, 'add_userman'),
(92, 'Can change user man', 22, 'change_userman'),
(93, 'Can delete user man', 22, 'delete_userman'),
(94, 'Can view user man', 22, 'view_userman'),
(95, 'Can add prediction ai', 23, 'add_predictionai'),
(96, 'Can change prediction ai', 23, 'change_predictionai'),
(97, 'Can delete prediction ai', 23, 'delete_predictionai'),
(98, 'Can view prediction ai', 23, 'view_predictionai'),
(99, 'Can add post', 24, 'add_post'),
(100, 'Can change post', 24, 'change_post'),
(101, 'Can delete post', 24, 'delete_post'),
(102, 'Can view post', 24, 'view_post'),
(103, 'Can add existingloandetails', 25, 'add_existingloandetails'),
(104, 'Can change existingloandetails', 25, 'change_existingloandetails'),
(105, 'Can delete existingloandetails', 25, 'delete_existingloandetails'),
(106, 'Can view existingloandetails', 25, 'view_existingloandetails'),
(107, 'Can add employmentdetail', 26, 'add_employmentdetail'),
(108, 'Can change employmentdetail', 26, 'change_employmentdetail'),
(109, 'Can delete employmentdetail', 26, 'delete_employmentdetail'),
(110, 'Can view employmentdetail', 26, 'view_employmentdetail'),
(111, 'Can add credit', 27, 'add_credit'),
(112, 'Can change credit', 27, 'change_credit'),
(113, 'Can delete credit', 27, 'delete_credit'),
(114, 'Can view credit', 27, 'view_credit'),
(115, 'Can add bankdetail', 28, 'add_bankdetail'),
(116, 'Can change bankdetail', 28, 'change_bankdetail'),
(117, 'Can delete bankdetail', 28, 'delete_bankdetail'),
(118, 'Can view bankdetail', 28, 'view_bankdetail'),
(119, 'Can add approval1', 29, 'add_approval1'),
(120, 'Can change approval1', 29, 'change_approval1'),
(121, 'Can delete approval1', 29, 'delete_approval1'),
(122, 'Can view approval1', 29, 'view_approval1'),
(123, 'Can add site', 30, 'add_site'),
(124, 'Can change site', 30, 'change_site'),
(125, 'Can delete site', 30, 'delete_site'),
(126, 'Can view site', 30, 'view_site'),
(127, 'Can add Token', 31, 'add_token'),
(128, 'Can change Token', 31, 'change_token'),
(129, 'Can delete Token', 31, 'delete_token'),
(130, 'Can view Token', 31, 'view_token'),
(131, 'Can add token', 32, 'add_tokenproxy'),
(132, 'Can change token', 32, 'change_tokenproxy'),
(133, 'Can delete token', 32, 'delete_tokenproxy'),
(134, 'Can view token', 32, 'view_tokenproxy'),
(135, 'Can add user group', 33, 'add_usergroup'),
(136, 'Can change user group', 33, 'change_usergroup'),
(137, 'Can delete user group', 33, 'delete_usergroup'),
(138, 'Can view user group', 33, 'view_usergroup'),
(139, 'Can add emi_processing_status', 34, 'add_emi_processing_status'),
(140, 'Can change emi_processing_status', 34, 'change_emi_processing_status'),
(141, 'Can delete emi_processing_status', 34, 'delete_emi_processing_status'),
(142, 'Can view emi_processing_status', 34, 'view_emi_processing_status'),
(143, 'Can view emiprocessingstatus page', 34, 'can_view_emiprocessingstatus_page'),
(144, 'Can add applicant document upload', 35, 'add_applicantdocumentupload'),
(145, 'Can change applicant document upload', 35, 'change_applicantdocumentupload'),
(146, 'Can delete applicant document upload', 35, 'delete_applicantdocumentupload'),
(147, 'Can view applicant document upload', 35, 'view_applicantdocumentupload'),
(148, 'Can add payment slab', 36, 'add_paymentslab'),
(149, 'Can change payment slab', 36, 'change_paymentslab'),
(150, 'Can delete payment slab', 36, 'delete_paymentslab'),
(151, 'Can view payment slab', 36, 'view_paymentslab');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2023-06-07 14:13:30.787332', '20', 'test1@gmail.com', 1, '[{\"added\": {}}]', 6, 8),
(2, '2023-06-07 14:13:42.719887', '20', 'test1@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Is staff\", \"Superuser status\"]}}]', 6, 8),
(3, '2023-06-07 14:14:57.919511', '1', 'Admin', 2, '[{\"changed\": {\"fields\": [\"Permissions\"]}}]', 3, 20),
(4, '2023-06-07 14:15:49.081601', '3', 'credit', 2, '[]', 3, 20),
(5, '2023-06-07 14:17:31.490291', '20', 'test1@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 6, 20),
(6, '2023-06-07 14:20:25.683014', '21', 'test2@gmail.com', 1, '[{\"added\": {}}]', 6, 20),
(7, '2023-06-07 14:20:34.646777', '21', 'test2@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Is staff\"]}}]', 6, 20),
(8, '2023-06-07 14:38:44.482537', '20', 'test1@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 6, 20),
(9, '2023-06-07 14:41:28.283181', '22', 'test3@gmail.com', 1, '[{\"added\": {}}]', 6, 20),
(10, '2023-06-07 14:41:43.203147', '22', 'test3@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Groups\", \"Is credit\"]}}]', 6, 20),
(11, '2023-06-07 14:41:52.969874', '22', 'test3@gmail.com', 2, '[]', 6, 20),
(12, '2023-06-07 14:43:55.150954', '3', 'credit', 2, '[{\"changed\": {\"fields\": [\"Permissions\"]}}]', 3, 20),
(13, '2023-06-07 14:44:22.000739', '22', 'test3@gmail.com', 2, '[]', 6, 20),
(14, '2023-06-07 14:56:29.223663', '3', 'credit', 2, '[]', 3, 20),
(15, '2023-06-07 15:00:58.065487', '22', 'test3@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 6, 20),
(16, '2023-06-07 15:01:06.596000', '21', 'test2@gmail.com', 2, '[]', 6, 20),
(17, '2023-06-08 16:49:12.003130', '1', 'Admin', 2, '[{\"changed\": {\"fields\": [\"Permissions\"]}}]', 3, 26),
(18, '2023-06-08 16:52:59.430171', '2', 'staff', 2, '[{\"changed\": {\"fields\": [\"Permissions\"]}}]', 3, 8),
(19, '2023-06-08 16:53:45.094103', '3', 'credit', 2, '[]', 3, 8),
(20, '2023-06-08 16:58:55.890279', '8', 'admin3@gmail.com', 2, '[]', 6, 8),
(21, '2023-06-08 16:59:33.028712', '21', 'test2@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 6, 8),
(22, '2023-06-08 17:55:18.310867', '3', 'credit', 2, '[]', 3, 8),
(23, '2023-06-08 17:55:40.446775', '8', 'admin3@gmail.com', 2, '[]', 6, 8),
(24, '2023-06-08 17:57:59.502175', '22', 'test3@gmail.com', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 6, 8),
(25, '2023-06-08 18:01:56.845200', '3', 'credit', 2, '[]', 3, 8),
(26, '2023-06-08 18:11:07.150988', '2', 'staff', 2, '[{\"changed\": {\"fields\": [\"Permissions\"]}}]', 3, 8);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(31, 'authtoken', 'token'),
(32, 'authtoken', 'tokenproxy'),
(4, 'contenttypes', 'contenttype'),
(7, 'pages', 'add_department'),
(35, 'pages', 'applicantdocumentupload'),
(29, 'pages', 'approval1'),
(28, 'pages', 'bankdetail'),
(8, 'pages', 'business_logic'),
(27, 'pages', 'credit'),
(9, 'pages', 'creditmanager'),
(10, 'pages', 'departmentman'),
(11, 'pages', 'designationmanager'),
(12, 'pages', 'documenttemplate'),
(14, 'pages', 'emailtemplate'),
(13, 'pages', 'email_template'),
(34, 'pages', 'emi_processing_status'),
(26, 'pages', 'employmentdetail'),
(25, 'pages', 'existingloandetails'),
(15, 'pages', 'loan_application_status'),
(16, 'pages', 'loan_defaulter_list'),
(17, 'pages', 'loan_status'),
(18, 'pages', 'paymentmaster'),
(36, 'pages', 'paymentslab'),
(19, 'pages', 'personaldetails'),
(24, 'pages', 'post'),
(23, 'pages', 'predictionai'),
(20, 'pages', 'subadmin'),
(21, 'pages', 'subadminrights'),
(6, 'pages', 'user'),
(33, 'pages', 'usergroup'),
(22, 'pages', 'userman'),
(5, 'sessions', 'session'),
(30, 'sites', 'site');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2023-05-29 13:42:39.064882'),
(2, 'contenttypes', '0002_remove_content_type_name', '2023-05-29 13:42:40.552065'),
(3, 'auth', '0001_initial', '2023-05-29 13:42:49.210305'),
(4, 'auth', '0002_alter_permission_name_max_length', '2023-05-29 13:42:50.717572'),
(5, 'auth', '0003_alter_user_email_max_length', '2023-05-29 13:42:50.791529'),
(6, 'auth', '0004_alter_user_username_opts', '2023-05-29 13:42:50.927447'),
(7, 'auth', '0005_alter_user_last_login_null', '2023-05-29 13:42:51.050627'),
(8, 'auth', '0006_require_contenttypes_0002', '2023-05-29 13:42:51.130904'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2023-05-29 13:42:51.195181'),
(10, 'auth', '0008_alter_user_username_max_length', '2023-05-29 13:42:51.260083'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2023-05-29 13:42:51.364243'),
(12, 'auth', '0010_alter_group_name_max_length', '2023-05-29 13:42:51.691614'),
(13, 'auth', '0011_update_proxy_permissions', '2023-05-29 13:42:51.818394'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2023-05-29 13:42:51.899655'),
(15, 'pages', '0001_initial', '2023-05-29 13:43:32.553097'),
(16, 'admin', '0001_initial', '2023-05-29 13:43:38.902684'),
(17, 'admin', '0002_logentry_remove_auto_add', '2023-05-29 13:43:39.156971'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2023-05-29 13:43:39.240950'),
(19, 'authtoken', '0001_initial', '2023-05-29 13:43:42.682817'),
(20, 'authtoken', '0002_auto_20160226_1747', '2023-05-29 13:43:42.858422'),
(21, 'authtoken', '0003_tokenproxy', '2023-05-29 13:43:42.954202'),
(22, 'sessions', '0001_initial', '2023-05-29 13:43:44.183176'),
(23, 'sites', '0001_initial', '2023-05-29 13:43:45.708680'),
(24, 'sites', '0002_alter_domain_unique', '2023-05-29 13:43:46.361891'),
(25, 'pages', '0002_remove_departmentman_datesignup', '2023-06-06 20:06:45.127919'),
(26, 'pages', '0003_paymentmaster_customer_panno', '2023-06-07 14:51:14.127079'),
(27, 'pages', '0004_alter_usergroup_table', '2023-06-08 16:04:26.856981'),
(28, 'pages', '0005_alter_usergroup_table', '2023-06-08 16:06:26.612458'),
(29, 'pages', '0006_delete_business_logic_delete_email_template_and_more', '2023-06-08 16:27:07.753812'),
(30, 'pages', '0007_business_logic_email_template_and_more', '2023-06-08 17:49:44.309500'),
(31, 'pages', '0008_emi_processing_status', '2023-06-08 18:09:46.134065'),
(32, 'pages', '0009_alter_departmentman_employees', '2023-06-08 20:23:52.577960'),
(33, 'pages', '0010_alter_departmentman_employees', '2023-06-08 20:31:46.030029'),
(34, 'pages', '0011_delete_usergroup', '2023-06-09 15:19:34.248777'),
(35, 'pages', '0012_usergroup', '2023-06-09 15:19:34.368796'),
(36, 'pages', '0013_rename_document_employmentdetail_aadhar_document_and_more', '2023-06-09 15:19:34.458606'),
(37, 'pages', '0014_user_emergency_contact_user_phone_number_and_more', '2023-06-09 20:36:39.807072'),
(38, 'pages', '0015_applicantdocumentupload', '2023-06-09 21:08:31.766773'),
(39, 'pages', '0016_subadmin_employee_id_user_department_and_more', '2023-06-13 15:20:58.259529'),
(40, 'pages', '0017_paymentslab', '2023-06-13 15:20:58.903582'),
(41, 'pages', '0018_remove_applicantdocumentupload_applicant_id', '2023-06-13 15:22:39.491740'),
(42, 'pages', '0019_applicantdocumentupload_customer', '2023-06-13 15:23:30.614902'),
(43, 'pages', '0020_remove_employmentdetail_aadhar_document_and_more', '2023-06-14 00:46:08.775364');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('031qty52zr1173k5o1u852jbd61uw5v4', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q6osW:8B9FcNkzT0HyevTqrW1gEWyR2iIXde_wW1hchkEEx44', '2023-06-21 14:20:52.623804'),
('06kbaoisxtdv41io94q57zyyg7mkrkid', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q7VVj:PrYLS9DgC9E698JeZzzYIxeascYSpdEL3WjPOJtQwcg', '2023-06-23 11:52:11.914165'),
('0oxpoohzyvh5ct73emp2ec77u39ws2ci', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6ppD:hXF5x4VjlgExStZVuF8ObBc6kIxajmZTgJf7_iRD6zA', '2023-06-21 15:21:31.825883'),
('1ky2a53hy5m5z3vwqimljvhwmaskz0h5', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q3wz6:jXDMI0M3G7brg7r9d6RUTYUEGmpsTnt9OrGJaeJsxeI', '2023-06-13 16:23:48.344548'),
('1stzxf292vs5id11i5fq8rsvp800oyhq', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q7Ed6:drhYXF3Qamv27UL_yl60G2bSDsUA_PPfvVmAkgIyOa8', '2023-06-22 17:50:40.851861'),
('1ypl8tta4ekqj044qysztgcde4hmgld5', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q7JJe:_Xofx4PlSC0xiBJ2t6h2k2VNKHFKGLQgY7Z0IpxHerE', '2023-06-22 22:50:54.932446'),
('2hlw8994g1tr1wyyh7m7lo7d2y231l5h', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q6pD3:MmM561-EHSVKb-uD-xg-mqfPd3C-aFMzr0JIPP8tXB8', '2023-06-21 14:42:05.227019'),
('2sl7b08rv49ky778j68x0ifvbnx7nwji', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q7JKJ:ETMqUnhfbFHMwUhJULTHHSnCnndNLUjOJidD2B8MPtk', '2023-06-22 22:51:35.044438'),
('2sun2re9mthiqy8u70fdyq7btbs9uuos', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3wsa:3c4Kt5gxxJgdFFMud80pMoGsjUr4rdIeHks3MhclBS8', '2023-06-13 16:17:04.817535'),
('2xfxdg630ydf4nboykh4m9yy9z8y7jcs', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7F9b:XZPdDf1COVZMVPPp3Os1aBIB1Hg2SQ2L940yp5MTUsg', '2023-06-22 18:24:15.978103'),
('2ykueakpeao5yrknedb8ws3upr4njk5m', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6nQ4:AL5LT8htOYTuJSr9H6m_jMDuinaTqxm2YyRZGBrSeus', '2023-06-21 12:47:24.204182'),
('3brh6dkss9o2nxgh06c7h9kh162az8qz', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q7DgL:5wlz7kYkHFFaL8WWGA3MpMejTV75SfzFvEnyEGNWw_8', '2023-06-22 16:49:57.500461'),
('3o598s8s9cw6wj2a1fg73y0und8goqdp', '.eJxVjDsOwjAQRO_iGlm2409MSZ8zRLveNQ4gW8qnQtydREoB5cx7M28xwraWcVt4HicSV2GiuPyWCOnJ9SD0gHpvMrW6zhPKQ5EnXeTQiF-30_07KLCUfR29wtAxktYu-2T7iCo4ZucNGqA9RMoaPVvwnFS2IbNKkR1gD4E68fkCGtk4_w:1q7drn:OL3AHRfcl6GEpYO1bAJFTifdEgLXZIp1W5u63VddHCU', '2023-06-23 20:47:31.418586'),
('4pr3lrye959a8wj00lsqq1otcl819c89', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q7JK3:autdu-nQz9TEZvdX3CjuxRV48pahtZzMgQQ2Pj1jKKs', '2023-06-22 22:51:19.592748'),
('4q6613q2c6xjv6oj8oq08wz31rky354v', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q6pSi:yQJfLv8KDUi5ABBqeeijU0BgBRSpm-9I6y7s-3--7jA', '2023-06-21 14:58:16.071083'),
('4zkbep8lvirfcoddcitior4bjlvooxro', '.eJxVjDsOAiEUAO9CbcjjD5b2noEA7ymrBpJltzLe3ZBsoe3MZN4spn2rcR-0xgXZmUnDTr8wp_KkNg0-Urt3Xnrb1iXzmfDDDn7tSK_L0f4Nahp1fsXNCMjgBXoVnHTGOzAQlLYlFe0lQkJtFQEFn4UgFETSajJBgdeSfb7Pnjay:1q6qHx:LADag5XADQwiaVFTHaT0ZnzwgCmKvMUbhmMBYZBvxIM', '2023-06-21 15:51:13.997834'),
('5l4g661x5hiloq4zdbdwperme25t5t5w', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q90ga:LKTUjS9WkA642sqDka8jNflmsJSaee8hopu3Vh06hnE', '2023-06-27 15:21:36.161752'),
('5m2bvunti1vw6k4iyzqab59v2dbuzpa3', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7JID:2fgq0gF0PvmMNLF5lm_pGCOGaYgEE7sp6llPekW4jEk', '2023-06-22 22:49:25.507675'),
('5o7s6dsg309kirzffpth1h1flp1sqiuz', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q7Eyp:gXtjn-ZeUtT9BTLtZLWT2vrqY8GpNpgD-1npohn1PrY', '2023-06-22 18:13:07.307134'),
('68pd4uy6arz09gpj5zssu0qm7h3qvvez', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7HiD:w9pi7odO-XfhqLvFFMx-OEUJFsqGavKCX8MDkDTVyYQ', '2023-06-22 21:08:09.386961'),
('6eypwv6jaujf1st6jj4gtzk5ou9uusrv', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q7DlB:F_FVNDRlVubkqzBcctSg1zjK5QFBZLwfjun3p_oDr40', '2023-06-22 16:54:57.020956'),
('6s2bp4b4vawlsul6e89kkbqje0dua79w', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7HiD:w9pi7odO-XfhqLvFFMx-OEUJFsqGavKCX8MDkDTVyYQ', '2023-06-22 21:08:09.378197'),
('6ymcybre4c2km1olzafk8nwwt9swq9yp', '.eJxVjDsOwjAQBe_iGlmxN_GHkp4zWOvdNQ4gR8qnQtwdIqWA9s3Me6mE21rTtsicRlZnZbw6_Y4Z6SFtJ3zHdps0TW2dx6x3RR900deJ5Xk53L-Dikv91oN4ayCwgIlsgSC7ga3z4iR0yDb2sVhGBoQoBQJ1gwvUuxIcdT6jen8AAMg4GA:1q6mpa:5zwi5Z6wp1yL94tyHpkxYvjk1z4ALz5ZbhCFNbE-kkc', '2023-06-21 12:09:42.705785'),
('7zqdx2tc0si2am4ltv6is088cfiam1g0', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3vlE:bsTH3hbTZ1CNsvxbL-0NXYVbbztUfOOlNKRVjR6U5Js', '2023-06-13 15:05:24.711677'),
('8qgoh18bw7xat9kin6m5a7qiyplyfl8z', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6rE9:3cgy_taIK-k5rOcQd6TydMqZTKXN_3LYU5jzR-s4rv4', '2023-06-21 16:51:21.462225'),
('8s6dg6cv7mzd0xbahd0rnx3ibscgwkw9', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3uDc:xtIRBZIFzR9YnupH2CAi_PAeRvgdWT_W37gNIHVYjt0', '2023-06-13 13:26:36.313575'),
('9h2rkj8p5h8kwmaivfoswjponijcc1on', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q7e8d:CtUVWnbTNPE4djoxoaPPWSpxEDGb9g0gkswE1f8aWrs', '2023-06-23 21:04:55.639219'),
('9i2a6n18p72o8bl7xhsfb8cjin8tmt4n', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q7Epx:GRweaEiJTeLBTA-10C8VcP0KlF65CzcN1-UxKnp4n7M', '2023-06-22 18:03:57.655819'),
('9lee8ua1qt7805ozdqcofk89bi11nhmc', '.eJxVjEEOwiAQRe_C2hCgBUaX7nsGMgyDVA0kpV0Z765NutDtf-_9lwi4rSVsnZcwJ3ERBsTpd4xID647SXestyap1XWZo9wVedAup5b4eT3cv4OCvXxrJjAKRz5777WOZMHn6EBZlzMMMWmbjdOgvM2DMUwElphHTFkDkLPi_QEFeTgi:1q7HMZ:ROSRvSU9tWU8vImtKLGj10o2s2O_-lp8rdEmTmRKBzw', '2023-06-22 20:45:47.170838'),
('blgjig81stlo994b124xj3kpn3o3dnpz', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7HNh:k2Sgz1DmrXaeTauhzD8hgYW_4NUVc1Jo0XHWea9dCbo', '2023-06-22 20:46:57.937225'),
('btsdpmk5163ialiya3m3fwt2ohk1onrc', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3aBo:EjQKIW9qLzSp2TJGLrqq3Ma09733l3wa_7mR5kiIOFo', '2023-06-12 16:03:24.220638'),
('bxo83bcuneqoeurnk5s1iaudnbeneku9', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6p7w:DiAIVurTkOXnyh63WOgVl9vp25XdCgR3HbBnANCGeoU', '2023-06-21 14:36:48.572921'),
('c9guc67hws81arogteym8s2rlljyqi2j', '.eJxVjEEOwiAQRe_C2pCWKcPg0r1naIAZpWogKe3KeHdD0oVu_3vvv9Uc9i3Pe5N1XlidlXHq9DvGkJ5SOuFHKPeqUy3bukTdFX3Qpq-V5XU53L-DHFruNU6OSMIIzNGxcwDWC7IHa9AYf0MPjGSQUhwxkbUWJwMSmQYYAqvPF_A6Nzo:1q7HIV:ZiSsMpKMG9rC8Gx22UXWaKHSfvtKljG8EPT8dqMa_z8', '2023-06-22 20:41:35.435354'),
('cawiq30t7mkv9gwfv8xoff8zwzcnng53', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6PjX:Wy5-qfz9kDogxEiEiYeGOCsJFYuDCSd4hHJaR6N_Tn4', '2023-06-20 11:29:55.336864'),
('cdeftinwf21jxt41a3o7dui14eur1hvj', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q7VVj:PrYLS9DgC9E698JeZzzYIxeascYSpdEL3WjPOJtQwcg', '2023-06-23 11:52:11.875079'),
('cj0ue6mn280a3xhtss8hrg2pxxji6yhz', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3wnY:lvreEMP8RIiTPiyycXLWrDGFpmIua3oksyzWQngC_GQ', '2023-06-13 16:11:52.946430'),
('dbah6214xb0expu7lwiy44ec6v428997', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q446S:PKyfbzYFoeXTiunsaFd-4pfU06Cn-1HP9kFAM7cA0JA', '2023-06-13 23:59:52.815297'),
('ddd6wkr5m1m2ksycapjw3tronvr0ca0t', '.eJxVjMEOwiAQBf-FsyGwQAsevfcbCOyCVA0kpT0Z_9026UGvM_Pem_mwrcVvPS1-JnZl0rLLL4wBn6kehh6h3hvHVtdljvxI-Gk7nxql1-1s_w5K6GVfC6NsiCgJgNTowDmDAyiFtEOLQkO2IYsBRR4FkdVakjYAEkg7A5Z9vveMNzs:1q6mrZ:T8xY8ZwA3nwMnyYo7uXviJ8IVPTayLN4dhfKVVdQawY', '2023-06-21 12:11:45.899504'),
('devx2sjyzipai6wphtmz8151v6lh4mkr', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q6q8E:7Qp6Zv5ucMCvddrFqKQLS3ciGxcSWObpro0C5IuA_gc', '2023-06-21 15:41:10.887929'),
('dhnapkc499srmqnuks2epa3ajwcq4gzn', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q6pVo:aEJzXO1PgQJKm7TbZViwCZVOtjcljfR3nZWwwUPx8jM', '2023-06-21 15:01:28.749472'),
('dhptfj3xrbozz5f7p7puvzmabvdfhe5z', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q90ga:LKTUjS9WkA642sqDka8jNflmsJSaee8hopu3Vh06hnE', '2023-06-27 15:21:36.238666'),
('dmtsl4n9968rmumospv2a4ix5w3s37p4', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6b91:2SyeLdW2qYWmjPWf6OHgDJ-2GCgCqNp-fUvAErusQiI', '2023-06-20 23:40:59.651299'),
('e2zhzxnblm90o9gqfd17gistyx62l23c', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q7Dpn:kLLdq5MWsW6l0E4yAeYXYL2KJsSufkkcLh2kCRhsEVY', '2023-06-22 16:59:43.324427'),
('eh1xqsu8twsd64watrqeosye1czs3xdh', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6pZh:WqqHAZC3mvQ_9MrudiGte6UQVFD8jUEPc_HaiSsOG8k', '2023-06-21 15:05:29.426338'),
('fg7qvtz5eoctrkyi68kzvcyzppcral5x', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7EtD:VcG6OlRqpD5elEAeXF8SIiGth5H1PjL6wVzeO7-Xzw4', '2023-06-22 18:07:19.184106'),
('fi52aazy3pu1hnsaygzlbb05n591vum1', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3vlE:bsTH3hbTZ1CNsvxbL-0NXYVbbztUfOOlNKRVjR6U5Js', '2023-06-13 15:05:24.744432'),
('hfqgh6919fjojhuc34yu2e2c6hlyr8g5', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6pO1:5gR71rxOeMjYt5el8oI1JtV1Gw-iiNnrmOPLEaCvXRs', '2023-06-21 14:53:25.849083'),
('hz5yr86bfldwdds5mrne615axgh25p0n', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6mS7:i0n0ldMSyMf_53mdxT7K3mF1zJEUqmxC2wZTwFQDUsc', '2023-06-21 11:45:27.692531'),
('i5o5q1hs0xr8q3nryel9hrxfih8zxiku', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6Qzo:Ia7SOLemkfatHyJJJM8df63-HjeElR5uhEk3Qc4rMzQ', '2023-06-20 12:50:48.378670'),
('i5zuz8x8bbvs5lt9487ie8xmew5dytoq', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q6pTi:52ySOmlIJIGhqOOTmIrI3RhJYf81-PGlfEOraWY1lLY', '2023-06-21 14:59:18.352904'),
('ieqeulpeijf92pmcsrqthyzgte78594f', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q4477:7Ew8ez-FFPI9CdXqbxAR_SKVfFqv87HtW1G2Wuve0z4', '2023-06-14 00:00:33.208424'),
('iujh76mk40h4ux6o8kk723b106e9hy3x', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q6pFY:0z3KjLf7mxvmylNPZxBS-ob4QPTCK6YsP_WrAA7ryAw', '2023-06-21 14:44:40.695881'),
('j9kxepp8e7fnh5pfcb9i44ofpcd745qc', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6q9G:B1HXTN3Zpa72o6RXa5b5gfGEqhdwVrTi2JAvLlHtM5I', '2023-06-21 15:42:14.462970'),
('jvg4vqu3c5glly3xg24pbpk936rife7t', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6om0:PG-qMV9qScutuqxmbVxRLc6zdl5hpajRtULg9HOKzYA', '2023-06-21 14:14:08.117416'),
('kqb4blky5tef7mvarvwhz7hmzvk8z43u', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q3xMV:PN9MwJnpqyH57uze_udkAKmpmTPMfaOebCZOfYAOS4w', '2023-06-13 16:47:59.622548'),
('kwl8f3ujhme88ephel3twwdmqjc2u1mp', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3uDc:xtIRBZIFzR9YnupH2CAi_PAeRvgdWT_W37gNIHVYjt0', '2023-06-13 13:26:36.316034'),
('kzotoefiii0zgpz71plc6pn8ptdy8m1g', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7Eew:kradhyOXYDhTTqx9eK3f__PUpoGQl8zoY_TLqILTUjc', '2023-06-22 17:52:34.495753'),
('kzyk4g2soh23mdx8d9wknczq01uzfwdc', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q7JtP:xNKhnRtx36dJYso8eIBvZ_OnuQo64SclPj6PjLnWb9w', '2023-06-22 23:27:51.096178'),
('lf7t5y8z2y91vpzyz6q4fiza31axvio5', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q6pNi:tpcXVmm1wwvkLKF0w6q0mbKNeOYop0q3M595QQ5SNAc', '2023-06-21 14:53:06.278149'),
('lowufsort10y2lgjf8zay8z1sbidurzx', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q3x3w:M5WJTSMEqzzep1EWejDduL6gnZjmXcd3i0fyybavwK8', '2023-06-13 16:28:48.122487'),
('m4nmv9qi8c4ixb6ocvifttv6sdpqbbaz', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6tZf:EcqTDyj3Th9AGUD4IZfS6TDHW_xAzZdedj1eUzBduic', '2023-06-21 19:21:43.321641'),
('mo9cz0sncpindbgvq11tb0g81hbgruqv', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3xBs:Kfqo3OmMJCkfbn_YlTRS8fo510_J6cqYK_BFGerHg5g', '2023-06-13 16:37:00.498313'),
('n44bemfy8img4lv631hn2c7jft75d3bj', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7ESY:kpj7bMRNDiDz6LV35wPPVNA7EY8vROOKIfUipoN7Y98', '2023-06-22 17:39:46.055406'),
('n5kmpaa2cwprwgmx0l3qf4uze5y3j6j5', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3aBo:EjQKIW9qLzSp2TJGLrqq3Ma09733l3wa_7mR5kiIOFo', '2023-06-12 16:03:24.019754'),
('nijt1bueh5512f01g1w4ed8ufy89e7g5', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q6oxI:5J6LJTzW1aVxa6PshNgm-96Sm2CLLlvU6p_ZpNZS1p4', '2023-06-21 14:25:48.338852'),
('o0bhmim6gb7ihi3tj2310ivqoemdjsmr', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q7DkW:eTedEiwKlIiHl8eWzm2Fi6WAqeIHLv28To0ocFpDQ_U', '2023-06-22 16:54:16.572426'),
('p6m5susiukxog4kake57qlrfrh279djn', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6bBt:01gct2IiS9_vUdpB85zqFsU-wTGMzVUGchDALRt4WZw', '2023-06-20 23:43:57.369187'),
('prn2fuddftwlqip4xs9yz3ggovjpkg9f', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q6pRD:oLwoAVQ9HQYJCzS_ly5Of39Qho87SGBygD5DLV6QkwM', '2023-06-21 14:56:43.036876'),
('py0prmxhc9ev38mpjh5vb8lcvpl9rl5t', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q7EkO:sQ9qDkPj5XS-wqjq9IhFByTzgKmj0LnWE8_0Z2S95ZY', '2023-06-22 17:58:12.433656'),
('pymye4c3juetv9sfndomfp3d1glecy1k', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q6nQ4:AL5LT8htOYTuJSr9H6m_jMDuinaTqxm2YyRZGBrSeus', '2023-06-21 12:47:24.202157'),
('q6mp0zlk575svg1ozdmt3sok3sb4wcr1', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q7F3F:PzP4Z0oH_22AXMR8EWKd-0OOmkFOnkd_QDV4OuKdttM', '2023-06-22 18:17:41.107613'),
('qgq1hjvgos6rjp2n8i45l4kezsn29ydz', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q3xl8:JWd-Z44CllXYK4Odo6yGJ_m_Z4QDSdaeJVX8PtLbS-Y', '2023-06-13 17:13:26.281421'),
('ql56k4tbw2b562uma7tb6awp6aq4pzr5', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q3wwh:yGgSxjxV82mIfcx85pPp3nYYB5mZdAGgtwr8loZ1KEs', '2023-06-13 16:21:19.218032'),
('rhson5c0q5rdfby4ywyig0m6mxdr2edb', '.eJxVjDsOwjAQBe_iGln-rm1K-pzBWq8XHECJFCcV4u4QKQW0b2beS2Tc1pa3zkseqziLKE6_W0F68LSDesfpNkuap3UZi9wVedAuh7ny83K4fwcNe_vWVBJdLdgALjISoTeWbGRnNAGYVIADg_NBaaNSdEyMkZmqUZ41FPH-AO1NOA4:1q7e8d:CtUVWnbTNPE4djoxoaPPWSpxEDGb9g0gkswE1f8aWrs', '2023-06-23 21:04:55.667188'),
('rmjh4aduebehz0bojoobctkjnhju10og', '.eJxVjEEOwiAQRe_C2hAGHCgu3fcMZAqDVA0kpV0Z765NutDtf-_9lwi0rSVsnZcwJ3ERIE6_20TxwXUH6U711mRsdV3mSe6KPGiXY0v8vB7u30GhXr41o9eZMVpSCBoVAQFHtBmG4ezQeKMgs8-emFmnlJGd5piM18o6Z8T7A-DuN94:1q3wuK:z3ZZuTIQjJYY9iYJB_UTgxfg4OVzDFnTfRCAetnjQ98', '2023-06-13 16:18:52.056580'),
('sa9cnwtrqooxaavqhr62m26tllueip40', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q7F7K:gy7mOVVjJe7p9HudPnfapcQvcaiC5kAUf1zB5hHtEVY', '2023-06-22 18:21:54.716602'),
('tkfqtfst3b7plhmsdvbn896h5viu3f57', '.eJxVjEEOgjAQRe_StWk6ZVqLS_ecgQwzg6CmTSisjHdXEha6_e-9_zI9bevUb1WXfhZzMT6a0-84ED8070TulG_FcsnrMg92V-xBq-2K6PN6uH8HE9XpW6tLKm6UAQMGjex91OSaFhAUCAQbcQIjj9JA9IznwC1xSKQOOQma9wcR-DhX:1q7CfA:sK8fvMirDdv4nMW-57MyTm6Js9Zz_MSRkjSvp0mZwBk', '2023-06-22 15:44:40.407595'),
('vemfn65d61vw43gvz4gjzy4fes3svx2q', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q448y:ME1mqteRfsth0s5SE5YC2JHR3GOpUX3WeQccJ9ssgz0', '2023-06-14 00:02:28.145321'),
('x7xsfpfakb6pn40ryflq7h64r82ecrbi', '.eJxVjEEOwiAQRe_C2pABRqAu3fcMhIFBqoYmpV0Z765NutDtf-_9lwhxW2vYOi9hyuIitBKn35FienDbSb7Hdptlmtu6TCR3RR60y3HO_Lwe7t9Bjb1-a9IZwWrvTCJDSrGx4CwyYixQBo_GlQTWF2uYWSnC4rI7D94n6xBAvD_vbDdQ:1q7F97:Er4C0Mv_ULhld3jomMpk0FMnLYE6N6splXyG446QdmY', '2023-06-22 18:23:45.279932'),
('y1ctci028r9e8jvexks3yb3ddjqb6xn3', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q3xeX:hikMUSt_CwRbW8CNxDlj3IImzuSlNfTIMAxEmUJBMRM', '2023-06-13 17:06:37.583334'),
('ywke9mqtw14rtngpx8ivms5nnlthju9j', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q3xFC:VhMy9Vm6KkVrJo0-YxASK6ZUu1nAjUGIH4_pn2q9-so', '2023-06-13 16:40:26.087046'),
('z4l3nzut13wot0z4txiy74vfuavpm0u1', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q7Ei9:LTcYXYALccUQsT7iP-wqaovvMBIFmWfCMIemGMz5v6o', '2023-06-22 17:55:53.032198'),
('zg3n3afjae4d79wblo9ncff7kuetjfog', '.eJxVjEsOAiEQBe_C2pCmYQRduvcMpOkGGTWQzGdlvLtOMgvdvqp6LxVpXWpc5zzFUdRZIajD75iIH7ltRO7Ubl1zb8s0Jr0peqezvnbJz8vu_h1Umuu3poKnYIpxYNATJFds8MIeJAkyesPiMTANgEei5NAPYAex1gCJy6zeH_xZN9c:1q6oul:2F4oicT79IaSKA6dm8jnZgdWEyIFkHDFiqhyPuKne7A', '2023-06-21 14:23:11.975630'),
('zmfdp8cw1du5z75gbr3e7c4wpqvbai4s', '.eJxVjEsOwjAMBe-SNYqa2MQpS_Y9Q2XXLimgVupnhbg7VOoCtm9m3su1vK2l3Rab20HdxWV3-t2Eu4eNO9A7j7fJd9O4zoP4XfEHXXwzqT2vh_t3UHgp35rAtGLFnASSsQTCc08kESH0UEFk6jVESRAxqGhCjLFGrI3IMiT3_gDa_zcW:1q64Js:CejdXMJskDcTOGe-JCHynE6Tn_zykBC8Z12GbgqXOhs', '2023-06-19 12:38:00.806082'),
('znnkzxwa0f79qdeel54wffo9skjhp6cg', '.eJxVjEEOwiAQRe_C2hA6BQZcuu8ZyMAQqRpISrsy3t026UK3773_3yLQtpaw9byEmcVVAIjLL4yUnrkehh9U702mVtdljvJI5Gm7nBrn1-1s_w4K9bKvFTDnqDx5thqNduMQ_Y44WZVBe2MG1EQRPSSnI2YLztkRAdPoALX4fAEF3zdc:1q7ExI:QtR54HisGH5TUveag7FzfkD36H7EMEq3mzK5Urvq4vA', '2023-06-22 18:11:32.773038');

-- --------------------------------------------------------

--
-- Table structure for table `django_site`
--

CREATE TABLE `django_site` (
  `id` int(11) NOT NULL,
  `domain` varchar(100) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_site`
--

INSERT INTO `django_site` (`id`, `domain`, `name`) VALUES
(2, 'example.com', 'example.com');

-- --------------------------------------------------------

--
-- Table structure for table `pages_add_department`
--

CREATE TABLE `pages_add_department` (
  `id` bigint(20) NOT NULL,
  `datesignup` datetime(6) NOT NULL,
  `department_name` varchar(100) DEFAULT NULL,
  `number_of_employees` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_add_department`
--

INSERT INTO `pages_add_department` (`id`, `datesignup`, `department_name`, `number_of_employees`) VALUES
(1, '2023-05-30 15:21:47.546103', 'Admin', 8),
(2, '2023-05-30 15:21:47.550166', 'staff', 12),
(3, '2023-05-30 17:11:50.686315', 'credit', 3),
(5, '2023-06-06 18:19:13.059440', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `pages_approval1`
--

CREATE TABLE `pages_approval1` (
  `id` bigint(20) NOT NULL,
  `credit_info1` varchar(200) DEFAULT NULL,
  `billing_info1` varchar(200) DEFAULT NULL,
  `billing_info2` varchar(200) DEFAULT NULL,
  `billing_info3` varchar(200) DEFAULT NULL,
  `billing_info4` varchar(200) DEFAULT NULL,
  `billing_info5` varchar(200) DEFAULT NULL,
  `final_approved_amount` decimal(20,2) DEFAULT NULL,
  `emi` int(11) DEFAULT NULL,
  `total_amount_to_pay` decimal(20,2) DEFAULT NULL,
  `monthly_emi` decimal(20,2) DEFAULT NULL,
  `loan_status` varchar(200) DEFAULT NULL,
  `add_notes` varchar(200) DEFAULT NULL,
  `emi_due_date` date NOT NULL,
  `date_of_receipt` date NOT NULL,
  `pending_status` int(11) DEFAULT NULL,
  `paid_status` int(11) DEFAULT NULL,
  `emi_paid_count` varchar(200) DEFAULT NULL,
  `status` varchar(200) DEFAULT NULL,
  `mode` varchar(200) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_approval1`
--

INSERT INTO `pages_approval1` (`id`, `credit_info1`, `billing_info1`, `billing_info2`, `billing_info3`, `billing_info4`, `billing_info5`, `final_approved_amount`, `emi`, `total_amount_to_pay`, `monthly_emi`, `loan_status`, `add_notes`, `emi_due_date`, `date_of_receipt`, `pending_status`, `paid_status`, `emi_paid_count`, `status`, `mode`, `customer_id`) VALUES
(2, '0', '0', '0', '0', '0', '1', '10000.00', 3, '11800.00', '3933.33', 'Approved', '', '2023-05-30', '2023-05-30', 3, 1, NULL, 'paid', 'ECS', 2);

-- --------------------------------------------------------

--
-- Table structure for table `pages_business_logic`
--

CREATE TABLE `pages_business_logic` (
  `id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_credit`
--

CREATE TABLE `pages_credit` (
  `id` bigint(20) NOT NULL,
  `customer_name` varchar(200) DEFAULT NULL,
  `cibil_score` int(11) DEFAULT NULL,
  `predictionai_mlscore` int(11) DEFAULT NULL,
  `customer_panno` varchar(200) DEFAULT NULL,
  `isnew_applicant` tinyint(1) DEFAULT NULL,
  `loan_type` varchar(200) DEFAULT NULL,
  `loan_amt` int(11) DEFAULT NULL,
  `loan_tenure` int(11) DEFAULT NULL,
  `bank_name` varchar(200) DEFAULT NULL,
  `existingloan_bankname` varchar(200) DEFAULT NULL,
  `existingloan_type` varchar(200) DEFAULT NULL,
  `existingloan_amount` int(11) DEFAULT NULL,
  `existingloan_emi` int(11) DEFAULT NULL,
  `existingloan_startdate` varchar(200) DEFAULT NULL,
  `existingloan_accountnumber` int(11) DEFAULT NULL,
  `datesignup` datetime(6) NOT NULL,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_credit`
--

INSERT INTO `pages_credit` (`id`, `customer_name`, `cibil_score`, `predictionai_mlscore`, `customer_panno`, `isnew_applicant`, `loan_type`, `loan_amt`, `loan_tenure`, `bank_name`, `existingloan_bankname`, `existingloan_type`, `existingloan_amount`, `existingloan_emi`, `existingloan_startdate`, `existingloan_accountnumber`, `datesignup`, `customer_id`) VALUES
(24, 'Tanisha Kumari', 800, 9, ' TGHTY1638Q', 0, 'Personal', 10000, 8, 'XYZ', 'XYZ', 'Personal', 5000, 5000, '2022-12-05', 1234456789, '2023-06-14 16:46:06.753753', 2);

-- --------------------------------------------------------

--
-- Table structure for table `pages_creditmanager`
--

CREATE TABLE `pages_creditmanager` (
  `id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_departmentman`
--

CREATE TABLE `pages_departmentman` (
  `id` bigint(20) NOT NULL,
  `Department` varchar(200) DEFAULT NULL,
  `Employees` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_departmentman`
--

INSERT INTO `pages_departmentman` (`id`, `Department`, `Employees`) VALUES
(1, 'Admin', 6),
(2, 'staff', 5),
(3, 'credit', 2),
(4, 'Manager', NULL),
(5, 'manageradmin', NULL),
(6, 'Venkat', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pages_designationmanager`
--

CREATE TABLE `pages_designationmanager` (
  `id` bigint(20) NOT NULL,
  `datesignup` datetime(6) NOT NULL,
  `Designation` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_designationmanager`
--

INSERT INTO `pages_designationmanager` (`id`, `datesignup`, `Designation`) VALUES
(1, '2023-05-30 15:38:36.278642', 'Super admin'),
(2, '2023-06-06 13:15:58.535451', 'admin'),
(3, '2023-06-06 13:36:15.318616', 'applicant manager'),
(4, '2023-06-06 13:49:15.816262', 'Admin manager'),
(5, '2023-06-06 13:50:11.481792', 'Credit manager'),
(6, '2023-06-07 01:04:41.192424', 'Accounts Manager');

-- --------------------------------------------------------

--
-- Table structure for table `pages_documenttemplate`
--

CREATE TABLE `pages_documenttemplate` (
  `id` bigint(20) NOT NULL,
  `file` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_emailtemplate`
--

CREATE TABLE `pages_emailtemplate` (
  `id` bigint(20) NOT NULL,
  `datesignup` datetime(6) NOT NULL,
  `mail_type` varchar(200) DEFAULT NULL,
  `trigger_point` varchar(200) DEFAULT NULL,
  `email_template` varchar(11000) DEFAULT NULL,
  `isactive` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_emailtemplate`
--

INSERT INTO `pages_emailtemplate` (`id`, `datesignup`, `mail_type`, `trigger_point`, `email_template`, `isactive`) VALUES
(1, '2023-03-02 06:01:07.292768', 'Loan declined', 'Declined', 'I regret to inform you that your loan application has been declined. Our team has carefully reviewed your application and unfortunately, we are unable to approve it at this time.\r\n\r\nWe understand that this news may be disappointing, and we apologize for any inconvenience this may have caused you. Our decision was based on a variety of factors, including your credit history, income, and other financial obligations. Please know that we take our responsibility to lend money seriously, and our decision was made after careful consideration of all the information provided in your application. \r\n\r\nWe encourage you to review your credit report and financial status, and to work towards improving your credit score before applying for any future loans. If you have any questions or concerns regarding our decision, please do not hesitate to reach out to us. We will be happy to provide you with any additional information or guidance that we can. \r\n\r\nThank you for considering our company for your financing needs.\r\n\r\nBest regards,\r\n\r\n[Name]\r\n\r\n[Company Name]', NULL),
(2, '2023-03-02 06:01:22.421762', 'Loan approved', 'Approved', '\r\nI am delighted to inform you that your loan application has been approved! We understand that obtaining a loan is an important decision, and we are thrilled that we can assist you in achieving your financial goals.\r\n\r\nOur team has reviewed your application thoroughly and determined that you meet all of the necessary requirements. You will receive the full amount requested in your application, with a repayment schedule and interest rate as per the terms and conditions of your loan agreement.\r\n\r\nWe are excited to help you move forward with your plans, and we are confident that our loan product will provide you with the financial support you need. Please keep in mind that our team is always available to assist you with any questions or concerns you may have about your loan.\r\n\r\nWe will be sending you an email with the details of your loan agreement, including the repayment schedule and interest rate. Please review it carefully and let us know if you have any questions.\r\n\r\nThank you for choosing our company for your financing needs. We appreciate your business and look forward to working with you.\r\n\r\nBest regards,\r\n\r\n[Name]\r\n\r\n[Company Name]', NULL),
(3, '2023-03-02 06:01:37.890764', 'Loan Processed', 'Processing', '\r\nI hope this email finds you well. I am writing to provide you with an update on the processing of your loan application. We are currently reviewing your application, and we appreciate your patience during this process.\r\n\r\nOur team is working diligently to ensure that all of the necessary information is gathered and verified to make an informed decision. We understand that obtaining a loan is an important decision, and we want to ensure that we are providing you with the best possible service.\r\n\r\nIf we need any further information or documentation from you, we will reach out to you directly. If you have any questions or concerns regarding your application, please do not hesitate to contact us. Our team is always available to assist you.\r\n\r\nThank you again for choosing our company for your financing needs. We appreciate your business and look forward to working with you.\r\n\r\nBest regards,\r\n\r\n[Name]\r\n\r\n[Company Name]', NULL),
(4, '2023-03-02 06:07:53.870017', 'Welcome kit', 'Registration', 'Thank you for choosing to join [Company Name]. We are thrilled to have you as a new member of our family.\r\n\r\nAs promised, we have prepared a Welcome Kit to help you get started with our services. It contains everything you need to know about your account, our products and services, and how to get in touch with us whenever you need assistance.\r\n\r\nYour Welcome Kit includes:\r\n\r\nAccount Information: Your account number, login details, and other important information about your account.\r\n\r\nProduct Information: Detailed information on the products and services we offer, including interest rates, terms and conditions, and repayment options.\r\n\r\nResources: Links to helpful resources, including FAQs, tutorials, and other educational materials to help you make the most of our services.\r\n\r\nContact Information: Our contact details and customer support information, so you can get in touch with us whenever you need assistance.\r\n\r\nWe encourage you to take some time to review your Welcome Kit and familiarize yourself with the resources we have provided. If you have any questions or need further assistance, please don\'t hesitate to reach out to our customer support team.\r\n\r\nThank you once again for choosing [Company Name]. We look forward to serving you and helping you achieve your financial goals!\r\n\r\nBest regards\r\n\r\n[Name]\r\n\r\n[Company Name] Team', NULL),
(7, '2023-06-09 20:56:29.161947', 'User message', 'Emailforuser', 'We have received your new application and kindly request your follow-up on it.', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pages_email_template`
--

CREATE TABLE `pages_email_template` (
  `id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_emi_processing_status`
--

CREATE TABLE `pages_emi_processing_status` (
  `id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_loan_application_status`
--

CREATE TABLE `pages_loan_application_status` (
  `id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_loan_defaulter_list`
--

CREATE TABLE `pages_loan_defaulter_list` (
  `id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_loan_status`
--

CREATE TABLE `pages_loan_status` (
  `id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_paymentmaster`
--

CREATE TABLE `pages_paymentmaster` (
  `id` bigint(20) NOT NULL,
  `customer_id` varchar(200) DEFAULT NULL,
  `customer_name` varchar(200) DEFAULT NULL,
  `customer_address` varchar(200) DEFAULT NULL,
  `customer_phno` varchar(200) DEFAULT NULL,
  `customer_email` varchar(200) DEFAULT NULL,
  `customer_loan_id` int(11) DEFAULT NULL,
  `total_amount_to_pay` decimal(20,2) DEFAULT NULL,
  `emi` int(11) DEFAULT NULL,
  `emi_paid_count` varchar(200) DEFAULT NULL,
  `date_of_receipt` date NOT NULL,
  `emi_due_date` date NOT NULL,
  `monthly_emi` decimal(20,2) DEFAULT NULL,
  `source` varchar(200) DEFAULT NULL,
  `cheque_no` int(11) DEFAULT NULL,
  `remittance_bank` varchar(200) DEFAULT NULL,
  `customer_panno` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_paymentmaster`
--

INSERT INTO `pages_paymentmaster` (`id`, `customer_id`, `customer_name`, `customer_address`, `customer_phno`, `customer_email`, `customer_loan_id`, `total_amount_to_pay`, `emi`, `emi_paid_count`, `date_of_receipt`, `emi_due_date`, `monthly_emi`, `source`, `cheque_no`, `remittance_bank`, `customer_panno`) VALUES
(2, 'C0002', 'Tanisha Kumari', 'HSR Layout', '7788959593', 'tanisha@gmail.com', 101, '11800.00', 3, '2/3', '2023-03-13', '2023-03-13', '3933.33', 'Bank transfer', 11223344, 'HDFC Bank', 'TGHTY1638Q');

-- --------------------------------------------------------

--
-- Table structure for table `pages_paymentslab`
--

CREATE TABLE `pages_paymentslab` (
  `id` bigint(20) NOT NULL,
  `monthly_slab` varchar(200) DEFAULT NULL,
  `max_disbursal_amount` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_paymentslab`
--

INSERT INTO `pages_paymentslab` (`id`, `monthly_slab`, `max_disbursal_amount`) VALUES
(1, 'INR 15,000 - INR 25,000', 'INR 20,000 - INR 25,000 '),
(2, 'INR 50,000 - INR 75,000', 'INR 50,000 - INR 60,000 '),
(3, 'INR 75,000 - INR 85,000', 'INR 65,000 - INR 75,000'),
(4, 'INR 90,000 - INR 1,00,000', 'INR 80,000 - INR 1,50,000');

-- --------------------------------------------------------

--
-- Table structure for table `pages_post`
--

CREATE TABLE `pages_post` (
  `id` bigint(20) NOT NULL,
  `title` varchar(250) NOT NULL,
  `type` varchar(50) NOT NULL,
  `description` longtext DEFAULT NULL,
  `file_path` varchar(100) DEFAULT NULL,
  `date_created` datetime(6) NOT NULL,
  `date_updated` datetime(6) NOT NULL,
  `access` int(11) NOT NULL,
  `download_count` int(11) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_post`
--

INSERT INTO `pages_post` (`id`, `title`, `type`, `description`, `file_path`, `date_created`, `date_updated`, `access`, `download_count`, `user_id`) VALUES
(1, 'Pan card', 'Pdf', 'Verification', 'NEWFOLDER/PAN_Card_demo.pdf', '2023-05-30 10:32:21.888985', '2023-05-30 10:32:21.899977', 1, 0, 1),
(2, 'Passport', 'Pdf', 'Verification', 'NEWFOLDER/International_Passport.pdf', '2023-05-30 10:33:17.251252', '2023-05-30 10:33:17.288229', 1, 0, 1),
(3, 'pancard', 'identity', 'verification', 'NEWFOLDER/Passport_MAN_icon.png', '2023-06-06 23:59:20.488739', '2023-06-06 23:59:20.507646', 1, 0, 8),
(4, 'ff', 'fff', 'fff', 'NEWFOLDER/PAN_Card_demo_rieGis4.pdf', '2023-06-13 18:38:56.471033', '2023-06-13 18:38:56.485024', 1, 0, 8);

-- --------------------------------------------------------

--
-- Table structure for table `pages_subadmin`
--

CREATE TABLE `pages_subadmin` (
  `id` bigint(20) NOT NULL,
  `Employee_name` varchar(200) DEFAULT NULL,
  `Phone_number` int(11) DEFAULT NULL,
  `Emergency_contact` int(11) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Department` varchar(200) DEFAULT NULL,
  `datesignup` datetime(6) NOT NULL,
  `Status` int(11) NOT NULL,
  `employee_id` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_subadmin`
--

INSERT INTO `pages_subadmin` (`id`, `Employee_name`, `Phone_number`, `Emergency_contact`, `Email`, `Department`, `datesignup`, `Status`, `employee_id`) VALUES
(6, 'venkat', 2147483647, 2147483647, 'venkat@gmail.com', 'Admin', '2023-06-07 12:56:41.510313', 1, NULL),
(7, 'test', 2147483647, 2147483647, 'detbjqp@kzccv.com', 'Admin', '2023-06-07 15:20:11.928482', 1, NULL),
(8, 'mano', 2147483647, 2147483647, '98033e2531@mymaily.lol', 'Admin', '2023-06-09 20:46:47.807798', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pages_subadminrights`
--

CREATE TABLE `pages_subadminrights` (
  `id` bigint(20) NOT NULL,
  `datesignup` datetime(6) NOT NULL,
  `Employee_name` varchar(200) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Department` varchar(200) DEFAULT NULL,
  `all_access` tinyint(1) NOT NULL,
  `all_access_read` tinyint(1) NOT NULL,
  `all_access_write` tinyint(1) NOT NULL,
  `all_access_access` tinyint(1) NOT NULL,
  `access_loan_detail` tinyint(1) NOT NULL,
  `access_loan_detail_read` tinyint(1) NOT NULL,
  `access_loan_detail_write` tinyint(1) NOT NULL,
  `access_loan_detail_access` tinyint(1) NOT NULL,
  `change_business_logic` tinyint(1) NOT NULL,
  `change_business_logic_read` tinyint(1) NOT NULL,
  `change_business_logic_write` tinyint(1) NOT NULL,
  `change_business_logic_access` tinyint(1) NOT NULL,
  `access_cibil` tinyint(1) NOT NULL,
  `access_cibil_read` tinyint(1) NOT NULL,
  `access_cibil_write` tinyint(1) NOT NULL,
  `access_cibil_access` tinyint(1) NOT NULL,
  `loan_status` tinyint(1) NOT NULL,
  `loan_status_read` tinyint(1) NOT NULL,
  `loan_status_write` tinyint(1) NOT NULL,
  `loan_status_access` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_user`
--

CREATE TABLE `pages_user` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(30) NOT NULL,
  `email` varchar(254) NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(30) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_credit` tinyint(1) NOT NULL,
  `profile_picture` varchar(100) DEFAULT NULL,
  `Emergency_contact` int(11) DEFAULT NULL,
  `Phone_number` int(11) DEFAULT NULL,
  `Department` varchar(15) DEFAULT NULL,
  `Designation` varchar(15) DEFAULT NULL,
  `employee_id` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_user`
--

INSERT INTO `pages_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `email`, `first_name`, `last_name`, `is_active`, `is_staff`, `is_credit`, `profile_picture`, `Emergency_contact`, `Phone_number`, `Department`, `Designation`, `employee_id`) VALUES
(1, 'pbkdf2_sha256$600000$so6X6vEkGCp37x3zLFJbSX$DHlDNPw/gKzZ1hLWYXDMsBdHL61hur/Ni5PzQLy2e8I=', '2023-05-30 16:37:00.486694', 1, 'admin', 'bikashdeb191@gmail.com', 'admin', 'admin', 1, 1, 1, '', NULL, NULL, NULL, NULL, NULL),
(2, 'pbkdf2_sha256$600000$QY98cnXjMohUVqI28RQryL$oynQlyRwuNstLxD5K0PjQN4YQxrp+uoCdl+5UXSEEc4=', NULL, 0, 'admin@gmail.com', 'admin@gmail.com', '', '', 0, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(4, 'pbkdf2_sha256$600000$7tFUAYIvPJxkLABlKWrrgG$0nU7xr0nKayxR/GV9d3Lo1VwbhzESQHZOmI+0fLUGPE=', NULL, 0, 'admin2@gmail.com', 'admin2@gmail.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(5, 'pbkdf2_sha256$600000$OywP2jaf5aLK2zoT30orgv$lclCVukFFYrF5PBYFsVDI5E5XZqieuSID8tk2F1VRK8=', NULL, 1, 'pudurvenkateswarlu@gmail.com', 'pudurvenkateswarlu@gmail.com', '', '', 0, 1, 1, '', NULL, NULL, NULL, NULL, NULL),
(7, 'pbkdf2_sha256$600000$rP9TiGhBBozpq7aF72luJL$rtJKl+qNJ6OQKsVYKwHBtG1Y0V9gOzNsmiWd172xYrg=', NULL, 0, 'bikashdeb.ds@gmail.com', 'bikashdeb.ds@gmail.com', '', '', 1, 1, 0, '', NULL, NULL, NULL, NULL, NULL),
(8, 'pbkdf2_sha256$600000$aM9OuvSnyMXRBFuvvKqMNe$91rFT0fqp1i+o1Zmjbe2movbP3cwal9BmNTIJaryj2s=', '2023-06-13 15:21:36.050423', 1, 'admin', 'admin3@gmail.com', 'admin', 'admin', 1, 1, 1, '', NULL, NULL, NULL, NULL, NULL),
(9, 'pbkdf2_sha256$600000$5K7PxQ6oiwb99GuqrFGvyg$5fGSpCSdnqx8aw9lnnPDNBux32NgsPl0ds5ajdmNlc8=', NULL, 0, 'manohar@gmail.com', 'manohar@gmail.com', '', '', 1, 1, 0, '', NULL, NULL, NULL, NULL, NULL),
(10, 'pbkdf2_sha256$600000$GOc5cEX8ij87K3d3jghejj$lzofOE1dlagtJN6SZT55kwX4YJu7jOuxEqe2dmQh6K0=', NULL, 1, 'rohit1997@gmail.com', 'rohit1997@gmail.com', '', '', 1, 1, 1, '', NULL, NULL, NULL, NULL, NULL),
(11, 'pbkdf2_sha256$600000$hfX9ihCbs4F9GfbkoU5Hg3$49q7diH8cxezLZxeXvAT3PP6SP5GLtpJJmyrOUmBaS0=', NULL, 0, 'sreekumar@gmail.com', 'sreekumar@gmail.com', '', '', 1, 0, 1, '', NULL, NULL, NULL, NULL, NULL),
(14, 'pbkdf2_sha256$600000$HUNas9Q5HQUs99GKVtJgoJ$mzK6dNZW/gWfa3glQBx+VxiOlZidc3tKJgbD1M09ifY=', NULL, 0, 'rabi@mailinator.com', 'rabi@mailinator.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(15, 'pbkdf2_sha256$600000$K4JWMGC5PtlS5lpK0HF8rh$ptOg4atc1v4dibNLLGZ8awz5QS3F7waMdfBWj4TOMnE=', NULL, 0, 'sigedo9728@vaband.com', 'sigedo9728@vaband.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(16, 'pbkdf2_sha256$600000$aKO48NtNm4iRLMw6c45J48$0xGgS26u6dI26SXbn5BHDSmCwcLy9EqZf+5hbTGO9WI=', NULL, 0, 'bikash.maa143@gmail.com', 'bikash.maa143@gmail.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(17, 'pbkdf2_sha256$600000$5NkMpTpXZBfRovOqyqNkbJ$74NvE3L0gcrY92x/+NzJCYoa++5HxpS1BpILapc3AQw=', '2023-06-07 12:09:42.698019', 0, 'bemagi5101@ratedane.com', 'bemagi5101@ratedane.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(18, 'pbkdf2_sha256$600000$GCgjOCFG5AkpIsxrb6kHMM$RS/FHPjjNM2H+7F56GpwBrLAdk2yNj9tChU9c3tUYlg=', '2023-06-07 12:11:45.894533', 0, 'rabidada@mailinator.com', 'rabidada@mailinator.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(19, 'pbkdf2_sha256$600000$ICTw1aCs5bObeY9lfywCHJ$+f0qS3sJXGKm2HOQR/TJG/HnQ4lrps6fOKAqHf6KMH0=', NULL, 0, 'venkat@gmail.com', 'venkat@gmail.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(20, '!nrtsqRWbEiiDEHRFI0HqjTQOUMzcCLwIYDqpT7ac', '2023-06-07 19:21:43.335867', 1, '', 'test1@gmail.com', 'test', 'test', 1, 1, 0, '', NULL, NULL, NULL, NULL, NULL),
(21, 'pbkdf2_sha256$600000$YBVUNihcrHp2L4cWnrvoHs$zKvTHTz0Az94zeuFVB2/giTyI98CLSd0rFZV3i1OZ7Y=', '2023-06-08 22:51:19.591433', 0, '', 'test2@gmail.com', 'test2', 'test2', 1, 1, 0, '', NULL, NULL, NULL, NULL, NULL),
(22, 'pbkdf2_sha256$600000$iZVTaiaPv47eqXJN8QeqQL$xpt0vCldPar3iTSuB0AoFMSAben8rFAM65O4xwsm+1o=', '2023-06-08 18:21:54.733572', 0, '', 'test3@gmail.com', 'credit', 'c', 1, 0, 1, '', NULL, NULL, NULL, NULL, NULL),
(23, 'pbkdf2_sha256$600000$aRwDWCYAkJt6qfFD30Whb5$dcvJz3CvzbVwHGFRfhuf8zCHG665qGjcHirjywr9bb4=', NULL, 0, 'detbjqp@kzccv.com', 'detbjqp@kzccv.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(24, 'pbkdf2_sha256$600000$oh2QJL6HzehfD7jTDBe2wF$WivYhMcGEDIqXMyxHc+pyLNMc58OEhzNO+g2AHWw3iM=', NULL, 0, 'venkat123@gmail.com', 'venkat123@gmail.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(25, 'pbkdf2_sha256$600000$yoegMo0Qm55PJ3Dm8OcnGE$Mlt2N0wuwTQU/sxf4Y9EuIlYKrCdzsnHqOBYGIWtY4o=', '2023-06-07 15:51:14.015094', 0, 'venkat@mailinator.com', 'venkat@mailinator.com', '', '', 1, 0, 0, '', NULL, NULL, NULL, NULL, NULL),
(26, 'pbkdf2_sha256$600000$LunQACrjGtuBDN6xoltrHm$mXR8UNOACiB6GyTbRr6TGIw2MK3/P/WtGiRHSAneDdU=', '2023-06-08 15:44:40.410529', 1, 'test', 'test4@gmail.com', 'test', 'test', 1, 1, 1, '', NULL, NULL, NULL, NULL, NULL),
(27, '!6Qf7CUJu0wdqJ0S3CacCkZjX6n0B1ZWZYtS2KFY4', '2023-06-08 20:41:35.433289', 1, 'bikash', 'bikash@gmail.com', 'bikash', 'deb', 1, 1, 1, '', NULL, NULL, NULL, NULL, NULL),
(28, '!eZn6umZ2a0nVZfBsNhS5j8ndqNuMkNdf7JHiRzGY', '2023-06-08 20:45:47.172911', 1, 'venkat', 'venkat2@gmail.com', 'p', 'l', 1, 1, 1, '', NULL, NULL, NULL, NULL, NULL),
(29, 'pbkdf2_sha256$600000$UgABXmhajxXb0aR72ObH2n$TgRR7SPqdfTtfZKv2qFli769CGNL/P53LlKkK5vp0f8=', '2023-06-09 20:47:31.434456', 1, '98033e2531@mymaily.lol', '98033e2531@mymaily.lol', 'den', 'den', 1, 1, 1, 'NEWFOLDER/2023060920515198033e2531mymailylol-496ccb5d-a21e-4b66-a9cc-d884c765cc29', 2147483647, 2147483647, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pages_usergroup`
--

CREATE TABLE `pages_usergroup` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `pages_userman`
--

CREATE TABLE `pages_userman` (
  `id` bigint(20) NOT NULL,
  `datesignup` datetime(6) NOT NULL,
  `Employee_name` varchar(200) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Phone_number` int(11) DEFAULT NULL,
  `Department` varchar(200) DEFAULT NULL,
  `Designation` varchar(200) DEFAULT NULL,
  `Status` int(11) NOT NULL,
  `isactive` int(11) DEFAULT NULL,
  `employee_id` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_userman`
--

INSERT INTO `pages_userman` (`id`, `datesignup`, `Employee_name`, `Email`, `Phone_number`, `Department`, `Designation`, `Status`, `isactive`, `employee_id`) VALUES
(1, '2023-05-29 16:17:24.949179', 'admin', 'admin@gmail.com', 2147483647, 'Admin', 'Super admin', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pages_user_groups`
--

CREATE TABLE `pages_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `pages_user_groups`
--

INSERT INTO `pages_user_groups` (`id`, `user_id`, `group_id`) VALUES
(1, 5, 1),
(2, 5, 2),
(3, 5, 3),
(4, 7, 2),
(5, 8, 1),
(6, 8, 2),
(7, 8, 3),
(8, 9, 2),
(9, 10, 1),
(10, 10, 2),
(11, 10, 3),
(12, 11, 3),
(13, 20, 1),
(14, 20, 2),
(15, 20, 3),
(20, 21, 2),
(21, 22, 3),
(17, 26, 1),
(18, 26, 2),
(19, 26, 3),
(22, 27, 1),
(23, 27, 2),
(24, 27, 3),
(25, 28, 1),
(26, 28, 2),
(27, 28, 3),
(28, 29, 1),
(29, 29, 2),
(30, 29, 3);

-- --------------------------------------------------------

--
-- Table structure for table `pages_user_user_permissions`
--

CREATE TABLE `pages_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `applicant_details_bankdetail`
--
ALTER TABLE `applicant_details_bankdetail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applicant_details_ba_customer_id_93a270d5_fk_applicant` (`customer_id`);

--
-- Indexes for table `applicant_details_employmentdetail`
--
ALTER TABLE `applicant_details_employmentdetail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applicant_details_em_customer_id_be462b51_fk_applicant` (`customer_id`);

--
-- Indexes for table `applicant_details_existingloandetails`
--
ALTER TABLE `applicant_details_existingloandetails`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applicant_details_ex_customer_id_3cd2ba20_fk_applicant` (`customer_id`);

--
-- Indexes for table `applicant_details_personaldetails`
--
ALTER TABLE `applicant_details_personaldetails`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `applicant_details_predictionai`
--
ALTER TABLE `applicant_details_predictionai`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applicant_details_pr_customer_id_883620c6_fk_applicant` (`customer_id`);

--
-- Indexes for table `applicant_document_upload`
--
ALTER TABLE `applicant_document_upload`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applicant_document_u_customer_id_2fc993bc_fk_applicant` (`customer_id`);

--
-- Indexes for table `authtoken_token`
--
ALTER TABLE `authtoken_token`
  ADD PRIMARY KEY (`key`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_pages_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `django_site`
--
ALTER TABLE `django_site`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_site_domain_a2e37b91_uniq` (`domain`);

--
-- Indexes for table `pages_add_department`
--
ALTER TABLE `pages_add_department`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `department_name` (`department_name`);

--
-- Indexes for table `pages_approval1`
--
ALTER TABLE `pages_approval1`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pages_approval1_customer_id_0d868b1a_fk_applicant` (`customer_id`);

--
-- Indexes for table `pages_business_logic`
--
ALTER TABLE `pages_business_logic`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_credit`
--
ALTER TABLE `pages_credit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pages_credit_customer_id_125f906f_fk_applicant` (`customer_id`);

--
-- Indexes for table `pages_creditmanager`
--
ALTER TABLE `pages_creditmanager`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_departmentman`
--
ALTER TABLE `pages_departmentman`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_designationmanager`
--
ALTER TABLE `pages_designationmanager`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_documenttemplate`
--
ALTER TABLE `pages_documenttemplate`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_emailtemplate`
--
ALTER TABLE `pages_emailtemplate`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_email_template`
--
ALTER TABLE `pages_email_template`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_emi_processing_status`
--
ALTER TABLE `pages_emi_processing_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_loan_application_status`
--
ALTER TABLE `pages_loan_application_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_loan_defaulter_list`
--
ALTER TABLE `pages_loan_defaulter_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_loan_status`
--
ALTER TABLE `pages_loan_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_paymentmaster`
--
ALTER TABLE `pages_paymentmaster`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_paymentslab`
--
ALTER TABLE `pages_paymentslab`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_post`
--
ALTER TABLE `pages_post`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pages_post_user_id_7502b583_fk_account_user_id` (`user_id`);

--
-- Indexes for table `pages_subadmin`
--
ALTER TABLE `pages_subadmin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_subadminrights`
--
ALTER TABLE `pages_subadminrights`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_user`
--
ALTER TABLE `pages_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pages_usergroup`
--
ALTER TABLE `pages_usergroup`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pages_usergroup_group_id_8086f9c1_fk_auth_group_id` (`group_id`),
  ADD KEY `pages_usergroup_user_id_58f73baa_fk_pages_user_id` (`user_id`);

--
-- Indexes for table `pages_userman`
--
ALTER TABLE `pages_userman`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages_user_groups`
--
ALTER TABLE `pages_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_user_groups_user_id_group_id_6b7f6af9_uniq` (`user_id`,`group_id`),
  ADD KEY `pages_user_groups_group_id_85978ba7_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `pages_user_user_permissions`
--
ALTER TABLE `pages_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_user_user_permissions_user_id_permission_id_13e8e4fb_uniq` (`user_id`,`permission_id`),
  ADD KEY `pages_user_user_perm_permission_id_30db2006_fk_auth_perm` (`permission_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `applicant_details_bankdetail`
--
ALTER TABLE `applicant_details_bankdetail`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `applicant_details_employmentdetail`
--
ALTER TABLE `applicant_details_employmentdetail`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `applicant_details_existingloandetails`
--
ALTER TABLE `applicant_details_existingloandetails`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `applicant_details_personaldetails`
--
ALTER TABLE `applicant_details_personaldetails`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `applicant_details_predictionai`
--
ALTER TABLE `applicant_details_predictionai`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `applicant_document_upload`
--
ALTER TABLE `applicant_document_upload`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40675;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `django_site`
--
ALTER TABLE `django_site`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pages_add_department`
--
ALTER TABLE `pages_add_department`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pages_approval1`
--
ALTER TABLE `pages_approval1`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pages_business_logic`
--
ALTER TABLE `pages_business_logic`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_credit`
--
ALTER TABLE `pages_credit`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `pages_creditmanager`
--
ALTER TABLE `pages_creditmanager`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_departmentman`
--
ALTER TABLE `pages_departmentman`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pages_designationmanager`
--
ALTER TABLE `pages_designationmanager`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pages_documenttemplate`
--
ALTER TABLE `pages_documenttemplate`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_emailtemplate`
--
ALTER TABLE `pages_emailtemplate`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pages_email_template`
--
ALTER TABLE `pages_email_template`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_emi_processing_status`
--
ALTER TABLE `pages_emi_processing_status`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_loan_application_status`
--
ALTER TABLE `pages_loan_application_status`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_loan_defaulter_list`
--
ALTER TABLE `pages_loan_defaulter_list`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_loan_status`
--
ALTER TABLE `pages_loan_status`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_paymentmaster`
--
ALTER TABLE `pages_paymentmaster`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `pages_paymentslab`
--
ALTER TABLE `pages_paymentslab`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pages_post`
--
ALTER TABLE `pages_post`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pages_subadmin`
--
ALTER TABLE `pages_subadmin`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pages_subadminrights`
--
ALTER TABLE `pages_subadminrights`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_user`
--
ALTER TABLE `pages_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `pages_usergroup`
--
ALTER TABLE `pages_usergroup`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages_userman`
--
ALTER TABLE `pages_userman`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `pages_user_groups`
--
ALTER TABLE `pages_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `pages_user_user_permissions`
--
ALTER TABLE `pages_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `applicant_details_bankdetail`
--
ALTER TABLE `applicant_details_bankdetail`
  ADD CONSTRAINT `applicant_details_ba_customer_id_93a270d5_fk_applicant` FOREIGN KEY (`customer_id`) REFERENCES `applicant_details_personaldetails` (`id`);

--
-- Constraints for table `applicant_details_employmentdetail`
--
ALTER TABLE `applicant_details_employmentdetail`
  ADD CONSTRAINT `applicant_details_em_customer_id_be462b51_fk_applicant` FOREIGN KEY (`customer_id`) REFERENCES `applicant_details_personaldetails` (`id`);

--
-- Constraints for table `applicant_details_existingloandetails`
--
ALTER TABLE `applicant_details_existingloandetails`
  ADD CONSTRAINT `applicant_details_ex_customer_id_3cd2ba20_fk_applicant` FOREIGN KEY (`customer_id`) REFERENCES `applicant_details_personaldetails` (`id`);

--
-- Constraints for table `applicant_details_predictionai`
--
ALTER TABLE `applicant_details_predictionai`
  ADD CONSTRAINT `applicant_details_pr_customer_id_883620c6_fk_applicant` FOREIGN KEY (`customer_id`) REFERENCES `applicant_details_personaldetails` (`id`);

--
-- Constraints for table `applicant_document_upload`
--
ALTER TABLE `applicant_document_upload`
  ADD CONSTRAINT `applicant_document_u_customer_id_2fc993bc_fk_applicant` FOREIGN KEY (`customer_id`) REFERENCES `applicant_details_personaldetails` (`id`);

--
-- Constraints for table `authtoken_token`
--
ALTER TABLE `authtoken_token`
  ADD CONSTRAINT `authtoken_token_user_id_35299eff_fk_pages_user_id` FOREIGN KEY (`user_id`) REFERENCES `pages_user` (`id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_pages_user_id` FOREIGN KEY (`user_id`) REFERENCES `pages_user` (`id`);

--
-- Constraints for table `pages_approval1`
--
ALTER TABLE `pages_approval1`
  ADD CONSTRAINT `pages_approval1_customer_id_0d868b1a_fk_applicant` FOREIGN KEY (`customer_id`) REFERENCES `applicant_details_personaldetails` (`id`);

--
-- Constraints for table `pages_credit`
--
ALTER TABLE `pages_credit`
  ADD CONSTRAINT `pages_credit_customer_id_125f906f_fk_applicant` FOREIGN KEY (`customer_id`) REFERENCES `applicant_details_personaldetails` (`id`);

--
-- Constraints for table `pages_usergroup`
--
ALTER TABLE `pages_usergroup`
  ADD CONSTRAINT `pages_usergroup_group_id_8086f9c1_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `pages_usergroup_user_id_58f73baa_fk_pages_user_id` FOREIGN KEY (`user_id`) REFERENCES `pages_user` (`id`);

--
-- Constraints for table `pages_user_groups`
--
ALTER TABLE `pages_user_groups`
  ADD CONSTRAINT `pages_user_groups_group_id_85978ba7_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `pages_user_groups_user_id_ebb51da1_fk_pages_user_id` FOREIGN KEY (`user_id`) REFERENCES `pages_user` (`id`);

--
-- Constraints for table `pages_user_user_permissions`
--
ALTER TABLE `pages_user_user_permissions`
  ADD CONSTRAINT `pages_user_user_perm_permission_id_30db2006_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `pages_user_user_permissions_user_id_d1acec27_fk_pages_user_id` FOREIGN KEY (`user_id`) REFERENCES `pages_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
