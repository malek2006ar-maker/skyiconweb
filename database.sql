-- ========================================
-- Sky Icon Travel Website - Database SQL
-- قاعدة بيانات موقع سكاي آيكون للسفريات
-- ========================================
-- التاريخ: 2025-11-26
-- الإصدار: v2.1 Final
-- الدومين: skyicon.matrxe.com
-- ========================================

-- تعيين الترميز
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- ========================================
-- جدول 1: الإعدادات العامة | Settings
-- ========================================

CREATE TABLE IF NOT EXISTS `settings` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'settings',
  `site_name_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `site_name_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `site_name_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `logo_url` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `phone` VARCHAR(50),
  `email` VARCHAR(100),
  `whatsapp` VARCHAR(50),
  `address_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `address_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `address_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `facebook` VARCHAR(255),
  `twitter` VARCHAR(255),
  `instagram` VARCHAR(255),
  `youtube` VARCHAR(255),
  `linkedin` VARCHAR(255),
  `tiktok` VARCHAR(255),
  `snapchat` VARCHAR(255),
  `telegram` VARCHAR(255),
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- إدراج البيانات الافتراضية
INSERT INTO `settings` (`id`, `gs_project_id`, `gs_table_name`, `site_name_ar`, `site_name_en`, `site_name_fr`, `logo_url`, `phone`, `email`, `whatsapp`, `address_ar`, `address_en`, `address_fr`, `facebook`, `twitter`, `instagram`, `youtube`, `linkedin`, `tiktok`, `snapchat`, `telegram`, `created_at`, `updated_at`, `deleted`) VALUES
(UUID(), 'sky_icon_project', 'settings', 
'سكاي آيكون للسفريات والسياحة والحج والعمرة', 
'Sky Icon Travel, Tourism, Hajj & Umrah', 
'Sky Icon Voyages, Tourisme, Hajj & Omra', 
'', 
'+966501234567', 
'info@skyicon.com', 
'+966501234567', 
'الرياض، المملكة العربية السعودية', 
'Riyadh, Saudi Arabia', 
'Riyad, Arabie Saoudite', 
'https://facebook.com/skyicon', 
'https://twitter.com/skyicon', 
'https://instagram.com/skyicon', 
'https://youtube.com/skyicon', 
'https://linkedin.com/company/skyicon', 
'https://tiktok.com/@skyicon', 
'https://snapchat.com/add/skyicon', 
'https://t.me/skyicon', 
UNIX_TIMESTAMP() * 1000, 
UNIX_TIMESTAMP() * 1000, 
FALSE);

-- ========================================
-- جدول 2: السلايدر | Sliders
-- ========================================

CREATE TABLE IF NOT EXISTS `sliders` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'sliders',
  `image` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subtitle_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subtitle_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subtitle_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button_ar` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button_en` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button_fr` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `link` VARCHAR(255),
  `order` INT DEFAULT 0,
  `active` BOOLEAN DEFAULT TRUE,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE,
  INDEX idx_order (`order`),
  INDEX idx_active (`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- جدول 3: الخدمات | Services
-- ========================================

CREATE TABLE IF NOT EXISTS `services` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'services',
  `icon` VARCHAR(100),
  `title_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `order` INT DEFAULT 0,
  `active` BOOLEAN DEFAULT TRUE,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE,
  INDEX idx_order (`order`),
  INDEX idx_active (`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- جدول 4: الباقات | Packages
-- ========================================

CREATE TABLE IF NOT EXISTS `packages` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'packages',
  `title_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` DECIMAL(10,2),
  `currency` VARCHAR(10) DEFAULT 'SAR',
  `duration` VARCHAR(50),
  `image` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `features` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category` VARCHAR(50),
  `active` BOOLEAN DEFAULT TRUE,
  `featured` BOOLEAN DEFAULT FALSE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE,
  INDEX idx_category (`category`),
  INDEX idx_active (`active`),
  INDEX idx_featured (`featured`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- جدول 5: آراء العملاء | Testimonials
-- ========================================

CREATE TABLE IF NOT EXISTS `testimonials` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'testimonials',
  `name` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `comment_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `comment_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `comment_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `rating` INT DEFAULT 5,
  `image` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `location` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `active` BOOLEAN DEFAULT TRUE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE,
  INDEX idx_rating (`rating`),
  INDEX idx_active (`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- جدول 6: معرض الصور | Gallery
-- ========================================

CREATE TABLE IF NOT EXISTS `gallery` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'gallery',
  `title_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `image` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category` VARCHAR(50),
  `active` BOOLEAN DEFAULT TRUE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE,
  INDEX idx_category (`category`),
  INDEX idx_active (`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- جدول 7: المقالات | Articles
-- ========================================

CREATE TABLE IF NOT EXISTS `articles` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'articles',
  `title_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `summary_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `summary_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `summary_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content_ar` LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content_en` LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content_fr` LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `image` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `author_ar` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `author_en` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `author_fr` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category_ar` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category_en` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category_fr` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `publish_date` BIGINT,
  `slug` VARCHAR(255),
  `active` BOOLEAN DEFAULT TRUE,
  `featured` BOOLEAN DEFAULT FALSE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE,
  INDEX idx_slug (`slug`),
  INDEX idx_active (`active`),
  INDEX idx_featured (`featured`),
  INDEX idx_publish_date (`publish_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- جدول 8: الإعلانات | Announcements
-- ========================================

CREATE TABLE IF NOT EXISTS `announcements` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'announcements',
  `title_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content_ar` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content_en` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content_fr` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `media_type` VARCHAR(20) DEFAULT 'text',
  `media_url` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `video_thumbnail` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `type` VARCHAR(50) DEFAULT 'announcement',
  `link_url` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `link_text_ar` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `link_text_en` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `link_text_fr` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `start_date` BIGINT,
  `end_date` BIGINT,
  `priority` INT DEFAULT 5,
  `order` INT DEFAULT 0,
  `active` BOOLEAN DEFAULT TRUE,
  `featured` BOOLEAN DEFAULT FALSE,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE,
  INDEX idx_type (`type`),
  INDEX idx_active (`active`),
  INDEX idx_featured (`featured`),
  INDEX idx_priority (`priority`),
  INDEX idx_dates (`start_date`, `end_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ========================================
-- انتهى بنجاح!
-- تم إنشاء 8 جداول
-- Database created successfully!
-- ========================================
