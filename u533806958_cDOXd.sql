-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Aug 18, 2026 at 09:46 AM
-- Server version: 11.8.8-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u533806958_cDOXd`
--

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_actions`
--

CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint(20) UNSIGNED NOT NULL,
  `hook` varchar(191) NOT NULL,
  `status` varchar(20) NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint(3) UNSIGNED NOT NULL DEFAULT 10,
  `args` varchar(191) DEFAULT NULL,
  `schedule` longtext DEFAULT NULL,
  `group_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `extended_args` varchar(8000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_actionscheduler_actions`
--

INSERT INTO `wp_actionscheduler_actions` (`action_id`, `hook`, `status`, `scheduled_date_gmt`, `scheduled_date_local`, `priority`, `args`, `schedule`, `group_id`, `attempts`, `last_attempt_gmt`, `last_attempt_local`, `claim_id`, `extended_args`) VALUES
(6, 'action_scheduler/migration_hook', 'complete', '2026-07-21 07:25:47', '2026-07-21 07:25:47', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1784618747;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1784618747;}', 1, 1, '2026-07-21 07:26:09', '2026-07-21 07:26:09', 4, NULL),
(7, 'hostinger-reach/jobs/cleanup_carts/start', 'complete', '2026-07-21 07:24:50', '2026-07-21 07:24:50', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1784618690;s:18:\"\0*\0first_timestamp\";i:1784618690;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1784618690;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 2, 1, '2026-07-21 07:25:01', '2026-07-21 07:25:01', 2, NULL),
(8, 'hostinger-reach/jobs/cleanup_carts/start', 'pending', '2026-07-22 07:25:01', '2026-07-22 07:25:01', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1784705101;s:18:\"\0*\0first_timestamp\";i:1784618690;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1784705101;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 2, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(9, 'action_scheduler_run_recurring_actions_schedule_hook', 'complete', '2026-07-21 07:25:15', '2026-07-21 07:25:15', 20, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1784618715;s:18:\"\0*\0first_timestamp\";i:1784618715;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1784618715;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 1, '2026-07-21 07:26:09', '2026-07-21 07:26:09', 4, NULL),
(10, 'action_scheduler_run_recurring_actions_schedule_hook', 'pending', '2026-07-22 07:26:09', '2026-07-22 07:26:09', 20, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1784705169;s:18:\"\0*\0first_timestamp\";i:1784618715;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1784705169;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(11, 'action_scheduler/migration_hook', 'pending', '2026-07-21 07:28:38', '2026-07-21 07:28:38', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1784618918;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1784618918;}', 1, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_claims`
--

CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint(20) UNSIGNED NOT NULL,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_groups`
--

CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_actionscheduler_groups`
--

INSERT INTO `wp_actionscheduler_groups` (`group_id`, `slug`) VALUES
(1, 'action-scheduler-migration'),
(2, 'hostinger-reach'),
(3, 'ActionScheduler');

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_logs`
--

CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint(20) UNSIGNED NOT NULL,
  `action_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_actionscheduler_logs`
--

INSERT INTO `wp_actionscheduler_logs` (`log_id`, `action_id`, `message`, `log_date_gmt`, `log_date_local`) VALUES
(1, 6, 'action created', '2026-07-21 07:24:47', '2026-07-21 07:24:47'),
(2, 7, 'action created', '2026-07-21 07:24:50', '2026-07-21 07:24:50'),
(3, 7, 'action started via Async Request', '2026-07-21 07:25:01', '2026-07-21 07:25:01'),
(4, 7, 'action complete via Async Request', '2026-07-21 07:25:01', '2026-07-21 07:25:01'),
(5, 8, 'action created', '2026-07-21 07:25:01', '2026-07-21 07:25:01'),
(6, 9, 'action created', '2026-07-21 07:25:15', '2026-07-21 07:25:15'),
(7, 6, 'action started via WP Cron', '2026-07-21 07:26:09', '2026-07-21 07:26:09'),
(8, 6, 'action complete via WP Cron', '2026-07-21 07:26:09', '2026-07-21 07:26:09'),
(9, 9, 'action started via WP Cron', '2026-07-21 07:26:09', '2026-07-21 07:26:09'),
(10, 9, 'action complete via WP Cron', '2026-07-21 07:26:09', '2026-07-21 07:26:09'),
(11, 10, 'action created', '2026-07-21 07:26:09', '2026-07-21 07:26:09'),
(12, 11, 'action created', '2026-07-21 07:27:38', '2026-07-21 07:27:38');

-- --------------------------------------------------------

--
-- Table structure for table `wp_commentmeta`
--

CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `comment_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_comments`
--

CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) UNSIGNED NOT NULL,
  `comment_post_ID` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_comments`
--

INSERT INTO `wp_comments` (`comment_ID`, `comment_post_ID`, `comment_author`, `comment_author_email`, `comment_author_url`, `comment_author_IP`, `comment_date`, `comment_date_gmt`, `comment_content`, `comment_karma`, `comment_approved`, `comment_agent`, `comment_type`, `comment_parent`, `user_id`) VALUES
(1, 1, 'A WordPress Commenter', 'wapuu@wordpress.example', 'https://wordpress.org/', '', '2026-07-21 07:24:37', '2026-07-21 07:24:37', 'Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://gravatar.com/\">Gravatar</a>.', 0, '1', '', 'comment', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_hostinger_reach_carts`
--

CREATE TABLE `wp_hostinger_reach_carts` (
  `hash` varchar(100) NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_email` varchar(100) DEFAULT NULL,
  `items` longtext NOT NULL,
  `totals` text NOT NULL,
  `currency` varchar(3) NOT NULL,
  `status` varchar(100) NOT NULL,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_hostinger_reach_contact_lists`
--

CREATE TABLE `wp_hostinger_reach_contact_lists` (
  `id` mediumint(9) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_hostinger_reach_forms`
--

CREATE TABLE `wp_hostinger_reach_forms` (
  `id` mediumint(9) NOT NULL,
  `form_id` varchar(255) NOT NULL,
  `form_title` varchar(255) DEFAULT NULL,
  `post_id` int(11) DEFAULT NULL,
  `contact_list_id` int(11) DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `submissions` int(10) UNSIGNED DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_links`
--

CREATE TABLE `wp_links` (
  `link_id` bigint(20) UNSIGNED NOT NULL,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_litespeed_url`
--

CREATE TABLE `wp_litespeed_url` (
  `id` bigint(20) NOT NULL,
  `url` varchar(500) NOT NULL,
  `cache_tags` varchar(1000) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_litespeed_url_file`
--

CREATE TABLE `wp_litespeed_url_file` (
  `id` bigint(20) NOT NULL,
  `url_id` bigint(20) NOT NULL,
  `vary` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'md5 of final vary',
  `filename` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'md5 of file content',
  `type` tinyint(4) NOT NULL COMMENT 'css=1,js=2,ccss=3,ucss=4',
  `mobile` tinyint(4) NOT NULL COMMENT 'mobile=1',
  `webp` tinyint(4) NOT NULL COMMENT 'webp=1',
  `expired` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_options`
--

CREATE TABLE `wp_options` (
  `option_id` bigint(20) UNSIGNED NOT NULL,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_options`
--

INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(1, 'cron', 'a:12:{i:1787045996;a:1:{s:19:\"litespeed_task_lqip\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:16:\"litespeed_filter\";s:4:\"args\";a:0:{}s:8:\"interval\";i:900;}}}i:1787048677;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1787081100;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1787084677;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1787086477;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1787088277;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1787124277;a:2:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1787124315;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1787125401;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1787642682;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1787642700;a:1:{s:24:\"run_weekly_partner_astra\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}', 'on'),
(2, 'siteurl', 'https://imove360.triviio.com', 'on'),
(3, 'home', 'https://imove360.triviio.com', 'on'),
(4, 'blogname', 'imove360', 'on'),
(5, 'blogdescription', '', 'on'),
(6, 'users_can_register', '0', 'on'),
(7, 'admin_email', 'tirthabig0@gmail.com', 'on'),
(8, 'start_of_week', '1', 'on'),
(9, 'use_balanceTags', '0', 'on'),
(10, 'use_smilies', '1', 'on'),
(11, 'require_name_email', '1', 'on'),
(12, 'comments_notify', '1', 'on'),
(13, 'posts_per_rss', '10', 'on'),
(14, 'rss_use_excerpt', '0', 'on'),
(15, 'mailserver_url', 'mail.example.com', 'on'),
(16, 'mailserver_login', 'login@example.com', 'on'),
(17, 'mailserver_pass', '', 'on'),
(18, 'mailserver_port', '110', 'on'),
(19, 'default_category', '1', 'on'),
(20, 'default_comment_status', 'open', 'on'),
(21, 'default_ping_status', 'open', 'on'),
(22, 'default_pingback_flag', '1', 'on'),
(23, 'posts_per_page', '10', 'on'),
(24, 'date_format', 'F j, Y', 'on'),
(25, 'time_format', 'g:i a', 'on'),
(26, 'links_updated_date_format', 'F j, Y g:i a', 'on'),
(27, 'comment_moderation', '0', 'on'),
(28, 'moderation_notify', '1', 'on'),
(29, 'permalink_structure', '/%postname%/', 'on'),
(30, 'rewrite_rules', 'a:231:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:35:\"feature/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"feature/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"feature/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"feature/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"feature/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"feature/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"feature/([^/]+)/embed/?$\";s:46:\"index.php?imove_feature=$matches[1]&embed=true\";s:28:\"feature/([^/]+)/trackback/?$\";s:40:\"index.php?imove_feature=$matches[1]&tb=1\";s:36:\"feature/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?imove_feature=$matches[1]&paged=$matches[2]\";s:43:\"feature/([^/]+)/comment-page-([0-9]{1,})/?$\";s:53:\"index.php?imove_feature=$matches[1]&cpage=$matches[2]\";s:32:\"feature/([^/]+)(?:/([0-9]+))?/?$\";s:52:\"index.php?imove_feature=$matches[1]&page=$matches[2]\";s:24:\"feature/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"feature/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"feature/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"feature/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"feature/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"feature/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:32:\"plan/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:42:\"plan/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:62:\"plan/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"plan/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"plan/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:38:\"plan/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:21:\"plan/([^/]+)/embed/?$\";s:43:\"index.php?imove_plan=$matches[1]&embed=true\";s:25:\"plan/([^/]+)/trackback/?$\";s:37:\"index.php?imove_plan=$matches[1]&tb=1\";s:33:\"plan/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?imove_plan=$matches[1]&paged=$matches[2]\";s:40:\"plan/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?imove_plan=$matches[1]&cpage=$matches[2]\";s:29:\"plan/([^/]+)(?:/([0-9]+))?/?$\";s:49:\"index.php?imove_plan=$matches[1]&page=$matches[2]\";s:21:\"plan/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:31:\"plan/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:51:\"plan/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"plan/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"plan/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:27:\"plan/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:39:\"testimonial/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:49:\"testimonial/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:69:\"testimonial/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:64:\"testimonial/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:64:\"testimonial/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:45:\"testimonial/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:28:\"testimonial/([^/]+)/embed/?$\";s:50:\"index.php?imove_testimonial=$matches[1]&embed=true\";s:32:\"testimonial/([^/]+)/trackback/?$\";s:44:\"index.php?imove_testimonial=$matches[1]&tb=1\";s:40:\"testimonial/([^/]+)/page/?([0-9]{1,})/?$\";s:57:\"index.php?imove_testimonial=$matches[1]&paged=$matches[2]\";s:47:\"testimonial/([^/]+)/comment-page-([0-9]{1,})/?$\";s:57:\"index.php?imove_testimonial=$matches[1]&cpage=$matches[2]\";s:36:\"testimonial/([^/]+)(?:/([0-9]+))?/?$\";s:56:\"index.php?imove_testimonial=$matches[1]&page=$matches[2]\";s:28:\"testimonial/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:38:\"testimonial/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:58:\"testimonial/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:53:\"testimonial/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:53:\"testimonial/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:34:\"testimonial/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:31:\"faq/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:41:\"faq/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:61:\"faq/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:56:\"faq/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:56:\"faq/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:37:\"faq/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:20:\"faq/([^/]+)/embed/?$\";s:42:\"index.php?imove_faq=$matches[1]&embed=true\";s:24:\"faq/([^/]+)/trackback/?$\";s:36:\"index.php?imove_faq=$matches[1]&tb=1\";s:32:\"faq/([^/]+)/page/?([0-9]{1,})/?$\";s:49:\"index.php?imove_faq=$matches[1]&paged=$matches[2]\";s:39:\"faq/([^/]+)/comment-page-([0-9]{1,})/?$\";s:49:\"index.php?imove_faq=$matches[1]&cpage=$matches[2]\";s:28:\"faq/([^/]+)(?:/([0-9]+))?/?$\";s:48:\"index.php?imove_faq=$matches[1]&page=$matches[2]\";s:20:\"faq/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:30:\"faq/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:50:\"faq/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:45:\"faq/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:45:\"faq/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:26:\"faq/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:32:\"step/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:42:\"step/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:62:\"step/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"step/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"step/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:38:\"step/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:21:\"step/([^/]+)/embed/?$\";s:43:\"index.php?imove_step=$matches[1]&embed=true\";s:25:\"step/([^/]+)/trackback/?$\";s:37:\"index.php?imove_step=$matches[1]&tb=1\";s:33:\"step/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?imove_step=$matches[1]&paged=$matches[2]\";s:40:\"step/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?imove_step=$matches[1]&cpage=$matches[2]\";s:29:\"step/([^/]+)(?:/([0-9]+))?/?$\";s:49:\"index.php?imove_step=$matches[1]&page=$matches[2]\";s:21:\"step/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:31:\"step/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:51:\"step/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"step/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"step/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:27:\"step/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:35:\"partner/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"partner/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"partner/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"partner/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"partner/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"partner/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"partner/([^/]+)/embed/?$\";s:46:\"index.php?imove_partner=$matches[1]&embed=true\";s:28:\"partner/([^/]+)/trackback/?$\";s:40:\"index.php?imove_partner=$matches[1]&tb=1\";s:36:\"partner/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?imove_partner=$matches[1]&paged=$matches[2]\";s:43:\"partner/([^/]+)/comment-page-([0-9]{1,})/?$\";s:53:\"index.php?imove_partner=$matches[1]&cpage=$matches[2]\";s:32:\"partner/([^/]+)(?:/([0-9]+))?/?$\";s:52:\"index.php?imove_partner=$matches[1]&page=$matches[2]\";s:24:\"partner/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"partner/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"partner/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"partner/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"partner/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"partner/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:32:\"team/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:42:\"team/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:62:\"team/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"team/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:57:\"team/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:38:\"team/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:21:\"team/([^/]+)/embed/?$\";s:43:\"index.php?imove_team=$matches[1]&embed=true\";s:25:\"team/([^/]+)/trackback/?$\";s:37:\"index.php?imove_team=$matches[1]&tb=1\";s:33:\"team/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?imove_team=$matches[1]&paged=$matches[2]\";s:40:\"team/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?imove_team=$matches[1]&cpage=$matches[2]\";s:29:\"team/([^/]+)(?:/([0-9]+))?/?$\";s:49:\"index.php?imove_team=$matches[1]&page=$matches[2]\";s:21:\"team/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:31:\"team/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:51:\"team/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"team/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:46:\"team/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:27:\"team/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:41:\"imove_enquiry/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:51:\"imove_enquiry/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:71:\"imove_enquiry/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"imove_enquiry/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:66:\"imove_enquiry/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:47:\"imove_enquiry/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:30:\"imove_enquiry/([^/]+)/embed/?$\";s:46:\"index.php?imove_enquiry=$matches[1]&embed=true\";s:34:\"imove_enquiry/([^/]+)/trackback/?$\";s:40:\"index.php?imove_enquiry=$matches[1]&tb=1\";s:42:\"imove_enquiry/([^/]+)/page/?([0-9]{1,})/?$\";s:53:\"index.php?imove_enquiry=$matches[1]&paged=$matches[2]\";s:49:\"imove_enquiry/([^/]+)/comment-page-([0-9]{1,})/?$\";s:53:\"index.php?imove_enquiry=$matches[1]&cpage=$matches[2]\";s:38:\"imove_enquiry/([^/]+)(?:/([0-9]+))?/?$\";s:52:\"index.php?imove_enquiry=$matches[1]&page=$matches[2]\";s:30:\"imove_enquiry/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:40:\"imove_enquiry/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:60:\"imove_enquiry/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:55:\"imove_enquiry/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:55:\"imove_enquiry/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:36:\"imove_enquiry/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:38:\"index.php?&page_id=6&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}', 'on'),
(31, 'hack_file', '0', 'on'),
(32, 'blog_charset', 'UTF-8', 'on'),
(33, 'moderation_keys', '', 'off'),
(34, 'active_plugins', 'a:1:{i:3;s:35:\"litespeed-cache/litespeed-cache.php\";}', 'on'),
(35, 'category_base', '', 'on'),
(36, 'ping_sites', 'https://rpc.pingomatic.com/', 'on'),
(37, 'comment_max_links', '2', 'on'),
(38, 'gmt_offset', '0', 'on'),
(39, 'default_email_category', '1', 'on'),
(40, 'recently_edited', 'a:5:{i:0;s:98:\"/home/u533806958/domains/imove360.triviio.com/public_html/wp-content/themes/imove360/page-home.php\";i:2;s:105:\"/home/u533806958/domains/imove360.triviio.com/public_html/wp-content/themes/imove360/assets/css/style.css\";i:3;s:94:\"/home/u533806958/domains/imove360.triviio.com/public_html/wp-content/themes/imove360/style.css\";i:4;s:95:\"/home/u533806958/domains/imove360.triviio.com/public_html/wp-content/themes/imove360/header.php\";i:5;s:94:\"/home/u533806958/domains/imove360.triviio.com/public_html/wp-content/themes/imove360/index.php\";}', 'off'),
(41, 'template', 'imove360', 'on'),
(42, 'stylesheet', 'imove360', 'on'),
(43, 'comment_registration', '0', 'on'),
(44, 'html_type', 'text/html', 'on'),
(45, 'use_trackback', '0', 'on'),
(46, 'default_role', 'subscriber', 'on'),
(47, 'db_version', '61833', 'on'),
(48, 'uploads_use_yearmonth_folders', '1', 'on'),
(49, 'upload_path', '', 'on'),
(50, 'blog_public', '1', 'on'),
(51, 'default_link_category', '2', 'on'),
(52, 'show_on_front', 'page', 'on'),
(53, 'tag_base', '', 'on'),
(54, 'show_avatars', '1', 'on'),
(55, 'avatar_rating', 'G', 'on'),
(56, 'upload_url_path', '', 'on'),
(57, 'thumbnail_size_w', '150', 'on'),
(58, 'thumbnail_size_h', '150', 'on'),
(59, 'thumbnail_crop', '1', 'on'),
(60, 'medium_size_w', '300', 'on'),
(61, 'medium_size_h', '300', 'on'),
(62, 'avatar_default', 'mystery', 'on'),
(63, 'large_size_w', '1024', 'on'),
(64, 'large_size_h', '1024', 'on'),
(65, 'image_default_link_type', 'none', 'on'),
(66, 'image_default_size', '', 'on'),
(67, 'image_default_align', '', 'on'),
(68, 'close_comments_for_old_posts', '0', 'on'),
(69, 'close_comments_days_old', '14', 'on'),
(70, 'thread_comments', '1', 'on'),
(71, 'thread_comments_depth', '5', 'on'),
(72, 'page_comments', '0', 'on'),
(73, 'comments_per_page', '50', 'on'),
(74, 'default_comments_page', 'newest', 'on'),
(75, 'comment_order', 'asc', 'on'),
(76, 'sticky_posts', 'a:0:{}', 'on'),
(77, 'widget_categories', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(78, 'widget_text', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(79, 'widget_rss', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(80, 'uninstall_plugins', 'a:1:{s:35:\"litespeed-cache/litespeed-cache.php\";s:47:\"LiteSpeed\\Activation::uninstall_litespeed_cache\";}', 'off'),
(81, 'timezone_string', '', 'on'),
(82, 'page_for_posts', '11', 'on'),
(83, 'page_on_front', '6', 'on'),
(84, 'default_post_format', '0', 'on'),
(85, 'link_manager_enabled', '0', 'on'),
(86, 'finished_splitting_shared_terms', '1', 'on'),
(87, 'site_icon', '0', 'on'),
(88, 'medium_large_size_w', '768', 'on'),
(89, 'medium_large_size_h', '0', 'on'),
(90, 'wp_page_for_privacy_policy', '3', 'on'),
(91, 'show_comments_cookies_opt_in', '1', 'on'),
(92, 'admin_email_lifespan', '1800170677', 'on'),
(93, 'disallowed_keys', '', 'off'),
(94, 'comment_previously_approved', '1', 'on'),
(95, 'auto_plugin_theme_update_emails', 'a:0:{}', 'off'),
(96, 'auto_update_core_dev', 'enabled', 'on'),
(97, 'auto_update_core_minor', 'enabled', 'on'),
(98, 'auto_update_core_major', 'enabled', 'on'),
(99, 'wp_force_deactivated_plugins', 'a:0:{}', 'on'),
(100, 'wp_attachment_pages_enabled', '0', 'on'),
(101, 'wp_notes_notify', '1', 'on'),
(102, 'initial_db_version', '61833', 'on'),
(103, 'wp_user_roles', 'a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}', 'on'),
(104, 'fresh_site', '0', 'off'),
(105, 'user_count', '1', 'off'),
(106, 'widget_block', 'a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}', 'auto'),
(107, 'sidebars_widgets', 'a:3:{s:19:\"wp_inactive_widgets\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}s:12:\"blog-sidebar\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:13:\"array_version\";i:3;}', 'auto'),
(108, 'widget_pages', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(109, 'widget_calendar', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(110, 'widget_archives', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(111, 'widget_media_audio', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(112, 'widget_media_image', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(113, 'widget_media_gallery', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(114, 'widget_media_video', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(115, 'widget_meta', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(116, 'widget_search', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(117, 'widget_recent-posts', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(118, 'widget_recent-comments', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(119, 'widget_tag_cloud', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(120, 'widget_nav_menu', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(121, 'widget_custom_html', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(125, 'theme_mods_twentytwentyfive', 'a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1784619388;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}', 'off'),
(128, 'recovery_keys', 'a:0:{}', 'off'),
(136, 'optin_monster_api_activation_redirect_disabled', 'true', 'auto'),
(137, 'wpforms_activation_redirect', 'true', 'auto'),
(138, 'aioseo_activation_redirect', 'false', 'auto'),
(139, 'hts_new_installation', 'new', 'auto'),
(142, 'external_updates-hostinger-easy-onboarding', 'O:8:\"stdClass\":5:{s:9:\"lastCheck\";i:1784618685;s:14:\"checkedVersion\";s:6:\"2.1.31\";s:6:\"update\";O:8:\"stdClass\":12:{s:4:\"slug\";s:25:\"hostinger-easy-onboarding\";s:7:\"version\";s:6:\"2.1.31\";s:12:\"download_url\";s:88:\"http://wp-update.hostinger.io/?action=download&slug=hostinger-easy-onboarding&ver=2.1.31\";s:12:\"translations\";a:0:{}s:2:\"id\";i:0;s:8:\"homepage\";s:21:\"https://hostinger.com\";s:6:\"tested\";s:5:\"7.0.2\";s:12:\"requires_php\";s:3:\"8.0\";s:14:\"upgrade_notice\";N;s:5:\"icons\";a:0:{}s:8:\"filename\";s:55:\"hostinger-easy-onboarding/hostinger-easy-onboarding.php\";s:10:\"autoupdate\";b:0;}s:11:\"updateClass\";s:50:\"YahnisElsts\\PluginUpdateChecker\\v5p7\\Plugin\\Update\";s:15:\"updateBaseClass\";s:13:\"Plugin\\Update\";}', 'off'),
(143, 'hostinger_show_onboarding', '1', 'auto'),
(147, 'action_scheduler_hybrid_store_demarkation', '5', 'auto'),
(148, 'schema-ActionScheduler_StoreSchema', '8.0.1784618687', 'auto'),
(149, 'schema-ActionScheduler_LoggerSchema', '3.0.1784618687', 'auto'),
(152, 'hostinger_tools', 'a:8:{s:16:\"maintenance_mode\";b:0;s:11:\"bypass_code\";s:16:\"CvUsihVhZCoDadSP\";s:15:\"disable_xml_rpc\";b:0;s:11:\"force_https\";b:0;s:9:\"force_www\";b:0;s:31:\"disable_authentication_password\";b:0;s:15:\"enable_llms_txt\";b:0;s:9:\"optin_mcp\";b:0;}', 'off'),
(156, 'hostinger-reach-db-version', '1.2.1', 'off'),
(157, 'hostinger_appearance', 'none', 'off'),
(159, 'litespeed.conf._version', '7.8.1', 'auto'),
(160, 'litespeed.conf.hash', 'z6Gv4ovkRNTWZS7ejGXHwQvcxHAByq0T', 'auto'),
(161, 'litespeed.conf.api_key', '', 'auto'),
(162, 'litespeed.conf.auto_upgrade', '', 'auto'),
(163, 'litespeed.conf.server_ip', '', 'auto'),
(164, 'litespeed.conf.guest', '', 'auto'),
(165, 'litespeed.conf.guest_optm', '', 'auto'),
(166, 'litespeed.conf.news', '1', 'auto'),
(167, 'litespeed.conf.cache', '1', 'auto'),
(168, 'litespeed.conf.cache-priv', '1', 'auto'),
(169, 'litespeed.conf.cache-commenter', '1', 'auto'),
(170, 'litespeed.conf.cache-rest', '1', 'auto'),
(171, 'litespeed.conf.cache-page_login', '1', 'auto'),
(172, 'litespeed.conf.cache-mobile', '', 'auto'),
(173, 'litespeed.conf.cache-mobile_rules', '[\"Mobile\",\"Android\",\"Silk\\/\",\"Kindle\",\"BlackBerry\",\"Opera Mini\",\"Opera Mobi\"]', 'auto'),
(174, 'litespeed.conf.cache-browser', '', 'auto'),
(175, 'litespeed.conf.cache-exc_useragents', '[]', 'auto'),
(176, 'litespeed.conf.cache-exc_cookies', '[]', 'auto'),
(177, 'litespeed.conf.cache-exc_qs', '[]', 'auto'),
(178, 'litespeed.conf.cache-exc_cat', '[]', 'auto'),
(179, 'litespeed.conf.cache-exc_tag', '[]', 'auto'),
(180, 'litespeed.conf.cache-force_uri', '[]', 'auto'),
(181, 'litespeed.conf.cache-force_pub_uri', '[]', 'auto'),
(182, 'litespeed.conf.cache-priv_uri', '[]', 'auto'),
(183, 'litespeed.conf.cache-exc', '[]', 'auto'),
(184, 'litespeed.conf.cache-exc_roles', '[]', 'auto'),
(185, 'litespeed.conf.cache-drop_qs', '[\"fbclid\",\"gclid\",\"utm*\",\"_ga\"]', 'auto'),
(186, 'litespeed.conf.cache-ttl_pub', '604800', 'auto'),
(187, 'litespeed.conf.cache-ttl_priv', '1800', 'auto'),
(188, 'litespeed.conf.cache-ttl_frontpage', '604800', 'auto'),
(189, 'litespeed.conf.cache-ttl_feed', '604800', 'auto'),
(190, 'litespeed.conf.cache-ttl_rest', '604800', 'auto'),
(191, 'litespeed.conf.cache-ttl_browser', '31557600', 'auto'),
(192, 'litespeed.conf.cache-ttl_status', '[\"404 3600\",\"500 600\"]', 'auto'),
(193, 'litespeed.conf.cache-login_cookie', '', 'auto'),
(194, 'litespeed.conf.cache-ajax_ttl', '[]', 'auto'),
(195, 'litespeed.conf.cache-vary_cookies', '[]', 'auto'),
(196, 'litespeed.conf.cache-vary_group', '[]', 'auto'),
(197, 'litespeed.conf.purge-upgrade', '', 'auto'),
(198, 'litespeed.conf.purge-stale', '', 'auto'),
(199, 'litespeed.conf.purge-post_all', '', 'auto'),
(200, 'litespeed.conf.purge-post_f', '1', 'auto'),
(201, 'litespeed.conf.purge-post_h', '1', 'auto'),
(202, 'litespeed.conf.purge-post_p', '1', 'auto'),
(203, 'litespeed.conf.purge-post_pwrp', '1', 'auto'),
(204, 'litespeed.conf.purge-post_a', '1', 'auto'),
(205, 'litespeed.conf.purge-post_y', '', 'auto'),
(206, 'litespeed.conf.purge-post_m', '1', 'auto'),
(207, 'litespeed.conf.purge-post_d', '', 'auto'),
(208, 'litespeed.conf.purge-post_t', '1', 'auto'),
(209, 'litespeed.conf.purge-post_pt', '1', 'auto'),
(210, 'litespeed.conf.purge-timed_urls', '[]', 'auto'),
(211, 'litespeed.conf.purge-timed_urls_time', '', 'auto'),
(212, 'litespeed.conf.purge-hook_all', '[\"switch_theme\",\"wp_create_nav_menu\",\"wp_update_nav_menu\",\"wp_delete_nav_menu\",\"create_term\",\"edit_terms\",\"delete_term\",\"add_link\",\"edit_link\",\"delete_link\"]', 'auto'),
(213, 'litespeed.conf.esi', '', 'auto'),
(214, 'litespeed.conf.esi-cache_admbar', '1', 'auto'),
(215, 'litespeed.conf.esi-cache_commform', '1', 'auto'),
(216, 'litespeed.conf.esi-nonce', '[\"stats_nonce\",\"subscribe_nonce\"]', 'auto'),
(217, 'litespeed.conf.util-instant_click', '', 'auto'),
(218, 'litespeed.conf.util-no_https_vary', '', 'auto'),
(219, 'litespeed.conf.debug-disable_all', '', 'auto'),
(220, 'litespeed.conf.debug', '0', 'auto'),
(221, 'litespeed.conf.debug-ips', '[\"127.0.0.1\"]', 'auto'),
(222, 'litespeed.conf.debug-level', '', 'auto'),
(223, 'litespeed.conf.debug-filesize', '3', 'auto'),
(224, 'litespeed.conf.debug-collapse_qs', '', 'auto'),
(225, 'litespeed.conf.debug-inc', '[]', 'auto'),
(226, 'litespeed.conf.debug-exc', '[]', 'auto'),
(227, 'litespeed.conf.debug-exc_strings', '[]', 'auto'),
(228, 'litespeed.conf.db_optm-revisions_max', '0', 'auto'),
(229, 'litespeed.conf.db_optm-revisions_age', '0', 'auto'),
(230, 'litespeed.conf.optm-css_min', '', 'auto'),
(231, 'litespeed.conf.optm-css_comb', '', 'auto'),
(232, 'litespeed.conf.optm-css_comb_ext_inl', '1', 'auto'),
(233, 'litespeed.conf.optm-ucss', '', 'auto'),
(234, 'litespeed.conf.optm-ucss_inline', '', 'auto'),
(235, 'litespeed.conf.optm-ucss_whitelist', '[]', 'auto'),
(236, 'litespeed.conf.optm-ucss_file_exc_inline', '[]', 'auto'),
(237, 'litespeed.conf.optm-ucss_exc', '[]', 'auto'),
(238, 'litespeed.conf.optm-css_exc', '[]', 'auto'),
(239, 'litespeed.conf.optm-js_min', '', 'auto'),
(240, 'litespeed.conf.optm-js_comb', '', 'auto'),
(241, 'litespeed.conf.optm-js_comb_ext_inl', '1', 'auto'),
(242, 'litespeed.conf.optm-js_delay_inc', '[]', 'auto'),
(243, 'litespeed.conf.optm-js_exc', '[\"jquery.js\",\"jquery.min.js\"]', 'auto'),
(244, 'litespeed.conf.optm-html_min', '', 'auto'),
(245, 'litespeed.conf.optm-html_lazy', '[]', 'auto'),
(246, 'litespeed.conf.optm-html_skip_comment', '[]', 'auto'),
(247, 'litespeed.conf.optm-qs_rm', '', 'auto'),
(248, 'litespeed.conf.optm-ggfonts_rm', '', 'auto'),
(249, 'litespeed.conf.optm-css_async', '', 'auto'),
(250, 'litespeed.conf.optm-ccss_per_url', '', 'auto'),
(251, 'litespeed.conf.optm-ccss_sep_posttype', '[\"page\"]', 'auto'),
(252, 'litespeed.conf.optm-ccss_sep_uri', '[]', 'auto'),
(253, 'litespeed.conf.optm-ccss_whitelist', '[]', 'auto'),
(254, 'litespeed.conf.optm-css_async_inline', '1', 'auto'),
(255, 'litespeed.conf.optm-css_font_display', '', 'auto'),
(256, 'litespeed.conf.optm-js_defer', '0', 'auto'),
(257, 'litespeed.conf.optm-emoji_rm', '', 'auto'),
(258, 'litespeed.conf.optm-noscript_rm', '', 'auto'),
(259, 'litespeed.conf.optm-ggfonts_async', '', 'auto'),
(260, 'litespeed.conf.optm-exc_roles', '[]', 'auto'),
(261, 'litespeed.conf.optm-ccss_con', '', 'auto'),
(262, 'litespeed.conf.optm-js_defer_exc', '[\"jquery.js\",\"jquery.min.js\",\"gtm.js\",\"analytics.js\"]', 'auto'),
(263, 'litespeed.conf.optm-gm_js_exc', '[]', 'auto'),
(264, 'litespeed.conf.optm-dns_prefetch', '[]', 'auto'),
(265, 'litespeed.conf.optm-dns_prefetch_ctrl', '', 'auto'),
(266, 'litespeed.conf.optm-dns_preconnect', '[]', 'auto'),
(267, 'litespeed.conf.optm-exc', '[]', 'auto'),
(268, 'litespeed.conf.optm-guest_only', '1', 'auto'),
(269, 'litespeed.conf.object', '', 'auto'),
(270, 'litespeed.conf.object-kind', '', 'auto'),
(271, 'litespeed.conf.object-host', 'localhost', 'auto'),
(272, 'litespeed.conf.object-port', '11211', 'auto'),
(273, 'litespeed.conf.object-life', '360', 'auto'),
(274, 'litespeed.conf.object-persistent', '1', 'auto'),
(275, 'litespeed.conf.object-admin', '1', 'auto'),
(276, 'litespeed.conf.object-db_id', '0', 'auto'),
(277, 'litespeed.conf.object-user', '', 'auto'),
(278, 'litespeed.conf.object-pswd', '', 'auto'),
(279, 'litespeed.conf.object-global_groups', '[\"users\",\"userlogins\",\"useremail\",\"userslugs\",\"usermeta\",\"user_meta\",\"site-transient\",\"site-options\",\"site-lookup\",\"site-details\",\"blog-lookup\",\"blog-details\",\"blog-id-cache\",\"rss\",\"global-posts\",\"global-cache-test\"]', 'auto'),
(280, 'litespeed.conf.object-non_persistent_groups', '[\"comment\",\"counts\",\"plugins\",\"wc_session_id\"]', 'auto'),
(281, 'litespeed.conf.discuss-avatar_cache', '', 'auto'),
(282, 'litespeed.conf.discuss-avatar_cron', '', 'auto'),
(283, 'litespeed.conf.discuss-avatar_cache_ttl', '604800', 'auto'),
(284, 'litespeed.conf.optm-localize', '', 'auto'),
(285, 'litespeed.conf.optm-localize_domains', '[\"### Popular scripts ###\",\"https:\\/\\/platform.twitter.com\\/widgets.js\",\"https:\\/\\/connect.facebook.net\\/en_US\\/fbevents.js\"]', 'auto'),
(286, 'litespeed.conf.media-lazy', '', 'auto'),
(287, 'litespeed.conf.media-lazy_placeholder', '', 'auto'),
(288, 'litespeed.conf.media-placeholder_resp', '', 'auto'),
(289, 'litespeed.conf.media-placeholder_resp_color', '#cfd4db', 'auto'),
(290, 'litespeed.conf.media-placeholder_resp_svg', '<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"{width}\" height=\"{height}\" viewBox=\"0 0 {width} {height}\"><rect width=\"100%\" height=\"100%\" style=\"fill:{color};fill-opacity: 0.1;\"/></svg>', 'auto'),
(291, 'litespeed.conf.media-lqip', '', 'auto'),
(292, 'litespeed.conf.media-lqip_qual', '4', 'auto'),
(293, 'litespeed.conf.media-lqip_min_w', '150', 'auto'),
(294, 'litespeed.conf.media-lqip_min_h', '150', 'auto'),
(295, 'litespeed.conf.media-placeholder_resp_async', '1', 'auto'),
(296, 'litespeed.conf.media-iframe_lazy', '', 'auto'),
(297, 'litespeed.conf.media-add_missing_sizes', '', 'auto'),
(298, 'litespeed.conf.media-lazy_exc', '[]', 'auto'),
(299, 'litespeed.conf.media-lazy_cls_exc', '[\"wmu-preview-img\"]', 'auto'),
(300, 'litespeed.conf.media-lazy_parent_cls_exc', '[]', 'auto'),
(301, 'litespeed.conf.media-iframe_lazy_cls_exc', '[]', 'auto'),
(302, 'litespeed.conf.media-iframe_lazy_parent_cls_exc', '[]', 'auto'),
(303, 'litespeed.conf.media-lazy_uri_exc', '[]', 'auto'),
(304, 'litespeed.conf.media-lqip_exc', '[]', 'auto'),
(305, 'litespeed.conf.media-vpi', '', 'auto'),
(306, 'litespeed.conf.media-vpi_cron', '', 'auto'),
(307, 'litespeed.conf.media-auto_rescale_ori', '', 'auto'),
(308, 'litespeed.conf.img_optm-auto', '', 'auto'),
(309, 'litespeed.conf.img_optm-ori', '1', 'auto'),
(310, 'litespeed.conf.img_optm-rm_bkup', '', 'auto'),
(311, 'litespeed.conf.img_optm-webp', '0', 'auto'),
(312, 'litespeed.conf.img_optm-lossless', '', 'auto'),
(313, 'litespeed.conf.img_optm-sizes_skipped', '[]', 'auto'),
(314, 'litespeed.conf.img_optm-exif', '1', 'auto'),
(315, 'litespeed.conf.img_optm-webp_attr', '[\"img.src\",\"div.data-thumb\",\"img.data-src\",\"img.data-lazyload\",\"div.data-large_image\",\"img.retina_logo_url\",\"div.data-parallax-image\",\"div.data-vc-parallax-image\",\"video.poster\"]', 'auto'),
(316, 'litespeed.conf.img_optm-webp_replace_srcset', '', 'auto'),
(317, 'litespeed.conf.img_optm-jpg_quality', '82', 'auto'),
(318, 'litespeed.conf.crawler', '', 'auto'),
(319, 'litespeed.conf.crawler-crawl_interval', '302400', 'auto'),
(320, 'litespeed.conf.crawler-load_limit', '1', 'auto'),
(321, 'litespeed.conf.crawler-sitemap', '', 'auto'),
(322, 'litespeed.conf.crawler-roles', '[]', 'auto'),
(323, 'litespeed.conf.crawler-cookies', '[]', 'auto'),
(324, 'litespeed.conf.misc-heartbeat_front', '', 'auto'),
(325, 'litespeed.conf.misc-heartbeat_front_ttl', '60', 'auto'),
(326, 'litespeed.conf.misc-heartbeat_back', '', 'auto'),
(327, 'litespeed.conf.misc-heartbeat_back_ttl', '60', 'auto'),
(328, 'litespeed.conf.misc-heartbeat_editor', '', 'auto'),
(329, 'litespeed.conf.misc-heartbeat_editor_ttl', '15', 'auto'),
(330, 'litespeed.conf.cdn', '', 'auto'),
(331, 'litespeed.conf.cdn-ori', '[]', 'auto'),
(332, 'litespeed.conf.cdn-ori_dir', '[\"wp-content\",\"wp-includes\"]', 'auto'),
(333, 'litespeed.conf.cdn-exc', '[]', 'auto'),
(334, 'litespeed.conf.cdn-quic', '', 'auto'),
(335, 'litespeed.conf.cdn-cloudflare', '', 'auto'),
(336, 'litespeed.conf.cdn-cloudflare_email', '', 'auto'),
(337, 'litespeed.conf.cdn-cloudflare_key', '', 'auto'),
(338, 'litespeed.conf.cdn-cloudflare_name', '', 'auto'),
(339, 'litespeed.conf.cdn-cloudflare_zone', '', 'auto'),
(340, 'litespeed.conf.cdn-cloudflare_clear', '', 'auto'),
(341, 'litespeed.conf.cdn-mapping', '[{\"url\":\"\",\"inc_img\":\"1\",\"inc_css\":\"1\",\"inc_js\":\"1\",\"filetype\":[\".aac\",\".css\",\".eot\",\".gif\",\".jpeg\",\".jpg\",\".js\",\".less\",\".mp3\",\".mp4\",\".ogg\",\".otf\",\".pdf\",\".png\",\".svg\",\".ttf\",\".webp\",\".woff\",\".woff2\"]}]', 'auto'),
(342, 'litespeed.conf.cdn-attr', '[\".src\",\".data-src\",\".href\",\".poster\",\"source.srcset\"]', 'auto'),
(343, 'litespeed.conf.qc-nameservers', '', 'auto'),
(344, 'litespeed.conf.qc-cname', '', 'auto'),
(345, 'litespeed.conf.debug-disable_tmp', '0', 'auto');
INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(346, 'litespeed.cloud._summary', '{\"curr_request.ver_check\":0,\"last_request.ver_check\":1784618695,\"news.utime\":1784618844,\"curr_request.news\":0,\"last_request.news\":1784618844,\"curr_request.d\\/dash\":0,\"mini_html\":{\"news_dash_guest\":\"\",\"ttl.news_dash_guest\":1784763862,\"promo_mini\":\"\",\"ttl.promo_mini\":1784793778},\"last_request.d\\/dash\":1784707377}', 'auto'),
(348, 'litespeed.purge.queue', '-1', 'auto'),
(349, 'litespeed.purge.queue2', '-1', 'auto'),
(350, 'recently_activated', 'a:4:{s:23:\"hostinger/hostinger.php\";i:1784618895;s:55:\"hostinger-easy-onboarding/hostinger-easy-onboarding.php\";i:1784618889;s:35:\"hostinger-reach/hostinger-reach.php\";i:1784618857;s:35:\"litespeed-cache/litespeed-cache.php\";i:1784618696;}', 'off'),
(357, 'hostinger_first_login_at', '2026-07-21 07:25:00', 'auto'),
(358, 'litespeed.optimize.timestamp_purge_css', '1785740947', 'auto'),
(359, 'litespeed.admin_display.messages', '-1', 'auto'),
(361, 'action_scheduler_lock_async-request-runner', '6a5f1f6904bf07.15603206|1784618917', 'no'),
(362, 'litespeed.admin_display.thirdparty_litespeed_check', '1', 'auto'),
(363, 'hostinger_easy_onboarding_steps', 'a:1:{s:13:\"website_setup\";a:1:{s:14:\"connect_domain\";b:1;}}', 'off'),
(366, 'hostinger_onboarding_steps_was_completed', '0', 'auto'),
(373, 'litespeed.gui.lscwp_whm_install', '-1', 'auto'),
(374, 'litespeed.gui.dismiss', '-1', 'auto'),
(375, 'litespeed.data.upgrading', '-1', 'auto'),
(387, 'as_has_wp_comment_logs', 'no', 'on'),
(389, 'finished_updating_comment_type', '1', 'auto'),
(390, 'can_compress_scripts', '0', 'on'),
(391, 'amplitude_event_wordpress.easy_onboarding.enter_2026-07-21', '1784618805', 'no'),
(395, '_site_transient_wp_plugin_dependencies_plugin_data', 'a:0:{}', 'off'),
(396, 'litespeed.gui._summary', '{\"new_version\":1785223643,\"score\":1785828444}', 'auto'),
(405, 'current_theme', 'iMove360 CRM Theme', 'auto'),
(406, 'theme_mods_imove360', 'a:9:{i:0;b:0;s:18:\"nav_menu_locations\";a:2:{s:7:\"primary\";i:2;s:6:\"footer\";i:2;}s:18:\"custom_css_post_id\";i:-1;s:11:\"custom_logo\";i:39;s:15:\"header_facebook\";s:25:\"http://www.facebook.com/#\";s:14:\"header_twitter\";s:24:\"http://www.twitter.com/#\";s:15:\"header_linkedin\";s:25:\"http://www.linkedin.com/#\";s:12:\"header_email\";s:18:\"imove360@gmail.com\";s:12:\"header_phone\";s:11:\"+ 000000000\";}', 'on'),
(407, 'theme_switched', '', 'auto'),
(410, 'imove360_setup_done', '1', 'auto'),
(509, 'category_children', 'a:0:{}', 'auto'),
(586, 'site_logo', '39', 'auto'),
(1112, '_transient_wp_core_block_css_files', 'a:2:{s:7:\"version\";s:5:\"7.0.4\";s:5:\"files\";a:596:{i:0;s:31:\"accordion-heading/style-rtl.css\";i:1;s:35:\"accordion-heading/style-rtl.min.css\";i:2;s:27:\"accordion-heading/style.css\";i:3;s:31:\"accordion-heading/style.min.css\";i:4;s:28:\"accordion-item/style-rtl.css\";i:5;s:32:\"accordion-item/style-rtl.min.css\";i:6;s:24:\"accordion-item/style.css\";i:7;s:28:\"accordion-item/style.min.css\";i:8;s:29:\"accordion-panel/style-rtl.css\";i:9;s:33:\"accordion-panel/style-rtl.min.css\";i:10;s:25:\"accordion-panel/style.css\";i:11;s:29:\"accordion-panel/style.min.css\";i:12;s:23:\"accordion/style-rtl.css\";i:13;s:27:\"accordion/style-rtl.min.css\";i:14;s:19:\"accordion/style.css\";i:15;s:23:\"accordion/style.min.css\";i:16;s:22:\"archives/style-rtl.css\";i:17;s:26:\"archives/style-rtl.min.css\";i:18;s:18:\"archives/style.css\";i:19;s:22:\"archives/style.min.css\";i:20;s:20:\"audio/editor-rtl.css\";i:21;s:24:\"audio/editor-rtl.min.css\";i:22;s:16:\"audio/editor.css\";i:23;s:20:\"audio/editor.min.css\";i:24;s:19:\"audio/style-rtl.css\";i:25;s:23:\"audio/style-rtl.min.css\";i:26;s:15:\"audio/style.css\";i:27;s:19:\"audio/style.min.css\";i:28;s:19:\"audio/theme-rtl.css\";i:29;s:23:\"audio/theme-rtl.min.css\";i:30;s:15:\"audio/theme.css\";i:31;s:19:\"audio/theme.min.css\";i:32;s:21:\"avatar/editor-rtl.css\";i:33;s:25:\"avatar/editor-rtl.min.css\";i:34;s:17:\"avatar/editor.css\";i:35;s:21:\"avatar/editor.min.css\";i:36;s:20:\"avatar/style-rtl.css\";i:37;s:24:\"avatar/style-rtl.min.css\";i:38;s:16:\"avatar/style.css\";i:39;s:20:\"avatar/style.min.css\";i:40;s:25:\"breadcrumbs/style-rtl.css\";i:41;s:29:\"breadcrumbs/style-rtl.min.css\";i:42;s:21:\"breadcrumbs/style.css\";i:43;s:25:\"breadcrumbs/style.min.css\";i:44;s:21:\"button/editor-rtl.css\";i:45;s:25:\"button/editor-rtl.min.css\";i:46;s:17:\"button/editor.css\";i:47;s:21:\"button/editor.min.css\";i:48;s:20:\"button/style-rtl.css\";i:49;s:24:\"button/style-rtl.min.css\";i:50;s:16:\"button/style.css\";i:51;s:20:\"button/style.min.css\";i:52;s:22:\"buttons/editor-rtl.css\";i:53;s:26:\"buttons/editor-rtl.min.css\";i:54;s:18:\"buttons/editor.css\";i:55;s:22:\"buttons/editor.min.css\";i:56;s:21:\"buttons/style-rtl.css\";i:57;s:25:\"buttons/style-rtl.min.css\";i:58;s:17:\"buttons/style.css\";i:59;s:21:\"buttons/style.min.css\";i:60;s:22:\"calendar/style-rtl.css\";i:61;s:26:\"calendar/style-rtl.min.css\";i:62;s:18:\"calendar/style.css\";i:63;s:22:\"calendar/style.min.css\";i:64;s:25:\"categories/editor-rtl.css\";i:65;s:29:\"categories/editor-rtl.min.css\";i:66;s:21:\"categories/editor.css\";i:67;s:25:\"categories/editor.min.css\";i:68;s:24:\"categories/style-rtl.css\";i:69;s:28:\"categories/style-rtl.min.css\";i:70;s:20:\"categories/style.css\";i:71;s:24:\"categories/style.min.css\";i:72;s:19:\"code/editor-rtl.css\";i:73;s:23:\"code/editor-rtl.min.css\";i:74;s:15:\"code/editor.css\";i:75;s:19:\"code/editor.min.css\";i:76;s:18:\"code/style-rtl.css\";i:77;s:22:\"code/style-rtl.min.css\";i:78;s:14:\"code/style.css\";i:79;s:18:\"code/style.min.css\";i:80;s:18:\"code/theme-rtl.css\";i:81;s:22:\"code/theme-rtl.min.css\";i:82;s:14:\"code/theme.css\";i:83;s:18:\"code/theme.min.css\";i:84;s:22:\"columns/editor-rtl.css\";i:85;s:26:\"columns/editor-rtl.min.css\";i:86;s:18:\"columns/editor.css\";i:87;s:22:\"columns/editor.min.css\";i:88;s:21:\"columns/style-rtl.css\";i:89;s:25:\"columns/style-rtl.min.css\";i:90;s:17:\"columns/style.css\";i:91;s:21:\"columns/style.min.css\";i:92;s:33:\"comment-author-name/style-rtl.css\";i:93;s:37:\"comment-author-name/style-rtl.min.css\";i:94;s:29:\"comment-author-name/style.css\";i:95;s:33:\"comment-author-name/style.min.css\";i:96;s:29:\"comment-content/style-rtl.css\";i:97;s:33:\"comment-content/style-rtl.min.css\";i:98;s:25:\"comment-content/style.css\";i:99;s:29:\"comment-content/style.min.css\";i:100;s:26:\"comment-date/style-rtl.css\";i:101;s:30:\"comment-date/style-rtl.min.css\";i:102;s:22:\"comment-date/style.css\";i:103;s:26:\"comment-date/style.min.css\";i:104;s:31:\"comment-edit-link/style-rtl.css\";i:105;s:35:\"comment-edit-link/style-rtl.min.css\";i:106;s:27:\"comment-edit-link/style.css\";i:107;s:31:\"comment-edit-link/style.min.css\";i:108;s:32:\"comment-reply-link/style-rtl.css\";i:109;s:36:\"comment-reply-link/style-rtl.min.css\";i:110;s:28:\"comment-reply-link/style.css\";i:111;s:32:\"comment-reply-link/style.min.css\";i:112;s:30:\"comment-template/style-rtl.css\";i:113;s:34:\"comment-template/style-rtl.min.css\";i:114;s:26:\"comment-template/style.css\";i:115;s:30:\"comment-template/style.min.css\";i:116;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:117;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:118;s:38:\"comments-pagination-numbers/editor.css\";i:119;s:42:\"comments-pagination-numbers/editor.min.css\";i:120;s:34:\"comments-pagination/editor-rtl.css\";i:121;s:38:\"comments-pagination/editor-rtl.min.css\";i:122;s:30:\"comments-pagination/editor.css\";i:123;s:34:\"comments-pagination/editor.min.css\";i:124;s:33:\"comments-pagination/style-rtl.css\";i:125;s:37:\"comments-pagination/style-rtl.min.css\";i:126;s:29:\"comments-pagination/style.css\";i:127;s:33:\"comments-pagination/style.min.css\";i:128;s:29:\"comments-title/editor-rtl.css\";i:129;s:33:\"comments-title/editor-rtl.min.css\";i:130;s:25:\"comments-title/editor.css\";i:131;s:29:\"comments-title/editor.min.css\";i:132;s:23:\"comments/editor-rtl.css\";i:133;s:27:\"comments/editor-rtl.min.css\";i:134;s:19:\"comments/editor.css\";i:135;s:23:\"comments/editor.min.css\";i:136;s:22:\"comments/style-rtl.css\";i:137;s:26:\"comments/style-rtl.min.css\";i:138;s:18:\"comments/style.css\";i:139;s:22:\"comments/style.min.css\";i:140;s:20:\"cover/editor-rtl.css\";i:141;s:24:\"cover/editor-rtl.min.css\";i:142;s:16:\"cover/editor.css\";i:143;s:20:\"cover/editor.min.css\";i:144;s:19:\"cover/style-rtl.css\";i:145;s:23:\"cover/style-rtl.min.css\";i:146;s:15:\"cover/style.css\";i:147;s:19:\"cover/style.min.css\";i:148;s:22:\"details/editor-rtl.css\";i:149;s:26:\"details/editor-rtl.min.css\";i:150;s:18:\"details/editor.css\";i:151;s:22:\"details/editor.min.css\";i:152;s:21:\"details/style-rtl.css\";i:153;s:25:\"details/style-rtl.min.css\";i:154;s:17:\"details/style.css\";i:155;s:21:\"details/style.min.css\";i:156;s:20:\"embed/editor-rtl.css\";i:157;s:24:\"embed/editor-rtl.min.css\";i:158;s:16:\"embed/editor.css\";i:159;s:20:\"embed/editor.min.css\";i:160;s:19:\"embed/style-rtl.css\";i:161;s:23:\"embed/style-rtl.min.css\";i:162;s:15:\"embed/style.css\";i:163;s:19:\"embed/style.min.css\";i:164;s:19:\"embed/theme-rtl.css\";i:165;s:23:\"embed/theme-rtl.min.css\";i:166;s:15:\"embed/theme.css\";i:167;s:19:\"embed/theme.min.css\";i:168;s:19:\"file/editor-rtl.css\";i:169;s:23:\"file/editor-rtl.min.css\";i:170;s:15:\"file/editor.css\";i:171;s:19:\"file/editor.min.css\";i:172;s:18:\"file/style-rtl.css\";i:173;s:22:\"file/style-rtl.min.css\";i:174;s:14:\"file/style.css\";i:175;s:18:\"file/style.min.css\";i:176;s:23:\"footnotes/style-rtl.css\";i:177;s:27:\"footnotes/style-rtl.min.css\";i:178;s:19:\"footnotes/style.css\";i:179;s:23:\"footnotes/style.min.css\";i:180;s:23:\"freeform/editor-rtl.css\";i:181;s:27:\"freeform/editor-rtl.min.css\";i:182;s:19:\"freeform/editor.css\";i:183;s:23:\"freeform/editor.min.css\";i:184;s:22:\"gallery/editor-rtl.css\";i:185;s:26:\"gallery/editor-rtl.min.css\";i:186;s:18:\"gallery/editor.css\";i:187;s:22:\"gallery/editor.min.css\";i:188;s:21:\"gallery/style-rtl.css\";i:189;s:25:\"gallery/style-rtl.min.css\";i:190;s:17:\"gallery/style.css\";i:191;s:21:\"gallery/style.min.css\";i:192;s:21:\"gallery/theme-rtl.css\";i:193;s:25:\"gallery/theme-rtl.min.css\";i:194;s:17:\"gallery/theme.css\";i:195;s:21:\"gallery/theme.min.css\";i:196;s:20:\"group/editor-rtl.css\";i:197;s:24:\"group/editor-rtl.min.css\";i:198;s:16:\"group/editor.css\";i:199;s:20:\"group/editor.min.css\";i:200;s:19:\"group/style-rtl.css\";i:201;s:23:\"group/style-rtl.min.css\";i:202;s:15:\"group/style.css\";i:203;s:19:\"group/style.min.css\";i:204;s:19:\"group/theme-rtl.css\";i:205;s:23:\"group/theme-rtl.min.css\";i:206;s:15:\"group/theme.css\";i:207;s:19:\"group/theme.min.css\";i:208;s:21:\"heading/style-rtl.css\";i:209;s:25:\"heading/style-rtl.min.css\";i:210;s:17:\"heading/style.css\";i:211;s:21:\"heading/style.min.css\";i:212;s:19:\"html/editor-rtl.css\";i:213;s:23:\"html/editor-rtl.min.css\";i:214;s:15:\"html/editor.css\";i:215;s:19:\"html/editor.min.css\";i:216;s:19:\"icon/editor-rtl.css\";i:217;s:23:\"icon/editor-rtl.min.css\";i:218;s:15:\"icon/editor.css\";i:219;s:19:\"icon/editor.min.css\";i:220;s:18:\"icon/style-rtl.css\";i:221;s:22:\"icon/style-rtl.min.css\";i:222;s:14:\"icon/style.css\";i:223;s:18:\"icon/style.min.css\";i:224;s:20:\"image/editor-rtl.css\";i:225;s:24:\"image/editor-rtl.min.css\";i:226;s:16:\"image/editor.css\";i:227;s:20:\"image/editor.min.css\";i:228;s:19:\"image/style-rtl.css\";i:229;s:23:\"image/style-rtl.min.css\";i:230;s:15:\"image/style.css\";i:231;s:19:\"image/style.min.css\";i:232;s:19:\"image/theme-rtl.css\";i:233;s:23:\"image/theme-rtl.min.css\";i:234;s:15:\"image/theme.css\";i:235;s:19:\"image/theme.min.css\";i:236;s:29:\"latest-comments/style-rtl.css\";i:237;s:33:\"latest-comments/style-rtl.min.css\";i:238;s:25:\"latest-comments/style.css\";i:239;s:29:\"latest-comments/style.min.css\";i:240;s:27:\"latest-posts/editor-rtl.css\";i:241;s:31:\"latest-posts/editor-rtl.min.css\";i:242;s:23:\"latest-posts/editor.css\";i:243;s:27:\"latest-posts/editor.min.css\";i:244;s:26:\"latest-posts/style-rtl.css\";i:245;s:30:\"latest-posts/style-rtl.min.css\";i:246;s:22:\"latest-posts/style.css\";i:247;s:26:\"latest-posts/style.min.css\";i:248;s:18:\"list/style-rtl.css\";i:249;s:22:\"list/style-rtl.min.css\";i:250;s:14:\"list/style.css\";i:251;s:18:\"list/style.min.css\";i:252;s:22:\"loginout/style-rtl.css\";i:253;s:26:\"loginout/style-rtl.min.css\";i:254;s:18:\"loginout/style.css\";i:255;s:22:\"loginout/style.min.css\";i:256;s:19:\"math/editor-rtl.css\";i:257;s:23:\"math/editor-rtl.min.css\";i:258;s:15:\"math/editor.css\";i:259;s:19:\"math/editor.min.css\";i:260;s:18:\"math/style-rtl.css\";i:261;s:22:\"math/style-rtl.min.css\";i:262;s:14:\"math/style.css\";i:263;s:18:\"math/style.min.css\";i:264;s:25:\"media-text/editor-rtl.css\";i:265;s:29:\"media-text/editor-rtl.min.css\";i:266;s:21:\"media-text/editor.css\";i:267;s:25:\"media-text/editor.min.css\";i:268;s:24:\"media-text/style-rtl.css\";i:269;s:28:\"media-text/style-rtl.min.css\";i:270;s:20:\"media-text/style.css\";i:271;s:24:\"media-text/style.min.css\";i:272;s:19:\"more/editor-rtl.css\";i:273;s:23:\"more/editor-rtl.min.css\";i:274;s:15:\"more/editor.css\";i:275;s:19:\"more/editor.min.css\";i:276;s:30:\"navigation-link/editor-rtl.css\";i:277;s:34:\"navigation-link/editor-rtl.min.css\";i:278;s:26:\"navigation-link/editor.css\";i:279;s:30:\"navigation-link/editor.min.css\";i:280;s:29:\"navigation-link/style-rtl.css\";i:281;s:33:\"navigation-link/style-rtl.min.css\";i:282;s:25:\"navigation-link/style.css\";i:283;s:29:\"navigation-link/style.min.css\";i:284;s:38:\"navigation-overlay-close/style-rtl.css\";i:285;s:42:\"navigation-overlay-close/style-rtl.min.css\";i:286;s:34:\"navigation-overlay-close/style.css\";i:287;s:38:\"navigation-overlay-close/style.min.css\";i:288;s:33:\"navigation-submenu/editor-rtl.css\";i:289;s:37:\"navigation-submenu/editor-rtl.min.css\";i:290;s:29:\"navigation-submenu/editor.css\";i:291;s:33:\"navigation-submenu/editor.min.css\";i:292;s:25:\"navigation/editor-rtl.css\";i:293;s:29:\"navigation/editor-rtl.min.css\";i:294;s:21:\"navigation/editor.css\";i:295;s:25:\"navigation/editor.min.css\";i:296;s:24:\"navigation/style-rtl.css\";i:297;s:28:\"navigation/style-rtl.min.css\";i:298;s:20:\"navigation/style.css\";i:299;s:24:\"navigation/style.min.css\";i:300;s:23:\"nextpage/editor-rtl.css\";i:301;s:27:\"nextpage/editor-rtl.min.css\";i:302;s:19:\"nextpage/editor.css\";i:303;s:23:\"nextpage/editor.min.css\";i:304;s:24:\"page-list/editor-rtl.css\";i:305;s:28:\"page-list/editor-rtl.min.css\";i:306;s:20:\"page-list/editor.css\";i:307;s:24:\"page-list/editor.min.css\";i:308;s:23:\"page-list/style-rtl.css\";i:309;s:27:\"page-list/style-rtl.min.css\";i:310;s:19:\"page-list/style.css\";i:311;s:23:\"page-list/style.min.css\";i:312;s:24:\"paragraph/editor-rtl.css\";i:313;s:28:\"paragraph/editor-rtl.min.css\";i:314;s:20:\"paragraph/editor.css\";i:315;s:24:\"paragraph/editor.min.css\";i:316;s:23:\"paragraph/style-rtl.css\";i:317;s:27:\"paragraph/style-rtl.min.css\";i:318;s:19:\"paragraph/style.css\";i:319;s:23:\"paragraph/style.min.css\";i:320;s:35:\"post-author-biography/style-rtl.css\";i:321;s:39:\"post-author-biography/style-rtl.min.css\";i:322;s:31:\"post-author-biography/style.css\";i:323;s:35:\"post-author-biography/style.min.css\";i:324;s:30:\"post-author-name/style-rtl.css\";i:325;s:34:\"post-author-name/style-rtl.min.css\";i:326;s:26:\"post-author-name/style.css\";i:327;s:30:\"post-author-name/style.min.css\";i:328;s:26:\"post-author/editor-rtl.css\";i:329;s:30:\"post-author/editor-rtl.min.css\";i:330;s:22:\"post-author/editor.css\";i:331;s:26:\"post-author/editor.min.css\";i:332;s:25:\"post-author/style-rtl.css\";i:333;s:29:\"post-author/style-rtl.min.css\";i:334;s:21:\"post-author/style.css\";i:335;s:25:\"post-author/style.min.css\";i:336;s:33:\"post-comments-count/style-rtl.css\";i:337;s:37:\"post-comments-count/style-rtl.min.css\";i:338;s:29:\"post-comments-count/style.css\";i:339;s:33:\"post-comments-count/style.min.css\";i:340;s:33:\"post-comments-form/editor-rtl.css\";i:341;s:37:\"post-comments-form/editor-rtl.min.css\";i:342;s:29:\"post-comments-form/editor.css\";i:343;s:33:\"post-comments-form/editor.min.css\";i:344;s:32:\"post-comments-form/style-rtl.css\";i:345;s:36:\"post-comments-form/style-rtl.min.css\";i:346;s:28:\"post-comments-form/style.css\";i:347;s:32:\"post-comments-form/style.min.css\";i:348;s:32:\"post-comments-link/style-rtl.css\";i:349;s:36:\"post-comments-link/style-rtl.min.css\";i:350;s:28:\"post-comments-link/style.css\";i:351;s:32:\"post-comments-link/style.min.css\";i:352;s:26:\"post-content/style-rtl.css\";i:353;s:30:\"post-content/style-rtl.min.css\";i:354;s:22:\"post-content/style.css\";i:355;s:26:\"post-content/style.min.css\";i:356;s:23:\"post-date/style-rtl.css\";i:357;s:27:\"post-date/style-rtl.min.css\";i:358;s:19:\"post-date/style.css\";i:359;s:23:\"post-date/style.min.css\";i:360;s:27:\"post-excerpt/editor-rtl.css\";i:361;s:31:\"post-excerpt/editor-rtl.min.css\";i:362;s:23:\"post-excerpt/editor.css\";i:363;s:27:\"post-excerpt/editor.min.css\";i:364;s:26:\"post-excerpt/style-rtl.css\";i:365;s:30:\"post-excerpt/style-rtl.min.css\";i:366;s:22:\"post-excerpt/style.css\";i:367;s:26:\"post-excerpt/style.min.css\";i:368;s:34:\"post-featured-image/editor-rtl.css\";i:369;s:38:\"post-featured-image/editor-rtl.min.css\";i:370;s:30:\"post-featured-image/editor.css\";i:371;s:34:\"post-featured-image/editor.min.css\";i:372;s:33:\"post-featured-image/style-rtl.css\";i:373;s:37:\"post-featured-image/style-rtl.min.css\";i:374;s:29:\"post-featured-image/style.css\";i:375;s:33:\"post-featured-image/style.min.css\";i:376;s:34:\"post-navigation-link/style-rtl.css\";i:377;s:38:\"post-navigation-link/style-rtl.min.css\";i:378;s:30:\"post-navigation-link/style.css\";i:379;s:34:\"post-navigation-link/style.min.css\";i:380;s:27:\"post-template/style-rtl.css\";i:381;s:31:\"post-template/style-rtl.min.css\";i:382;s:23:\"post-template/style.css\";i:383;s:27:\"post-template/style.min.css\";i:384;s:24:\"post-terms/style-rtl.css\";i:385;s:28:\"post-terms/style-rtl.min.css\";i:386;s:20:\"post-terms/style.css\";i:387;s:24:\"post-terms/style.min.css\";i:388;s:31:\"post-time-to-read/style-rtl.css\";i:389;s:35:\"post-time-to-read/style-rtl.min.css\";i:390;s:27:\"post-time-to-read/style.css\";i:391;s:31:\"post-time-to-read/style.min.css\";i:392;s:24:\"post-title/style-rtl.css\";i:393;s:28:\"post-title/style-rtl.min.css\";i:394;s:20:\"post-title/style.css\";i:395;s:24:\"post-title/style.min.css\";i:396;s:26:\"preformatted/style-rtl.css\";i:397;s:30:\"preformatted/style-rtl.min.css\";i:398;s:22:\"preformatted/style.css\";i:399;s:26:\"preformatted/style.min.css\";i:400;s:24:\"pullquote/editor-rtl.css\";i:401;s:28:\"pullquote/editor-rtl.min.css\";i:402;s:20:\"pullquote/editor.css\";i:403;s:24:\"pullquote/editor.min.css\";i:404;s:23:\"pullquote/style-rtl.css\";i:405;s:27:\"pullquote/style-rtl.min.css\";i:406;s:19:\"pullquote/style.css\";i:407;s:23:\"pullquote/style.min.css\";i:408;s:23:\"pullquote/theme-rtl.css\";i:409;s:27:\"pullquote/theme-rtl.min.css\";i:410;s:19:\"pullquote/theme.css\";i:411;s:23:\"pullquote/theme.min.css\";i:412;s:39:\"query-pagination-numbers/editor-rtl.css\";i:413;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:414;s:35:\"query-pagination-numbers/editor.css\";i:415;s:39:\"query-pagination-numbers/editor.min.css\";i:416;s:31:\"query-pagination/editor-rtl.css\";i:417;s:35:\"query-pagination/editor-rtl.min.css\";i:418;s:27:\"query-pagination/editor.css\";i:419;s:31:\"query-pagination/editor.min.css\";i:420;s:30:\"query-pagination/style-rtl.css\";i:421;s:34:\"query-pagination/style-rtl.min.css\";i:422;s:26:\"query-pagination/style.css\";i:423;s:30:\"query-pagination/style.min.css\";i:424;s:25:\"query-title/style-rtl.css\";i:425;s:29:\"query-title/style-rtl.min.css\";i:426;s:21:\"query-title/style.css\";i:427;s:25:\"query-title/style.min.css\";i:428;s:25:\"query-total/style-rtl.css\";i:429;s:29:\"query-total/style-rtl.min.css\";i:430;s:21:\"query-total/style.css\";i:431;s:25:\"query-total/style.min.css\";i:432;s:20:\"query/editor-rtl.css\";i:433;s:24:\"query/editor-rtl.min.css\";i:434;s:16:\"query/editor.css\";i:435;s:20:\"query/editor.min.css\";i:436;s:19:\"quote/style-rtl.css\";i:437;s:23:\"quote/style-rtl.min.css\";i:438;s:15:\"quote/style.css\";i:439;s:19:\"quote/style.min.css\";i:440;s:19:\"quote/theme-rtl.css\";i:441;s:23:\"quote/theme-rtl.min.css\";i:442;s:15:\"quote/theme.css\";i:443;s:19:\"quote/theme.min.css\";i:444;s:23:\"read-more/style-rtl.css\";i:445;s:27:\"read-more/style-rtl.min.css\";i:446;s:19:\"read-more/style.css\";i:447;s:23:\"read-more/style.min.css\";i:448;s:18:\"rss/editor-rtl.css\";i:449;s:22:\"rss/editor-rtl.min.css\";i:450;s:14:\"rss/editor.css\";i:451;s:18:\"rss/editor.min.css\";i:452;s:17:\"rss/style-rtl.css\";i:453;s:21:\"rss/style-rtl.min.css\";i:454;s:13:\"rss/style.css\";i:455;s:17:\"rss/style.min.css\";i:456;s:21:\"search/editor-rtl.css\";i:457;s:25:\"search/editor-rtl.min.css\";i:458;s:17:\"search/editor.css\";i:459;s:21:\"search/editor.min.css\";i:460;s:20:\"search/style-rtl.css\";i:461;s:24:\"search/style-rtl.min.css\";i:462;s:16:\"search/style.css\";i:463;s:20:\"search/style.min.css\";i:464;s:20:\"search/theme-rtl.css\";i:465;s:24:\"search/theme-rtl.min.css\";i:466;s:16:\"search/theme.css\";i:467;s:20:\"search/theme.min.css\";i:468;s:24:\"separator/editor-rtl.css\";i:469;s:28:\"separator/editor-rtl.min.css\";i:470;s:20:\"separator/editor.css\";i:471;s:24:\"separator/editor.min.css\";i:472;s:23:\"separator/style-rtl.css\";i:473;s:27:\"separator/style-rtl.min.css\";i:474;s:19:\"separator/style.css\";i:475;s:23:\"separator/style.min.css\";i:476;s:23:\"separator/theme-rtl.css\";i:477;s:27:\"separator/theme-rtl.min.css\";i:478;s:19:\"separator/theme.css\";i:479;s:23:\"separator/theme.min.css\";i:480;s:24:\"shortcode/editor-rtl.css\";i:481;s:28:\"shortcode/editor-rtl.min.css\";i:482;s:20:\"shortcode/editor.css\";i:483;s:24:\"shortcode/editor.min.css\";i:484;s:24:\"site-logo/editor-rtl.css\";i:485;s:28:\"site-logo/editor-rtl.min.css\";i:486;s:20:\"site-logo/editor.css\";i:487;s:24:\"site-logo/editor.min.css\";i:488;s:23:\"site-logo/style-rtl.css\";i:489;s:27:\"site-logo/style-rtl.min.css\";i:490;s:19:\"site-logo/style.css\";i:491;s:23:\"site-logo/style.min.css\";i:492;s:27:\"site-tagline/editor-rtl.css\";i:493;s:31:\"site-tagline/editor-rtl.min.css\";i:494;s:23:\"site-tagline/editor.css\";i:495;s:27:\"site-tagline/editor.min.css\";i:496;s:26:\"site-tagline/style-rtl.css\";i:497;s:30:\"site-tagline/style-rtl.min.css\";i:498;s:22:\"site-tagline/style.css\";i:499;s:26:\"site-tagline/style.min.css\";i:500;s:25:\"site-title/editor-rtl.css\";i:501;s:29:\"site-title/editor-rtl.min.css\";i:502;s:21:\"site-title/editor.css\";i:503;s:25:\"site-title/editor.min.css\";i:504;s:24:\"site-title/style-rtl.css\";i:505;s:28:\"site-title/style-rtl.min.css\";i:506;s:20:\"site-title/style.css\";i:507;s:24:\"site-title/style.min.css\";i:508;s:26:\"social-link/editor-rtl.css\";i:509;s:30:\"social-link/editor-rtl.min.css\";i:510;s:22:\"social-link/editor.css\";i:511;s:26:\"social-link/editor.min.css\";i:512;s:27:\"social-links/editor-rtl.css\";i:513;s:31:\"social-links/editor-rtl.min.css\";i:514;s:23:\"social-links/editor.css\";i:515;s:27:\"social-links/editor.min.css\";i:516;s:26:\"social-links/style-rtl.css\";i:517;s:30:\"social-links/style-rtl.min.css\";i:518;s:22:\"social-links/style.css\";i:519;s:26:\"social-links/style.min.css\";i:520;s:21:\"spacer/editor-rtl.css\";i:521;s:25:\"spacer/editor-rtl.min.css\";i:522;s:17:\"spacer/editor.css\";i:523;s:21:\"spacer/editor.min.css\";i:524;s:20:\"spacer/style-rtl.css\";i:525;s:24:\"spacer/style-rtl.min.css\";i:526;s:16:\"spacer/style.css\";i:527;s:20:\"spacer/style.min.css\";i:528;s:20:\"table/editor-rtl.css\";i:529;s:24:\"table/editor-rtl.min.css\";i:530;s:16:\"table/editor.css\";i:531;s:20:\"table/editor.min.css\";i:532;s:19:\"table/style-rtl.css\";i:533;s:23:\"table/style-rtl.min.css\";i:534;s:15:\"table/style.css\";i:535;s:19:\"table/style.min.css\";i:536;s:19:\"table/theme-rtl.css\";i:537;s:23:\"table/theme-rtl.min.css\";i:538;s:15:\"table/theme.css\";i:539;s:19:\"table/theme.min.css\";i:540;s:23:\"tag-cloud/style-rtl.css\";i:541;s:27:\"tag-cloud/style-rtl.min.css\";i:542;s:19:\"tag-cloud/style.css\";i:543;s:23:\"tag-cloud/style.min.css\";i:544;s:28:\"template-part/editor-rtl.css\";i:545;s:32:\"template-part/editor-rtl.min.css\";i:546;s:24:\"template-part/editor.css\";i:547;s:28:\"template-part/editor.min.css\";i:548;s:27:\"template-part/theme-rtl.css\";i:549;s:31:\"template-part/theme-rtl.min.css\";i:550;s:23:\"template-part/theme.css\";i:551;s:27:\"template-part/theme.min.css\";i:552;s:24:\"term-count/style-rtl.css\";i:553;s:28:\"term-count/style-rtl.min.css\";i:554;s:20:\"term-count/style.css\";i:555;s:24:\"term-count/style.min.css\";i:556;s:30:\"term-description/style-rtl.css\";i:557;s:34:\"term-description/style-rtl.min.css\";i:558;s:26:\"term-description/style.css\";i:559;s:30:\"term-description/style.min.css\";i:560;s:23:\"term-name/style-rtl.css\";i:561;s:27:\"term-name/style-rtl.min.css\";i:562;s:19:\"term-name/style.css\";i:563;s:23:\"term-name/style.min.css\";i:564;s:28:\"term-template/editor-rtl.css\";i:565;s:32:\"term-template/editor-rtl.min.css\";i:566;s:24:\"term-template/editor.css\";i:567;s:28:\"term-template/editor.min.css\";i:568;s:27:\"term-template/style-rtl.css\";i:569;s:31:\"term-template/style-rtl.min.css\";i:570;s:23:\"term-template/style.css\";i:571;s:27:\"term-template/style.min.css\";i:572;s:27:\"text-columns/editor-rtl.css\";i:573;s:31:\"text-columns/editor-rtl.min.css\";i:574;s:23:\"text-columns/editor.css\";i:575;s:27:\"text-columns/editor.min.css\";i:576;s:26:\"text-columns/style-rtl.css\";i:577;s:30:\"text-columns/style-rtl.min.css\";i:578;s:22:\"text-columns/style.css\";i:579;s:26:\"text-columns/style.min.css\";i:580;s:19:\"verse/style-rtl.css\";i:581;s:23:\"verse/style-rtl.min.css\";i:582;s:15:\"verse/style.css\";i:583;s:19:\"verse/style.min.css\";i:584;s:20:\"video/editor-rtl.css\";i:585;s:24:\"video/editor-rtl.min.css\";i:586;s:16:\"video/editor.css\";i:587;s:20:\"video/editor.min.css\";i:588;s:19:\"video/style-rtl.css\";i:589;s:23:\"video/style-rtl.min.css\";i:590;s:15:\"video/style.css\";i:591;s:19:\"video/style.min.css\";i:592;s:19:\"video/theme-rtl.css\";i:593;s:23:\"video/theme-rtl.min.css\";i:594;s:15:\"video/theme.css\";i:595;s:19:\"video/theme.min.css\";}}', 'on'),
(1113, '_transient_wp_styles_for_blocks', 'a:2:{s:4:\"hash\";s:32:\"d4c194055311dd6a9e111c5556cddc2a\";s:6:\"blocks\";a:7:{s:32:\"0368537a03d4b05ed11f802c802c5153\";s:0:\"\";s:32:\"500888137eafa12a508de2c588d9ffdd\";s:46:\":root :where(.wp-block-icon svg){width: 24px;}\";s:32:\"a6036e6eb2ad2df7ed8860b807868647\";s:0:\"\";s:32:\"3b46efc0a10c1dae38f584ad199c3544\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:32:\"ab4df16c9e454bfed8a404309545590d\";s:120:\":where(.wp-block-term-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-term-template.is-layout-grid){gap: 1.25em;}\";s:32:\"68ec5cad52d993402775a7503ba9efb7\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:32:\"b8b4aa19e69b9b2de0f5c27097467bd6\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}', 'on'),
(1321, '_transient_health-check-site-status-result', '{\"good\":21,\"recommended\":4,\"critical\":0}', 'on'),
(1457, '_site_transient_timeout_php_check_478252eea4acfca65f7d24ee29253bbe', '1787133368', 'off'),
(1458, '_site_transient_php_check_478252eea4acfca65f7d24ee29253bbe', 'a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:3:\"7.4\";s:12:\"is_supported\";b:1;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}', 'off'),
(1514, '_site_transient_update_core', 'O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:6:\"latest\";s:8:\"download\";s:59:\"https://downloads.wordpress.org/release/wordpress-7.0.4.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:59:\"https://downloads.wordpress.org/release/wordpress-7.0.4.zip\";s:10:\"no_content\";s:70:\"https://downloads.wordpress.org/release/wordpress-7.0.4-no-content.zip\";s:11:\"new_bundled\";s:71:\"https://downloads.wordpress.org/release/wordpress-7.0.4-new-bundled.zip\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"7.0.4\";s:7:\"version\";s:5:\"7.0.4\";s:11:\"php_version\";s:3:\"7.4\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1787045613;s:15:\"version_checked\";s:5:\"7.0.4\";s:12:\"translations\";a:0:{}}', 'off'),
(1579, '_site_transient_timeout_wp_theme_files_patterns-a579a74e131ecd65ea07a1c199729be3', '1787047413', 'off'),
(1580, '_site_transient_wp_theme_files_patterns-a579a74e131ecd65ea07a1c199729be3', 'a:2:{s:7:\"version\";s:5:\"1.0.0\";s:8:\"patterns\";a:0:{}}', 'off'),
(1583, '_site_transient_timeout_theme_roots', '1787047414', 'off'),
(1584, '_site_transient_theme_roots', 'a:4:{s:8:\"imove360\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";}', 'off'),
(1585, '_site_transient_update_themes', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1787045614;s:7:\"checked\";a:4:{s:8:\"imove360\";s:5:\"1.0.0\";s:16:\"twentytwentyfive\";s:3:\"1.5\";s:16:\"twentytwentyfour\";s:3:\"1.5\";s:17:\"twentytwentythree\";s:3:\"1.6\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:3:{s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.5\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.5.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}s:16:\"twentytwentyfour\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfour\";s:11:\"new_version\";s:3:\"1.5\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfour/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfour.1.5.zip\";s:8:\"requires\";s:3:\"6.4\";s:12:\"requires_php\";s:3:\"7.0\";}s:17:\"twentytwentythree\";a:6:{s:5:\"theme\";s:17:\"twentytwentythree\";s:11:\"new_version\";s:3:\"1.6\";s:3:\"url\";s:47:\"https://wordpress.org/themes/twentytwentythree/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/theme/twentytwentythree.1.6.zip\";s:8:\"requires\";s:3:\"6.1\";s:12:\"requires_php\";s:3:\"5.6\";}}s:12:\"translations\";a:0:{}}', 'off'),
(1586, '_site_transient_update_plugins', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1787045614;s:8:\"response\";a:3:{s:35:\"hostinger-reach/hostinger-reach.php\";O:8:\"stdClass\":13:{s:2:\"id\";s:29:\"w.org/plugins/hostinger-reach\";s:4:\"slug\";s:15:\"hostinger-reach\";s:6:\"plugin\";s:35:\"hostinger-reach/hostinger-reach.php\";s:11:\"new_version\";s:5:\"1.7.1\";s:3:\"url\";s:46:\"https://wordpress.org/plugins/hostinger-reach/\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/plugin/hostinger-reach.1.7.1.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:60:\"https://ps.w.org/hostinger-reach/assets/icon.svg?rev=3343335\";s:3:\"svg\";s:60:\"https://ps.w.org/hostinger-reach/assets/icon.svg?rev=3343335\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:71:\"https://ps.w.org/hostinger-reach/assets/banner-1544x500.png?rev=3342943\";s:2:\"1x\";s:70:\"https://ps.w.org/hostinger-reach/assets/banner-772x250.png?rev=3342943\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.0\";s:6:\"tested\";s:5:\"7.0.4\";s:12:\"requires_php\";s:3:\"8.1\";s:16:\"requires_plugins\";a:0:{}}s:23:\"hostinger/hostinger.php\";O:8:\"stdClass\":13:{s:2:\"id\";s:23:\"w.org/plugins/hostinger\";s:4:\"slug\";s:9:\"hostinger\";s:6:\"plugin\";s:23:\"hostinger/hostinger.php\";s:11:\"new_version\";s:6:\"3.0.75\";s:3:\"url\";s:40:\"https://wordpress.org/plugins/hostinger/\";s:7:\"package\";s:59:\"https://downloads.wordpress.org/plugin/hostinger.3.0.75.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:54:\"https://ps.w.org/hostinger/assets/icon.svg?rev=3097386\";s:3:\"svg\";s:54:\"https://ps.w.org/hostinger/assets/icon.svg?rev=3097386\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:65:\"https://ps.w.org/hostinger/assets/banner-1544x500.png?rev=3097370\";s:2:\"1x\";s:64:\"https://ps.w.org/hostinger/assets/banner-772x250.png?rev=3097370\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.5\";s:6:\"tested\";s:5:\"7.0.4\";s:12:\"requires_php\";s:3:\"8.1\";s:16:\"requires_plugins\";a:0:{}}s:35:\"litespeed-cache/litespeed-cache.php\";O:8:\"stdClass\":13:{s:2:\"id\";s:29:\"w.org/plugins/litespeed-cache\";s:4:\"slug\";s:15:\"litespeed-cache\";s:6:\"plugin\";s:35:\"litespeed-cache/litespeed-cache.php\";s:11:\"new_version\";s:3:\"7.9\";s:3:\"url\";s:46:\"https://wordpress.org/plugins/litespeed-cache/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/plugin/litespeed-cache.7.9.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:68:\"https://ps.w.org/litespeed-cache/assets/icon-256x256.png?rev=2554181\";s:2:\"1x\";s:68:\"https://ps.w.org/litespeed-cache/assets/icon-128x128.png?rev=2554181\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:71:\"https://ps.w.org/litespeed-cache/assets/banner-1544x500.png?rev=2554181\";s:2:\"1x\";s:70:\"https://ps.w.org/litespeed-cache/assets/banner-772x250.png?rev=2554181\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.0\";s:6:\"tested\";s:5:\"7.0.4\";s:12:\"requires_php\";s:3:\"7.4\";s:16:\"requires_plugins\";a:0:{}}}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:0:{}s:7:\"checked\";a:4:{s:55:\"hostinger-easy-onboarding/hostinger-easy-onboarding.php\";s:6:\"2.1.31\";s:35:\"hostinger-reach/hostinger-reach.php\";s:5:\"1.5.8\";s:23:\"hostinger/hostinger.php\";s:6:\"3.0.72\";s:35:\"litespeed-cache/litespeed-cache.php\";s:5:\"7.8.1\";}}', 'off');

-- --------------------------------------------------------

--
-- Table structure for table `wp_postmeta`
--

CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_postmeta`
--

INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(2, 3, '_wp_page_template', 'default'),
(5, 6, '_wp_page_template', 'page-home.php'),
(6, 7, '_wp_page_template', 'page-about.php'),
(7, 8, '_wp_page_template', 'page-features.php'),
(8, 9, '_wp_page_template', 'page-pricing.php'),
(9, 10, '_wp_page_template', 'page-contact.php'),
(10, 12, '_menu_item_type', 'post_type'),
(11, 12, '_menu_item_menu_item_parent', '0'),
(12, 12, '_menu_item_object_id', '6'),
(13, 12, '_menu_item_object', 'page'),
(14, 12, '_menu_item_target', ''),
(15, 12, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(16, 12, '_menu_item_xfn', ''),
(17, 12, '_menu_item_url', ''),
(18, 13, '_menu_item_type', 'post_type'),
(19, 13, '_menu_item_menu_item_parent', '0'),
(20, 13, '_menu_item_object_id', '7'),
(21, 13, '_menu_item_object', 'page'),
(22, 13, '_menu_item_target', ''),
(23, 13, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(24, 13, '_menu_item_xfn', ''),
(25, 13, '_menu_item_url', ''),
(26, 14, '_menu_item_type', 'post_type'),
(27, 14, '_menu_item_menu_item_parent', '0'),
(28, 14, '_menu_item_object_id', '8'),
(29, 14, '_menu_item_object', 'page'),
(30, 14, '_menu_item_target', ''),
(31, 14, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(32, 14, '_menu_item_xfn', ''),
(33, 14, '_menu_item_url', ''),
(34, 15, '_menu_item_type', 'post_type'),
(35, 15, '_menu_item_menu_item_parent', '0'),
(36, 15, '_menu_item_object_id', '9'),
(37, 15, '_menu_item_object', 'page'),
(38, 15, '_menu_item_target', ''),
(39, 15, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(40, 15, '_menu_item_xfn', ''),
(41, 15, '_menu_item_url', ''),
(42, 16, '_menu_item_type', 'post_type'),
(43, 16, '_menu_item_menu_item_parent', '0'),
(44, 16, '_menu_item_object_id', '11'),
(45, 16, '_menu_item_object', 'page'),
(46, 16, '_menu_item_target', ''),
(47, 16, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(48, 16, '_menu_item_xfn', ''),
(49, 16, '_menu_item_url', ''),
(50, 17, '_menu_item_type', 'post_type'),
(51, 17, '_menu_item_menu_item_parent', '0'),
(52, 17, '_menu_item_object_id', '10'),
(53, 17, '_menu_item_object', 'page'),
(54, 17, '_menu_item_target', ''),
(55, 17, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(56, 17, '_menu_item_xfn', ''),
(57, 17, '_menu_item_url', ''),
(58, 33, '_imove360_price', '49'),
(59, 33, '_imove360_price_period', '/month'),
(60, 33, '_imove360_tagline', 'For small brokerages just getting started'),
(61, 33, '_imove360_features_list', 'Lead Management\nUp to 3 Users\nEmail Support'),
(62, 33, '_imove360_button_text', 'Get Started'),
(63, 33, '_imove360_is_featured', ''),
(64, 33, '_imove360_badge_text', ''),
(65, 34, '_imove360_price', '99'),
(66, 34, '_imove360_price_period', '/month'),
(67, 34, '_imove360_tagline', 'For growing teams that need more power'),
(68, 34, '_imove360_features_list', 'Everything in Starter\nUp to 10 Users\nDispatch Integration\nPriority Support'),
(69, 34, '_imove360_button_text', 'Get Started'),
(70, 34, '_imove360_is_featured', '1'),
(71, 34, '_imove360_badge_text', 'POPULAR'),
(72, 35, '_imove360_price', '199'),
(73, 35, '_imove360_price_period', '/month'),
(74, 35, '_imove360_tagline', 'For established brokerages at scale'),
(75, 35, '_imove360_features_list', 'Everything in Professional\nUnlimited Users\nCustom Reporting\nDedicated Account Manager'),
(76, 35, '_imove360_button_text', 'Get Started'),
(77, 35, '_imove360_is_featured', ''),
(78, 35, '_imove360_badge_text', ''),
(79, 36, '_wp_trash_meta_status', 'publish'),
(80, 36, '_wp_trash_meta_time', '1784619590'),
(81, 6, '_edit_lock', '1785765285:1'),
(82, 39, '_wp_attached_file', '2026/07/imove360-logo.png'),
(83, 39, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:200;s:6:\"height\";i:36;s:4:\"file\";s:25:\"2026/07/imove360-logo.png\";s:8:\"filesize\";i:12239;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:24:\"imove360-logo-150x36.png\";s:5:\"width\";i:150;s:6:\"height\";i:36;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:8672;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(84, 40, '_wp_trash_meta_status', 'publish'),
(85, 40, '_wp_trash_meta_time', '1784621425'),
(86, 6, '_edit_last', '1'),
(87, 6, '_imove360_hero_heading', 'The Complete CRM For'),
(88, 6, '_imove360_hero_heading_highlight', 'Auto Transport Brokers'),
(89, 6, '_imove360_hero_text', 'IMove360 Brings Lead Management, Quotes, Scheduling, Dispatch, Payments, Document Signing, Customers Portals, and Real-Time Tracking, Together In One Integelent Platform --Helping Moving Companiea, Streamline, Operations and Grow With Confidence.'),
(90, 6, '_imove360_hero_button1_text', 'Contact Us'),
(91, 6, '_imove360_hero_button1_url', ''),
(92, 6, '_imove360_hero_button2_text', 'Explore Features'),
(93, 6, '_imove360_hero_button2_url', ''),
(94, 6, '_imove360_hero_image', '0'),
(95, 6, '_imove360_video_heading', 'Manage Every Move From'),
(96, 6, '_imove360_video_text', 'From Lead Distribution and Quote creation To Dispatch, Payment, Tracking And Reporting Imoves360 Helps moving companies Scale Operations And Increase Profitabilities.'),
(97, 6, '_imove360_video_url', 'https://www.youtube.com/watch?v=hJxaVeM7-ok'),
(98, 6, '_imove360_video_poster', '89'),
(99, 6, '_imove360_features_heading', 'Powerful Feature'),
(100, 6, '_imove360_features_subheading', 'We Help Auto Transport Brokers Run Their Entire Business From One Dashboard'),
(101, 6, '_imove360_pricing_heading', 'Choose The'),
(102, 6, '_imove360_pricing_subheading', ''),
(103, 6, '_imove360_partners_heading', 'Our Partners'),
(104, 6, '_imove360_why_heading', 'Why Choose Us'),
(105, 6, '_imove360_why_text', 'Lorem Ipsum Dolor Sit Amet, consectetur Adipiscing Elit, Seed Do Eiusmod Tempor Incididunt Ut Labore Et Dolore Magna Aliqua. Ut Enim Ad Minim Veniam'),
(106, 6, '_imove360_why_point1_title', 'All In One Business Management'),
(107, 6, '_imove360_why_point1_text', 'Manage Your Entire Moving Operation From A Single Platform'),
(108, 6, '_imove360_why_point2_title', 'Automation That Saves Time'),
(109, 6, '_imove360_why_point2_text', 'Automate Repetitive Tasks And Focus On Growing Your Business.'),
(110, 6, '_imove360_why_point3_title', 'Build To Scale With Your Business'),
(111, 6, '_imove360_why_point3_text', 'Designed To Support Moving Companies of every Size.'),
(112, 6, '_imove360_leads_heading', 'From Leads To Deliveries—Manage Every Step With Confidence'),
(113, 6, '_imove360_leads_text', 'Lorem Ipsum Dolor Sit Amet, consectetur Adipiscing Elit, Seed Do Eiusmod Tempor Incididunt Ut Labore Et Dolore Magna Aliqua. Ut Enim Ad Minim Veniam'),
(114, 6, '_imove360_stat1_number', 'Lorem +'),
(115, 6, '_imove360_stat1_label', 'Deliveries Completed'),
(116, 6, '_imove360_stat2_number', 'Lorem +'),
(117, 6, '_imove360_stat2_label', 'New Leads'),
(118, 6, '_imove360_steps_heading', 'Steps With iMove360'),
(119, 6, '_imove360_steps_subheading', 'Lorem Ipsum Dolor Sit Amet, consectetur Adipiscing Elit, Seed Do Eiusmod Tempor Incididunt Ut Labore Et Dolore Magna Aliqua. Ut Enim Ad Minim Veniam'),
(120, 6, '_imove360_dashboard_heading', 'Streamlined Dashboard For'),
(121, 6, '_imove360_dashboard_subheading', 'Monitor Your Entire Moving Operation From One Intuitive Dashboard. Track Leads, Orders, Dispatches, Payments, And Team Performance In Real Time , Helping, You Make Faster, Decisions And Improve Operational Efficiency.'),
(122, 6, '_imove360_dashboard_box_heading', 'One Dashboard. Total Business Visibility'),
(123, 6, '_imove360_dashboard_box_text', 'Lorem Ipsum Dolor Sit Amet, consectetur Adipiscing Elit, Seed Do Eiusmod Tempor Incididunt Ut Labore Et Dolore Magna Aliqua. Ut Enim Ad Minim Veniam'),
(124, 6, '_imove360_dashboard_point1', 'Real-Time Business Insights'),
(125, 6, '_imove360_dashboard_point2', 'Centralized Operations'),
(126, 6, '_imove360_dashboard_point3', 'Smart Performance Tracking'),
(127, 6, '_imove360_dashboard_point4', 'Quick Access to Key Tasks'),
(128, 6, '_imove360_dashboard_point5', 'Data-Driven Decision Making'),
(129, 6, '_imove360_dashboard_image', '71'),
(130, 6, '_imove360_testimonials_heading', 'Testimonials'),
(131, 6, '_imove360_testimonials_subheading', 'Lorem Ipsum Dolor Sit Amet, consectetur Adipiscing Elit, Seed Do Eiusmod Tempor Incididunt Ut Labore Et Dolore Magna Aliqua. Ut Enim Ad Minim Veniam'),
(132, 6, '_imove360_faq_heading', 'Frequently Asked Questions'),
(133, 6, '_imove360_faq_subheading', 'Lorem Ipsum Dolor Sit Amet, consectetur Adipiscing Elit, Seed Do Eiusmod Tempor Incididunt Ut Labore Et Dolore Magna Aliqua. Ut Enim Ad Minim Veniam'),
(134, 6, '_imove360_articles_heading', 'Articles'),
(135, 6, '_imove360_articles_subheading', 'Turn More Leads Into Successful Moves'),
(136, 6, '_imove360_cta_heading', 'Turn More Leads Into Successful Moves'),
(137, 6, '_imove360_cta_button1_text', 'Get In Touch'),
(138, 6, '_imove360_cta_button1_url', ''),
(139, 6, '_imove360_cta_button2_text', ''),
(140, 6, '_imove360_cta_button2_url', ''),
(141, 42, '_wp_attached_file', '2026/07/Hero.jpg'),
(142, 42, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:850;s:4:\"file\";s:16:\"2026/07/Hero.jpg\";s:8:\"filesize\";i:1053368;s:5:\"sizes\";a:8:{s:6:\"medium\";a:5:{s:4:\"file\";s:16:\"Hero-300x133.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:133;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7580;}s:5:\"large\";a:5:{s:4:\"file\";s:17:\"Hero-1024x453.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:453;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:52890;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:16:\"Hero-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4859;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:16:\"Hero-768x340.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:340;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:33429;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:17:\"Hero-1536x680.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:680;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:101626;}s:13:\"imove360-card\";a:5:{s:4:\"file\";s:16:\"Hero-500x350.jpg\";s:5:\"width\";i:500;s:6:\"height\";i:350;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:24297;}s:13:\"imove360-hero\";a:5:{s:4:\"file\";s:16:\"Hero-900x700.jpg\";s:5:\"width\";i:900;s:6:\"height\";i:700;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:67688;}s:13:\"imove360-blog\";a:5:{s:4:\"file\";s:16:\"Hero-400x260.jpg\";s:5:\"width\";i:400;s:6:\"height\";i:260;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:16376;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(143, 6, 'litespeed_no_cache', '1'),
(144, 43, '_wp_trash_meta_status', 'publish'),
(145, 43, '_wp_trash_meta_time', '1784706980'),
(146, 18, '_edit_lock', '1784707222:1'),
(147, 44, '_wp_attached_file', '2026/07/lead-management.png'),
(148, 44, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:55;s:6:\"height\";i:55;s:4:\"file\";s:27:\"2026/07/lead-management.png\";s:8:\"filesize\";i:855;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(149, 18, '_edit_last', '1'),
(150, 18, '_imove360_icon', '44'),
(151, 18, '_imove360_link_text', ''),
(152, 18, '_imove360_link_url', ''),
(153, 19, '_edit_lock', '1784707274:1'),
(154, 45, '_wp_attached_file', '2026/07/order-creation.png'),
(155, 45, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:55;s:6:\"height\";i:55;s:4:\"file\";s:26:\"2026/07/order-creation.png\";s:8:\"filesize\";i:586;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(156, 19, '_edit_last', '1'),
(157, 19, '_imove360_icon', '45'),
(158, 19, '_imove360_link_text', ''),
(159, 19, '_imove360_link_url', ''),
(160, 20, '_edit_lock', '1784707295:1'),
(161, 46, '_wp_attached_file', '2026/07/email-templates.png'),
(162, 46, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:55;s:6:\"height\";i:55;s:4:\"file\";s:27:\"2026/07/email-templates.png\";s:8:\"filesize\";i:766;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(163, 20, '_edit_last', '1'),
(164, 20, '_imove360_icon', '46'),
(165, 20, '_imove360_link_text', ''),
(166, 20, '_imove360_link_url', ''),
(167, 21, '_edit_lock', '1784707318:1'),
(168, 47, '_wp_attached_file', '2026/07/payment-processing.png'),
(169, 47, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:55;s:6:\"height\";i:55;s:4:\"file\";s:30:\"2026/07/payment-processing.png\";s:8:\"filesize\";i:680;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(170, 21, '_edit_last', '1'),
(171, 21, '_imove360_icon', '47'),
(172, 21, '_imove360_link_text', ''),
(173, 21, '_imove360_link_url', ''),
(174, 22, '_edit_lock', '1784707338:1'),
(175, 48, '_wp_attached_file', '2026/07/dispatch-integration.png'),
(176, 48, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:55;s:6:\"height\";i:55;s:4:\"file\";s:32:\"2026/07/dispatch-integration.png\";s:8:\"filesize\";i:1301;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(177, 22, '_edit_last', '1'),
(178, 22, '_imove360_icon', '48'),
(179, 22, '_imove360_link_text', ''),
(180, 22, '_imove360_link_url', ''),
(181, 23, '_edit_lock', '1784707358:1'),
(182, 49, '_wp_attached_file', '2026/07/analytics.png'),
(183, 49, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:55;s:6:\"height\";i:55;s:4:\"file\";s:21:\"2026/07/analytics.png\";s:8:\"filesize\";i:583;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(184, 23, '_edit_last', '1'),
(185, 23, '_imove360_icon', '49'),
(186, 23, '_imove360_link_text', ''),
(187, 23, '_imove360_link_url', ''),
(188, 50, '_wp_attached_file', '2026/07/Untitled-design.gif'),
(189, 50, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1280;s:6:\"height\";i:720;s:4:\"file\";s:27:\"2026/07/Untitled-design.gif\";s:8:\"filesize\";i:196957389;s:5:\"sizes\";a:0:{}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(190, 51, '_wp_attached_file', '2026/07/Untitled-design.png'),
(191, 51, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:2560;s:6:\"height\";i:1440;s:4:\"file\";s:27:\"2026/07/Untitled-design.png\";s:8:\"filesize\";i:5414542;s:5:\"sizes\";a:9:{s:6:\"medium\";a:5:{s:4:\"file\";s:27:\"Untitled-design-300x169.png\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:76820;}s:5:\"large\";a:5:{s:4:\"file\";s:28:\"Untitled-design-1024x576.png\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:696202;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:27:\"Untitled-design-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:37226;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:27:\"Untitled-design-768x432.png\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:421009;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:28:\"Untitled-design-1536x864.png\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1378222;}s:9:\"2048x2048\";a:5:{s:4:\"file\";s:29:\"Untitled-design-2048x1152.png\";s:5:\"width\";i:2048;s:6:\"height\";i:1152;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:2162635;}s:13:\"imove360-card\";a:5:{s:4:\"file\";s:27:\"Untitled-design-500x350.png\";s:5:\"width\";i:500;s:6:\"height\";i:350;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:233281;}s:13:\"imove360-hero\";a:5:{s:4:\"file\";s:27:\"Untitled-design-900x700.png\";s:5:\"width\";i:900;s:6:\"height\";i:700;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:701709;}s:13:\"imove360-blog\";a:5:{s:4:\"file\";s:27:\"Untitled-design-400x260.png\";s:5:\"width\";i:400;s:6:\"height\";i:260;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:146416;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(192, 52, '_wp_trash_meta_status', 'publish'),
(193, 52, '_wp_trash_meta_time', '1784718901'),
(212, 59, '_wp_attached_file', '2026/07/Frame-115.png'),
(213, 59, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:155;s:6:\"height\";i:29;s:4:\"file\";s:21:\"2026/07/Frame-115.png\";s:8:\"filesize\";i:3376;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"Frame-115-150x29.png\";s:5:\"width\";i:150;s:6:\"height\";i:29;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3734;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(214, 58, '_edit_last', '1'),
(215, 58, '_edit_lock', '1784736894:1'),
(216, 58, '_thumbnail_id', '59'),
(217, 58, '_imove360_link_url', 'https://logoipsum.com'),
(218, 61, '_wp_attached_file', '2026/07/Frame-116.png'),
(219, 61, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:186;s:6:\"height\";i:41;s:4:\"file\";s:21:\"2026/07/Frame-116.png\";s:8:\"filesize\";i:3046;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"Frame-116-150x41.png\";s:5:\"width\";i:150;s:6:\"height\";i:41;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:3482;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(220, 60, '_edit_last', '1'),
(221, 60, '_thumbnail_id', '61'),
(222, 60, '_imove360_link_url', ''),
(223, 60, '_edit_lock', '1784736935:1'),
(224, 63, '_wp_attached_file', '2026/07/Frame-117.png'),
(225, 63, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:174;s:6:\"height\";i:39;s:4:\"file\";s:21:\"2026/07/Frame-117.png\";s:8:\"filesize\";i:4975;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"Frame-117-150x39.png\";s:5:\"width\";i:150;s:6:\"height\";i:39;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6386;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(226, 62, '_edit_last', '1'),
(227, 62, '_thumbnail_id', '63'),
(228, 62, '_imove360_link_url', ''),
(229, 62, '_edit_lock', '1784736980:1'),
(230, 65, '_wp_attached_file', '2026/07/Frame-118.png'),
(231, 65, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:169;s:6:\"height\";i:40;s:4:\"file\";s:21:\"2026/07/Frame-118.png\";s:8:\"filesize\";i:2334;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"Frame-118-150x40.png\";s:5:\"width\";i:150;s:6:\"height\";i:40;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:2588;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(232, 64, '_edit_last', '1'),
(233, 64, '_thumbnail_id', '65'),
(234, 64, '_imove360_link_url', ''),
(235, 64, '_edit_lock', '1784737009:1'),
(236, 67, '_wp_attached_file', '2026/07/Frame-120.png'),
(237, 67, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:175;s:6:\"height\";i:40;s:4:\"file\";s:21:\"2026/07/Frame-120.png\";s:8:\"filesize\";i:2855;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"Frame-120-150x40.png\";s:5:\"width\";i:150;s:6:\"height\";i:40;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1754;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(238, 66, '_edit_last', '1'),
(239, 66, '_thumbnail_id', '67'),
(240, 66, '_imove360_link_url', ''),
(241, 66, '_edit_lock', '1784737037:1'),
(242, 69, '_wp_attached_file', '2026/07/Frame-121.png'),
(243, 69, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:168;s:6:\"height\";i:41;s:4:\"file\";s:21:\"2026/07/Frame-121.png\";s:8:\"filesize\";i:3488;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"Frame-121-150x41.png\";s:5:\"width\";i:150;s:6:\"height\";i:41;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:4040;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(244, 68, '_edit_last', '1'),
(245, 68, '_thumbnail_id', '69'),
(246, 68, '_imove360_link_url', ''),
(247, 68, '_edit_lock', '1784737216:1'),
(250, 6, '_imove360_why_point1_icon', '72'),
(251, 6, '_imove360_why_point2_icon', '73'),
(252, 6, '_imove360_why_point3_icon', '74'),
(253, 71, '_wp_attached_file', '2026/07/Frame-107.png'),
(254, 71, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:810;s:6:\"height\";i:600;s:4:\"file\";s:21:\"2026/07/Frame-107.png\";s:8:\"filesize\";i:570868;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"Frame-107-300x222.png\";s:5:\"width\";i:300;s:6:\"height\";i:222;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:67847;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"Frame-107-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:25480;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"Frame-107-768x569.png\";s:5:\"width\";i:768;s:6:\"height\";i:569;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:449837;}s:13:\"imove360-card\";a:5:{s:4:\"file\";s:21:\"Frame-107-500x350.png\";s:5:\"width\";i:500;s:6:\"height\";i:350;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:186447;}s:13:\"imove360-blog\";a:5:{s:4:\"file\";s:21:\"Frame-107-400x260.png\";s:5:\"width\";i:400;s:6:\"height\";i:260;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:111422;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(255, 72, '_wp_attached_file', '2026/07/WhatsApp-Image-2026-07-22-at-10.42.04-PM-1.jpeg'),
(256, 72, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:160;s:6:\"height\";i:160;s:4:\"file\";s:55:\"2026/07/WhatsApp-Image-2026-07-22-at-10.42.04-PM-1.jpeg\";s:8:\"filesize\";i:7653;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:55:\"WhatsApp-Image-2026-07-22-at-10.42.04-PM-1-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5253;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(257, 73, '_wp_attached_file', '2026/07/WhatsApp-Image-2026-07-22-at-10.42.04-PM.jpeg'),
(258, 73, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:160;s:6:\"height\";i:160;s:4:\"file\";s:53:\"2026/07/WhatsApp-Image-2026-07-22-at-10.42.04-PM.jpeg\";s:8:\"filesize\";i:6471;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:53:\"WhatsApp-Image-2026-07-22-at-10.42.04-PM-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4191;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(259, 74, '_wp_attached_file', '2026/07/WhatsApp-Image-2026-07-22-at-10.42.03-PM.jpeg'),
(260, 74, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:160;s:6:\"height\";i:160;s:4:\"file\";s:53:\"2026/07/WhatsApp-Image-2026-07-22-at-10.42.03-PM.jpeg\";s:8:\"filesize\";i:5358;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:53:\"WhatsApp-Image-2026-07-22-at-10.42.03-PM-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3189;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(263, 6, '_imove360_video_heading_highlight', 'Lead To Delivery'),
(264, 6, '_imove360_video_heading_after', ''),
(265, 6, '_imove360_pricing_heading_highlight', 'Perfect Plan'),
(266, 6, '_imove360_pricing_heading_after', 'For Your Business'),
(267, 6, '_imove360_dashboard_heading_highlight', 'Complete Control'),
(268, 6, '_imove360_dashboard_heading_after', ''),
(281, 83, '_edit_lock', '1784810493:1'),
(282, 83, '_edit_last', '1'),
(283, 83, '_imove360_role', 'Software Enginer/Sun Technology'),
(284, 83, '_imove360_rating', '5'),
(285, 24, '_edit_lock', '1784810553:1'),
(286, 24, '_edit_last', '1'),
(287, 84, '_wp_trash_meta_status', 'publish'),
(288, 84, '_wp_trash_meta_time', '1784810947'),
(289, 86, '_wp_trash_meta_status', 'publish'),
(290, 86, '_wp_trash_meta_time', '1785748087'),
(291, 87, '_edit_lock', '1785748476:1'),
(292, 87, '_wp_trash_meta_status', 'publish'),
(293, 87, '_wp_trash_meta_time', '1785748497'),
(294, 88, '_wp_attached_file', '2026/08/site-video.mp4'),
(295, 88, '_wp_attachment_metadata', 'a:12:{s:7:\"bitrate\";i:12194274;s:8:\"filesize\";i:23191567;s:9:\"mime_type\";s:9:\"video/mp4\";s:6:\"length\";i:15;s:16:\"length_formatted\";s:4:\"0:15\";s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:10:\"fileformat\";s:3:\"mp4\";s:10:\"dataformat\";s:9:\"quicktime\";s:5:\"codec\";s:16:\"H.264/MPEG-4 AVC\";s:5:\"audio\";a:9:{s:10:\"dataformat\";s:3:\"mp4\";s:7:\"bitrate\";i:128053;s:5:\"codec\";s:19:\"ISO/IEC 14496-3 AAC\";s:11:\"sample_rate\";d:48000;s:8:\"channels\";i:2;s:15:\"bits_per_sample\";i:16;s:8:\"lossless\";b:0;s:11:\"channelmode\";s:6:\"stereo\";s:17:\"compression_ratio\";d:0.08336783854166667;}s:17:\"created_timestamp\";i:-2082844800;}'),
(296, 89, '_wp_attached_file', '2026/08/site-video1.mp4'),
(297, 89, '_wp_attachment_metadata', 'a:12:{s:7:\"bitrate\";i:7833566;s:8:\"filesize\";i:14716740;s:9:\"mime_type\";s:9:\"video/mp4\";s:6:\"length\";i:15;s:16:\"length_formatted\";s:4:\"0:15\";s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:10:\"fileformat\";s:3:\"mp4\";s:10:\"dataformat\";s:9:\"quicktime\";s:5:\"codec\";s:16:\"H.264/MPEG-4 AVC\";s:5:\"audio\";a:9:{s:10:\"dataformat\";s:3:\"mp4\";s:7:\"bitrate\";i:2276;s:5:\"codec\";s:19:\"ISO/IEC 14496-3 AAC\";s:11:\"sample_rate\";d:48000;s:8:\"channels\";i:2;s:15:\"bits_per_sample\";i:16;s:8:\"lossless\";b:0;s:11:\"channelmode\";s:6:\"stereo\";s:17:\"compression_ratio\";d:0.0014817708333333334;}s:17:\"created_timestamp\";i:-2082844800;}'),
(298, 90, '_wp_attached_file', '2026/08/site-video1-1.mp4'),
(299, 90, '_wp_attachment_metadata', 'a:12:{s:7:\"bitrate\";i:7833566;s:8:\"filesize\";i:14716740;s:9:\"mime_type\";s:9:\"video/mp4\";s:6:\"length\";i:15;s:16:\"length_formatted\";s:4:\"0:15\";s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:10:\"fileformat\";s:3:\"mp4\";s:10:\"dataformat\";s:9:\"quicktime\";s:5:\"codec\";s:16:\"H.264/MPEG-4 AVC\";s:5:\"audio\";a:9:{s:10:\"dataformat\";s:3:\"mp4\";s:7:\"bitrate\";i:2276;s:5:\"codec\";s:19:\"ISO/IEC 14496-3 AAC\";s:11:\"sample_rate\";d:48000;s:8:\"channels\";i:2;s:15:\"bits_per_sample\";i:16;s:8:\"lossless\";b:0;s:11:\"channelmode\";s:6:\"stereo\";s:17:\"compression_ratio\";d:0.0014817708333333334;}s:17:\"created_timestamp\";i:-2082844800;}');

-- --------------------------------------------------------

--
-- Table structure for table `wp_posts`
--

CREATE TABLE `wp_posts` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `post_author` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_posts`
--

INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(1, 1, '2026-07-21 07:24:37', '2026-07-21 07:24:37', '<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->', 'Hello world!', '', 'publish', 'open', 'open', '', 'hello-world', '', '', '2026-07-21 07:24:37', '2026-07-21 07:24:37', '', 0, 'http://imove360.triviio.com/?p=1', 0, 'post', '', 1),
(3, 1, '2026-07-21 07:24:37', '2026-07-21 07:24:37', '<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we are</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Our website address is: http://imove360.triviio.com.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comments</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Media</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Embedded content from other websites</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we share your data with</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How long we retain your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What rights you have over your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Where your data is sent</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p>\n<!-- /wp:paragraph -->\n', 'Privacy Policy', '', 'draft', 'closed', 'open', '', 'privacy-policy', '', '', '2026-07-21 07:24:37', '2026-07-21 07:24:37', '', 0, 'http://imove360.triviio.com/?page_id=3', 0, 'page', '', 0),
(4, 0, '2026-07-21 07:24:37', '2026-07-21 07:24:37', '<!-- wp:page-list /-->', 'Navigation', '', 'publish', 'closed', 'closed', '', 'navigation', '', '', '2026-07-21 07:24:37', '2026-07-21 07:24:37', '', 0, 'http://imove360.triviio.com/index.php/2026/07/21/navigation/', 0, 'wp_navigation', '', 0),
(6, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Home', '', 'publish', 'closed', 'closed', '', 'home', '', '', '2026-08-03 13:48:01', '2026-08-03 13:48:01', '', 0, 'https://imove360.triviio.com/home/', 0, 'page', '', 0),
(7, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'About Us', '', 'publish', 'closed', 'closed', '', 'about-us', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/about-us/', 0, 'page', '', 0),
(8, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Features', '', 'publish', 'closed', 'closed', '', 'features', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/features/', 0, 'page', '', 0),
(9, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Pricing', '', 'publish', 'closed', 'closed', '', 'pricing', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/pricing/', 0, 'page', '', 0),
(10, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Contact Us', '', 'publish', 'closed', 'closed', '', 'contact-us', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/contact-us/', 0, 'page', '', 0),
(11, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Blog', '', 'publish', 'closed', 'closed', '', 'blog', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/blog/', 0, 'page', '', 0),
(12, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', ' ', '', '', 'publish', 'closed', 'closed', '', '12', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/12/', 0, 'nav_menu_item', '', 0),
(13, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', ' ', '', '', 'publish', 'closed', 'closed', '', '13', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/13/', 2, 'nav_menu_item', '', 0),
(14, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', ' ', '', '', 'publish', 'closed', 'closed', '', '14', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/14/', 3, 'nav_menu_item', '', 0),
(15, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', ' ', '', '', 'publish', 'closed', 'closed', '', '15', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/15/', 4, 'nav_menu_item', '', 0),
(16, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', ' ', '', '', 'publish', 'closed', 'closed', '', '16', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/16/', 5, 'nav_menu_item', '', 0),
(17, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', ' ', '', '', 'publish', 'closed', 'closed', '', '17', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/17/', 6, 'nav_menu_item', '', 0),
(18, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Capture and organize leads while automatically assigning them to the right agent.', 'Lead Management & Distribution', '', 'publish', 'closed', 'closed', '', 'lead-management-distribution', '', '', '2026-07-22 08:00:12', '2026-07-22 08:00:12', '', 0, 'https://imove360.triviio.com/feature/lead-management-distribution/', 0, 'imove_feature', '', 0),
(19, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Generate quotes and orders in seconds with standardized pricing.', 'Quote & Order Creation', '', 'publish', 'closed', 'closed', '', 'quote-order-creation', '', '', '2026-07-22 08:01:14', '2026-07-22 08:01:14', '', 0, 'https://imove360.triviio.com/feature/quote-order-creation/', 1, 'imove_feature', '', 0),
(20, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Save time with reusable, branded templates for every stage of the move.', 'Email Templates', '', 'publish', 'closed', 'closed', '', 'email-templates', '', '', '2026-07-22 08:01:35', '2026-07-22 08:01:35', '', 0, 'https://imove360.triviio.com/feature/email-templates/', 2, 'imove_feature', '', 0),
(21, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Accept and process secure payments directly through the platform.', 'Payment Processing', '', 'publish', 'closed', 'closed', '', 'payment-processing', '', '', '2026-07-22 08:01:57', '2026-07-22 08:01:57', '', 0, 'https://imove360.triviio.com/feature/payment-processing/', 3, 'imove_feature', '', 0),
(22, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Connect carriers and dispatch loads without leaving your dashboard.', 'Dispatch Integration', '', 'publish', 'closed', 'closed', '', 'dispatch-integration', '', '', '2026-07-22 08:02:17', '2026-07-22 08:02:17', '', 0, 'https://imove360.triviio.com/feature/dispatch-integration/', 4, 'imove_feature', '', 0),
(23, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Track performance with real-time reports across your whole business.', 'Analytics & Reporting', '', 'publish', 'closed', 'closed', '', 'analytics-reporting', '', '', '2026-07-22 08:02:37', '2026-07-22 08:02:37', '', 0, 'https://imove360.triviio.com/feature/analytics-reporting/', 5, 'imove_feature', '', 0),
(24, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Most brokers are fully onboarded within a few business days.', 'How long does setup take?', '', 'publish', 'closed', 'closed', '', 'how-long-does-setup-take', '', '', '2026-07-23 12:42:32', '2026-07-23 12:42:32', '', 0, 'https://imove360.triviio.com/faq/how-long-does-setup-take/', 0, 'imove_faq', '', 0),
(25, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Yes, our team helps migrate leads, orders and contacts at no extra cost.', 'Can I import my existing data?', '', 'publish', 'closed', 'closed', '', 'can-i-import-my-existing-data', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/faq/can-i-import-my-existing-data/', 1, 'imove_faq', '', 0),
(26, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Plans are billed monthly with no long-term commitment required.', 'Is there a contract?', '', 'publish', 'closed', 'closed', '', 'is-there-a-contract', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/faq/is-there-a-contract/', 2, 'imove_faq', '', 0),
(27, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Every plan includes email support; higher tiers include priority phone support.', 'Do you offer support?', '', 'publish', 'closed', 'closed', '', 'do-you-offer-support', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/faq/do-you-offer-support/', 3, 'imove_faq', '', 0),
(28, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Bring every lead into one place automatically.', 'Capture & Manage Leads', '', 'publish', 'closed', 'closed', '', 'capture-manage-leads', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/step/capture-manage-leads/', 0, 'imove_step', '', 0),
(29, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Turn leads into confirmed, priced orders fast.', 'Create Quotes & Confirm Orders', '', 'publish', 'closed', 'closed', '', 'create-quotes-confirm-orders', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/step/create-quotes-confirm-orders/', 1, 'imove_step', '', 0),
(30, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Assign carriers and schedule pickups with ease.', 'Schedule & Dispatch', '', 'publish', 'closed', 'closed', '', 'schedule-dispatch', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/step/schedule-dispatch/', 2, 'imove_step', '', 0),
(31, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Keep customers updated automatically at every step.', 'Track Progress & Communicate', '', 'publish', 'closed', 'closed', '', 'track-progress-communicate', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/step/track-progress-communicate/', 3, 'imove_step', '', 0),
(32, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', 'Close out orders and use reporting to grow your business.', 'Complete, Analyze & Grow', '', 'publish', 'closed', 'closed', '', 'complete-analyze-grow', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/step/complete-analyze-grow/', 4, 'imove_step', '', 0),
(33, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Starter', '', 'publish', 'closed', 'closed', '', 'starter', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/plan/starter/', 0, 'imove_plan', '', 0),
(34, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Professional', '', 'publish', 'closed', 'closed', '', 'professional', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/plan/professional/', 0, 'imove_plan', '', 0),
(35, 1, '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 'Enterprise', '', 'publish', 'closed', 'closed', '', 'enterprise', '', '', '2026-07-21 07:36:29', '2026-07-21 07:36:29', '', 0, 'https://imove360.triviio.com/plan/enterprise/', 0, 'imove_plan', '', 0),
(36, 1, '2026-07-21 07:39:50', '2026-07-21 07:39:50', '{\n    \"blogname\": {\n        \"value\": \"imove360\",\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-07-21 07:39:50\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', 'f77e22d4-e682-417b-afd0-f5e1d153b128', '', '', '2026-07-21 07:39:50', '2026-07-21 07:39:50', '', 0, 'https://imove360.triviio.com/f77e22d4-e682-417b-afd0-f5e1d153b128/', 0, 'customize_changeset', '', 0),
(38, 1, '2026-07-21 07:46:33', '2026-07-21 07:46:33', '{\"version\": 3, \"isGlobalStylesUserThemeJSON\": true }', 'Custom Styles', '', 'publish', 'closed', 'closed', '', 'wp-global-styles-imove360', '', '', '2026-07-21 07:46:33', '2026-07-21 07:46:33', '', 0, 'https://imove360.triviio.com/wp-global-styles-imove360/', 0, 'wp_global_styles', '', 0),
(39, 1, '2026-07-21 08:10:00', '2026-07-21 08:10:00', '', 'imove360-logo', '', 'inherit', 'open', 'closed', '', 'imove360-logo', '', '', '2026-07-21 08:10:00', '2026-07-21 08:10:00', '', 0, 'https://imove360.triviio.com/wp-content/uploads/2026/07/imove360-logo.png', 0, 'attachment', 'image/png', 0),
(40, 1, '2026-07-21 08:10:25', '2026-07-21 08:10:25', '{\n    \"site_icon\": {\n        \"value\": 39,\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-07-21 08:10:25\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', '0e9b7b9d-3179-4dd6-8b73-416cd6afe2fe', '', '', '2026-07-21 08:10:25', '2026-07-21 08:10:25', '', 0, 'https://imove360.triviio.com/0e9b7b9d-3179-4dd6-8b73-416cd6afe2fe/', 0, 'customize_changeset', '', 0),
(41, 1, '2026-07-21 08:19:06', '2026-07-21 08:19:06', '', 'Home', '', 'inherit', 'closed', 'closed', '', '6-revision-v1', '', '', '2026-07-21 08:19:06', '2026-07-21 08:19:06', '', 6, 'https://imove360.triviio.com/?p=41', 0, 'revision', '', 0),
(42, 1, '2026-07-21 08:33:11', '2026-07-21 08:33:11', '', 'Hero', '', 'inherit', 'open', 'closed', '', 'hero', '', '', '2026-07-21 08:33:11', '2026-07-21 08:33:11', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Hero.jpg', 0, 'attachment', 'image/jpeg', 0),
(43, 1, '2026-07-22 07:56:20', '2026-07-22 07:56:20', '{\n    \"imove360::custom_logo\": {\n        \"value\": 39,\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-07-22 07:56:20\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', 'a2a7f82e-b5a6-487e-80d2-2c0a2a019e5a', '', '', '2026-07-22 07:56:20', '2026-07-22 07:56:20', '', 0, 'https://imove360.triviio.com/a2a7f82e-b5a6-487e-80d2-2c0a2a019e5a/', 0, 'customize_changeset', '', 0),
(44, 1, '2026-07-22 08:00:08', '2026-07-22 08:00:08', '', 'lead-management', '', 'inherit', 'open', 'closed', '', 'lead-management', '', '', '2026-07-22 08:00:08', '2026-07-22 08:00:08', '', 18, 'https://imove360.triviio.com/wp-content/uploads/2026/07/lead-management.png', 0, 'attachment', 'image/png', 0),
(45, 1, '2026-07-22 08:01:10', '2026-07-22 08:01:10', '', 'order-creation', '', 'inherit', 'open', 'closed', '', 'order-creation', '', '', '2026-07-22 08:01:10', '2026-07-22 08:01:10', '', 19, 'https://imove360.triviio.com/wp-content/uploads/2026/07/order-creation.png', 0, 'attachment', 'image/png', 0),
(46, 1, '2026-07-22 08:01:31', '2026-07-22 08:01:31', '', 'email-templates', '', 'inherit', 'open', 'closed', '', 'email-templates-2', '', '', '2026-07-22 08:01:31', '2026-07-22 08:01:31', '', 20, 'https://imove360.triviio.com/wp-content/uploads/2026/07/email-templates.png', 0, 'attachment', 'image/png', 0),
(47, 1, '2026-07-22 08:01:53', '2026-07-22 08:01:53', '', 'payment-processing', '', 'inherit', 'open', 'closed', '', 'payment-processing-2', '', '', '2026-07-22 08:01:53', '2026-07-22 08:01:53', '', 21, 'https://imove360.triviio.com/wp-content/uploads/2026/07/payment-processing.png', 0, 'attachment', 'image/png', 0),
(48, 1, '2026-07-22 08:02:14', '2026-07-22 08:02:14', '', 'dispatch-integration', '', 'inherit', 'open', 'closed', '', 'dispatch-integration-2', '', '', '2026-07-22 08:02:14', '2026-07-22 08:02:14', '', 22, 'https://imove360.triviio.com/wp-content/uploads/2026/07/dispatch-integration.png', 0, 'attachment', 'image/png', 0),
(49, 1, '2026-07-22 08:02:34', '2026-07-22 08:02:34', '', 'analytics', '', 'inherit', 'open', 'closed', '', 'analytics', '', '', '2026-07-22 08:02:34', '2026-07-22 08:02:34', '', 23, 'https://imove360.triviio.com/wp-content/uploads/2026/07/analytics.png', 0, 'attachment', 'image/png', 0),
(50, 1, '2026-07-22 08:29:47', '2026-07-22 08:29:47', '', 'Untitled design', '', 'inherit', 'open', 'closed', '', 'untitled-design', '', '', '2026-07-22 08:29:47', '2026-07-22 08:29:47', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Untitled-design.gif', 0, 'attachment', 'image/gif', 0),
(51, 1, '2026-07-22 08:31:34', '2026-07-22 08:31:34', '', 'Untitled design', '', 'inherit', 'open', 'closed', '', 'untitled-design-2', '', '', '2026-07-22 08:31:34', '2026-07-22 08:31:34', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Untitled-design.png', 0, 'attachment', 'image/png', 0),
(52, 1, '2026-07-22 11:15:01', '2026-07-22 11:15:01', '{\n    \"site_icon\": {\n        \"value\": \"\",\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-07-22 11:15:01\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', 'd3862344-a542-4cf7-b3f9-c889f547a3f7', '', '', '2026-07-22 11:15:01', '2026-07-22 11:15:01', '', 0, 'https://imove360.triviio.com/d3862344-a542-4cf7-b3f9-c889f547a3f7/', 0, 'customize_changeset', '', 0),
(58, 1, '2026-07-22 16:17:13', '2026-07-22 16:17:13', '', 'logoipsum', '', 'publish', 'closed', 'closed', '', 'logoipsum', '', '', '2026-07-22 16:17:13', '2026-07-22 16:17:13', '', 0, 'https://imove360.triviio.com/?post_type=imove_partner&#038;p=58', 0, 'imove_partner', '', 0),
(59, 1, '2026-07-22 16:16:15', '2026-07-22 16:16:15', '', 'Frame 115', '', 'inherit', 'open', 'closed', '', 'frame-115', '', '', '2026-07-22 16:16:15', '2026-07-22 16:16:15', '', 58, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Frame-115.png', 0, 'attachment', 'image/png', 0),
(60, 1, '2026-07-22 16:17:51', '2026-07-22 16:17:51', '', 'Frame 116', '', 'publish', 'closed', 'closed', '', 'frame-116', '', '', '2026-07-22 16:17:51', '2026-07-22 16:17:51', '', 0, 'https://imove360.triviio.com/?post_type=imove_partner&#038;p=60', 0, 'imove_partner', '', 0),
(61, 1, '2026-07-22 16:17:39', '2026-07-22 16:17:39', '', 'Frame 116', '', 'inherit', 'open', 'closed', '', 'frame-116', '', '', '2026-07-22 16:17:39', '2026-07-22 16:17:39', '', 60, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Frame-116.png', 0, 'attachment', 'image/png', 0),
(62, 1, '2026-07-22 16:18:24', '2026-07-22 16:18:24', '', 'Frame 117', '', 'publish', 'closed', 'closed', '', 'frame-117', '', '', '2026-07-22 16:18:24', '2026-07-22 16:18:24', '', 0, 'https://imove360.triviio.com/?post_type=imove_partner&#038;p=62', 0, 'imove_partner', '', 0),
(63, 1, '2026-07-22 16:18:14', '2026-07-22 16:18:14', '', 'Frame 117', '', 'inherit', 'open', 'closed', '', 'frame-117', '', '', '2026-07-22 16:18:14', '2026-07-22 16:18:14', '', 62, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Frame-117.png', 0, 'attachment', 'image/png', 0),
(64, 1, '2026-07-22 16:19:10', '2026-07-22 16:19:10', '', 'Frame 118', '', 'publish', 'closed', 'closed', '', 'frame-118', '', '', '2026-07-22 16:19:10', '2026-07-22 16:19:10', '', 0, 'https://imove360.triviio.com/?post_type=imove_partner&#038;p=64', 0, 'imove_partner', '', 0),
(65, 1, '2026-07-22 16:18:58', '2026-07-22 16:18:58', '', 'Frame 118', '', 'inherit', 'open', 'closed', '', 'frame-118', '', '', '2026-07-22 16:18:58', '2026-07-22 16:18:58', '', 64, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Frame-118.png', 0, 'attachment', 'image/png', 0),
(66, 1, '2026-07-22 16:19:39', '2026-07-22 16:19:39', '', 'Frame 120', '', 'publish', 'closed', 'closed', '', 'frame-120', '', '', '2026-07-22 16:19:39', '2026-07-22 16:19:39', '', 0, 'https://imove360.triviio.com/?post_type=imove_partner&#038;p=66', 0, 'imove_partner', '', 0),
(67, 1, '2026-07-22 16:19:29', '2026-07-22 16:19:29', '', 'Frame 120', '', 'inherit', 'open', 'closed', '', 'frame-120', '', '', '2026-07-22 16:19:29', '2026-07-22 16:19:29', '', 66, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Frame-120.png', 0, 'attachment', 'image/png', 0),
(68, 1, '2026-07-22 16:20:06', '2026-07-22 16:20:06', '', 'Frame 121', '', 'publish', 'closed', 'closed', '', 'frame-121', '', '', '2026-07-22 16:20:06', '2026-07-22 16:20:06', '', 0, 'https://imove360.triviio.com/?post_type=imove_partner&#038;p=68', 0, 'imove_partner', '', 0),
(69, 1, '2026-07-22 16:19:57', '2026-07-22 16:19:57', '', 'Frame 121', '', 'inherit', 'open', 'closed', '', 'frame-121', '', '', '2026-07-22 16:19:57', '2026-07-22 16:19:57', '', 68, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Frame-121.png', 0, 'attachment', 'image/png', 0),
(71, 1, '2026-07-22 16:26:59', '2026-07-22 16:26:59', '', 'Frame 107', '', 'inherit', 'open', 'closed', '', 'frame-107', '', '', '2026-07-22 16:26:59', '2026-07-22 16:26:59', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/07/Frame-107.png', 0, 'attachment', 'image/png', 0),
(72, 1, '2026-07-23 06:45:58', '2026-07-23 06:45:58', '', 'WhatsApp Image 2026-07-22 at 10.42.04 PM (1)', '', 'inherit', 'open', 'closed', '', 'whatsapp-image-2026-07-22-at-10-42-04-pm-1', '', '', '2026-07-23 06:45:58', '2026-07-23 06:45:58', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/07/WhatsApp-Image-2026-07-22-at-10.42.04-PM-1.jpeg', 0, 'attachment', 'image/jpeg', 0),
(73, 1, '2026-07-23 06:46:20', '2026-07-23 06:46:20', '', 'WhatsApp Image 2026-07-22 at 10.42.04 PM', '', 'inherit', 'open', 'closed', '', 'whatsapp-image-2026-07-22-at-10-42-04-pm', '', '', '2026-07-23 06:46:20', '2026-07-23 06:46:20', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/07/WhatsApp-Image-2026-07-22-at-10.42.04-PM.jpeg', 0, 'attachment', 'image/jpeg', 0),
(74, 1, '2026-07-23 06:46:35', '2026-07-23 06:46:35', '', 'WhatsApp Image 2026-07-22 at 10.42.03 PM', '', 'inherit', 'open', 'closed', '', 'whatsapp-image-2026-07-22-at-10-42-03-pm', '', '', '2026-07-23 06:46:35', '2026-07-23 06:46:35', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/07/WhatsApp-Image-2026-07-22-at-10.42.03-PM.jpeg', 0, 'attachment', 'image/jpeg', 0),
(83, 1, '2026-07-23 12:40:18', '2026-07-23 12:40:18', '<!-- wp:paragraph -->\n<p>This is the testing testimonial.</p>\n<!-- /wp:paragraph -->', 'testing', '', 'publish', 'closed', 'closed', '', 'testing', '', '', '2026-07-23 12:40:19', '2026-07-23 12:40:19', '', 0, 'https://imove360.triviio.com/?post_type=imove_testimonial&#038;p=83', 0, 'imove_testimonial', '', 0),
(84, 1, '2026-07-23 12:49:07', '2026-07-23 12:49:07', '{\n    \"imove360::header_facebook\": {\n        \"value\": \"www.facebook.com/#\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-07-23 12:49:07\"\n    },\n    \"imove360::header_twitter\": {\n        \"value\": \"www.twitter.com/#\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-07-23 12:49:07\"\n    },\n    \"imove360::header_linkedin\": {\n        \"value\": \"www.linkedin.com/#\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-07-23 12:49:07\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', '538a75e4-5c12-44d5-9ab3-e17f1485831c', '', '', '2026-07-23 12:49:07', '2026-07-23 12:49:07', '', 0, 'https://imove360.triviio.com/538a75e4-5c12-44d5-9ab3-e17f1485831c/', 0, 'customize_changeset', '', 0),
(86, 1, '2026-08-03 09:08:07', '2026-08-03 09:08:07', '{\n    \"imove360::header_email\": {\n        \"value\": \"abc@gmail.com\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-08-03 09:08:07\"\n    },\n    \"imove360::header_phone\": {\n        \"value\": \"999999999\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-08-03 09:08:07\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', 'f8d58b0a-0bc7-4301-a0cd-ee7fb4edb68b', '', '', '2026-08-03 09:08:07', '2026-08-03 09:08:07', '', 0, 'https://imove360.triviio.com/f8d58b0a-0bc7-4301-a0cd-ee7fb4edb68b/', 0, 'customize_changeset', '', 0),
(87, 1, '2026-08-03 09:14:57', '2026-08-03 09:14:57', '{\n    \"imove360::header_email\": {\n        \"value\": \"imove360@gmail.com\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-08-03 09:14:36\"\n    },\n    \"imove360::header_phone\": {\n        \"value\": \"+ 000000000\",\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-08-03 09:14:57\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', 'a24585a9-b968-4e5e-bfe3-7da14e1f13ad', '', '', '2026-08-03 09:14:57', '2026-08-03 09:14:57', '', 0, 'https://imove360.triviio.com/?p=87', 0, 'customize_changeset', '', 0),
(88, 1, '2026-08-03 12:15:48', '2026-08-03 12:15:48', '', 'site-video', '', 'inherit', 'open', 'closed', '', 'site-video', '', '', '2026-08-03 12:15:48', '2026-08-03 12:15:48', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/08/site-video.mp4', 0, 'attachment', 'video/mp4', 0),
(89, 1, '2026-08-03 12:21:21', '2026-08-03 12:21:21', '', 'site-video1', '', 'inherit', 'open', 'closed', '', 'site-video1', '', '', '2026-08-03 12:21:21', '2026-08-03 12:21:21', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/08/site-video1.mp4', 0, 'attachment', 'video/mp4', 0),
(90, 1, '2026-08-03 12:26:51', '2026-08-03 12:26:51', '', 'site-video1', '', 'inherit', 'open', 'closed', '', 'site-video1-2', '', '', '2026-08-03 12:26:51', '2026-08-03 12:26:51', '', 6, 'https://imove360.triviio.com/wp-content/uploads/2026/08/site-video1-1.mp4', 0, 'attachment', 'video/mp4', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_termmeta`
--

CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_terms`
--

CREATE TABLE `wp_terms` (
  `term_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_terms`
--

INSERT INTO `wp_terms` (`term_id`, `name`, `slug`, `term_group`) VALUES
(1, 'Uncategorized', 'uncategorized', 0),
(2, 'Main Menu', 'main-menu', 0),
(3, 'imove360', 'imove360', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_relationships`
--

CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_relationships`
--

INSERT INTO `wp_term_relationships` (`object_id`, `term_taxonomy_id`, `term_order`) VALUES
(1, 1, 0),
(12, 2, 0),
(13, 2, 0),
(14, 2, 0),
(15, 2, 0),
(16, 2, 0),
(17, 2, 0),
(38, 3, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_taxonomy`
--

CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_taxonomy`
--

INSERT INTO `wp_term_taxonomy` (`term_taxonomy_id`, `term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES
(1, 1, 'category', '', 0, 1),
(2, 2, 'nav_menu', '', 0, 6),
(3, 3, 'wp_theme', '', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `wp_usermeta`
--

CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_usermeta`
--

INSERT INTO `wp_usermeta` (`umeta_id`, `user_id`, `meta_key`, `meta_value`) VALUES
(1, 1, 'nickname', 'tirthabig0@gmail.com'),
(2, 1, 'first_name', ''),
(3, 1, 'last_name', ''),
(4, 1, 'description', ''),
(5, 1, 'rich_editing', 'true'),
(6, 1, 'syntax_highlighting', 'true'),
(7, 1, 'comment_shortcuts', 'false'),
(8, 1, 'admin_color', 'modern'),
(9, 1, 'use_ssl', '0'),
(10, 1, 'show_admin_bar_front', 'true'),
(11, 1, 'locale', ''),
(12, 1, 'wp_capabilities', 'a:1:{s:13:\"administrator\";b:1;}'),
(13, 1, 'wp_user_level', '10'),
(14, 1, 'dismissed_wp_pointers', 'theme_editor_notice'),
(15, 1, 'show_welcome_panel', '0'),
(17, 1, 'session_tokens', 'a:2:{s:64:\"bf5d9f1f0151d177efb3ae38a4182bca7dec06cfd32d52f5e067f7deac173d5d\";a:4:{s:10:\"expiration\";i:1785912574;s:2:\"ip\";s:37:\"2409:4091:33:8a11:3dc0:bf0b:591e:c520\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36\";s:5:\"login\";i:1785739774;}s:64:\"1527e168cb02980f8972ba67955fab723120d2e365357164d9d665295e9f488f\";a:4:{s:10:\"expiration\";i:1785937410;s:2:\"ip\";s:14:\"45.250.244.126\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36\";s:5:\"login\";i:1785764610;}}'),
(18, 1, 'wp_dashboard_quick_press_last_post_id', '85'),
(19, 1, 'community-events-location', 'a:1:{s:2:\"ip\";s:12:\"45.250.244.0\";}'),
(20, 1, 'wp_persisted_preferences', 'a:4:{s:4:\"core\";a:1:{s:26:\"isComplementaryAreaVisible\";b:1;}s:14:\"core/edit-post\";a:2:{s:12:\"welcomeGuide\";b:0;s:19:\"metaBoxesMainIsOpen\";b:1;}s:9:\"_modified\";s:24:\"2026-08-03T08:53:55.745Z\";s:17:\"core/edit-widgets\";a:2:{s:26:\"isComplementaryAreaVisible\";b:1;s:12:\"welcomeGuide\";b:0;}}'),
(21, 1, 'wp_user-settings', 'libraryContent=browse'),
(22, 1, 'wp_user-settings-time', '1784708787'),
(23, 1, 'meta-box-order_page', 'a:3:{s:6:\"normal\";s:41:\"imove360_56b452af59e3ca4ef10fbc547e9d3b25\";s:8:\"advanced\";s:0:\"\";s:4:\"side\";s:20:\"litespeed_meta_boxes\";}'),
(24, 1, 'meta-box-order_imove_testimonial', 'a:3:{s:6:\"normal\";s:0:\"\";s:8:\"advanced\";s:26:\"imove360_imove_testimonial\";s:4:\"side\";s:20:\"litespeed_meta_boxes\";}');

-- --------------------------------------------------------

--
-- Table structure for table `wp_users`
--

CREATE TABLE `wp_users` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_users`
--

INSERT INTO `wp_users` (`ID`, `user_login`, `user_pass`, `user_nicename`, `user_email`, `user_url`, `user_registered`, `user_activation_key`, `user_status`, `display_name`) VALUES
(1, 'tirthabig0@gmail.com', '$wp$2y$10$Gq84CmoDFob4yJQ77fv31.xvdjFCG1IPTKBjlMJYEMV337tkC7VCG', 'tirthabig0gmail-com', 'tirthabig0@gmail.com', 'http://imove360.triviio.com', '2026-07-21 07:24:37', '', 0, 'tirthabig0@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `wp_actionscheduler_actions`
--
ALTER TABLE `wp_actionscheduler_actions`
  ADD PRIMARY KEY (`action_id`),
  ADD KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  ADD KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  ADD KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  ADD KEY `args` (`args`),
  ADD KEY `group_id` (`group_id`),
  ADD KEY `last_attempt_gmt` (`last_attempt_gmt`),
  ADD KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  ADD KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  ADD KEY `status_claim_id` (`status`,`claim_id`);

--
-- Indexes for table `wp_actionscheduler_claims`
--
ALTER TABLE `wp_actionscheduler_claims`
  ADD PRIMARY KEY (`claim_id`),
  ADD KEY `date_created_gmt` (`date_created_gmt`);

--
-- Indexes for table `wp_actionscheduler_groups`
--
ALTER TABLE `wp_actionscheduler_groups`
  ADD PRIMARY KEY (`group_id`),
  ADD KEY `slug` (`slug`(191));

--
-- Indexes for table `wp_actionscheduler_logs`
--
ALTER TABLE `wp_actionscheduler_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `action_id` (`action_id`),
  ADD KEY `log_date_gmt` (`log_date_gmt`);

--
-- Indexes for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `comment_id` (`comment_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_comments`
--
ALTER TABLE `wp_comments`
  ADD PRIMARY KEY (`comment_ID`),
  ADD KEY `comment_post_ID` (`comment_post_ID`),
  ADD KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  ADD KEY `comment_date_gmt` (`comment_date_gmt`),
  ADD KEY `comment_parent` (`comment_parent`),
  ADD KEY `comment_author_email` (`comment_author_email`(10));

--
-- Indexes for table `wp_hostinger_reach_carts`
--
ALTER TABLE `wp_hostinger_reach_carts`
  ADD PRIMARY KEY (`hash`),
  ADD UNIQUE KEY `hash` (`hash`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `wp_hostinger_reach_contact_lists`
--
ALTER TABLE `wp_hostinger_reach_contact_lists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `wp_hostinger_reach_forms`
--
ALTER TABLE `wp_hostinger_reach_forms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `form_id` (`form_id`),
  ADD KEY `contact_list_id` (`contact_list_id`);

--
-- Indexes for table `wp_links`
--
ALTER TABLE `wp_links`
  ADD PRIMARY KEY (`link_id`),
  ADD KEY `link_visible` (`link_visible`);

--
-- Indexes for table `wp_litespeed_url`
--
ALTER TABLE `wp_litespeed_url`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `url` (`url`(191)),
  ADD KEY `cache_tags` (`cache_tags`(191));

--
-- Indexes for table `wp_litespeed_url_file`
--
ALTER TABLE `wp_litespeed_url_file`
  ADD PRIMARY KEY (`id`),
  ADD KEY `filename` (`filename`),
  ADD KEY `type` (`type`),
  ADD KEY `url_id_2` (`url_id`,`vary`,`type`),
  ADD KEY `filename_2` (`filename`,`expired`),
  ADD KEY `url_id` (`url_id`,`expired`);

--
-- Indexes for table `wp_options`
--
ALTER TABLE `wp_options`
  ADD PRIMARY KEY (`option_id`),
  ADD UNIQUE KEY `option_name` (`option_name`),
  ADD KEY `autoload` (`autoload`);

--
-- Indexes for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_posts`
--
ALTER TABLE `wp_posts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `post_name` (`post_name`(191)),
  ADD KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  ADD KEY `post_parent` (`post_parent`),
  ADD KEY `post_author` (`post_author`),
  ADD KEY `type_status_author` (`post_type`,`post_status`,`post_author`);

--
-- Indexes for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `term_id` (`term_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_terms`
--
ALTER TABLE `wp_terms`
  ADD PRIMARY KEY (`term_id`),
  ADD KEY `slug` (`slug`(191)),
  ADD KEY `name` (`name`(191));

--
-- Indexes for table `wp_term_relationships`
--
ALTER TABLE `wp_term_relationships`
  ADD PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  ADD KEY `term_taxonomy_id` (`term_taxonomy_id`);

--
-- Indexes for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  ADD PRIMARY KEY (`term_taxonomy_id`),
  ADD UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  ADD KEY `taxonomy` (`taxonomy`);

--
-- Indexes for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  ADD PRIMARY KEY (`umeta_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_users`
--
ALTER TABLE `wp_users`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `user_login_key` (`user_login`),
  ADD KEY `user_nicename` (`user_nicename`),
  ADD KEY `user_email` (`user_email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `wp_actionscheduler_actions`
--
ALTER TABLE `wp_actionscheduler_actions`
  MODIFY `action_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `wp_actionscheduler_claims`
--
ALTER TABLE `wp_actionscheduler_claims`
  MODIFY `claim_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `wp_actionscheduler_groups`
--
ALTER TABLE `wp_actionscheduler_groups`
  MODIFY `group_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wp_actionscheduler_logs`
--
ALTER TABLE `wp_actionscheduler_logs`
  MODIFY `log_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_comments`
--
ALTER TABLE `wp_comments`
  MODIFY `comment_ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wp_hostinger_reach_contact_lists`
--
ALTER TABLE `wp_hostinger_reach_contact_lists`
  MODIFY `id` mediumint(9) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_hostinger_reach_forms`
--
ALTER TABLE `wp_hostinger_reach_forms`
  MODIFY `id` mediumint(9) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_links`
--
ALTER TABLE `wp_links`
  MODIFY `link_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_litespeed_url`
--
ALTER TABLE `wp_litespeed_url`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_litespeed_url_file`
--
ALTER TABLE `wp_litespeed_url_file`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_options`
--
ALTER TABLE `wp_options`
  MODIFY `option_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1587;

--
-- AUTO_INCREMENT for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=300;

--
-- AUTO_INCREMENT for table `wp_posts`
--
ALTER TABLE `wp_posts`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_terms`
--
ALTER TABLE `wp_terms`
  MODIFY `term_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  MODIFY `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  MODIFY `umeta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `wp_users`
--
ALTER TABLE `wp_users`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
