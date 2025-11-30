# 🚀 دليل التثبيت المحدث | Updated Installation Guide

**موقع سكاي آيكون للسفريات والسياحة**  
**Sky Icon Travel Website - v2.1 Final**

📅 **تاريخ:** 2025-11-26  
🌐 **الدومين:** skyicon.matrxe.com  
📁 **المجلد:** public_html/skyicon

---

## 📋 المحتويات

1. [المعلومات الأساسية](#basic-info)
2. [الملفات الجديدة](#new-files)
3. [خطوات التثبيت](#installation)
4. [إعداد قاعدة البيانات](#database)
5. [تكوين API](#api-config)
6. [الحماية والأمان](#security)
7. [الاختبار](#testing)

---

## 🎯 المعلومات الأساسية {#basic-info}

### التعديلات الرئيسية:

✅ **1. نظام API PHP كامل**
- ملف `api/index.php` - نقطة الوصول الرئيسية
- ملف `api/config.php` - إعدادات قاعدة البيانات
- ملف `api/.htaccess` - إعادة توجيه الروابط

✅ **2. نظام الحماية**
- ملف `auth.php` - نظام المصادقة
- ملف `login.php` - صفحة تسجيل الدخول
- ملف `logout.php` - تسجيل الخروج
- ملف `admin.php` - لوحة التحكم المحمية

✅ **3. إعدادات API في JavaScript**
- ملف `js/config.js` - إعدادات API والمسارات

✅ **4. تحديث المسارات**
- جميع استدعاءات API تستخدم `/skyicon/api/`
- تحديث الروابط للمجلد skyicon

---

## 📦 الملفات الجديدة {#new-files}

### ملفات PHP (5 ملفات جديدة):

```
/skyicon/
├── api/
│   ├── index.php          ← API الرئيسي
│   ├── config.php         ← إعدادات قاعدة البيانات
│   └── .htaccess          ← إعادة التوجيه
├── auth.php               ← نظام المصادقة
├── login.php              ← صفحة تسجيل الدخول
├── logout.php             ← تسجيل الخروج
└── admin.php              ← لوحة التحكم المحمية
```

### ملفات JavaScript المحدثة:

```
/skyicon/js/
├── config.js              ← جديد: إعدادات API
├── main.js                ← محدث: استخدام API الجديد
├── admin.js               ← يحتاج تحديث
├── admin-articles.js      ← يحتاج تحديث
└── admin-announcements.js ← يحتاج تحديث
```

---

## 🔧 خطوات التثبيت {#installation}

### المرحلة 1: رفع الملفات

#### 1️⃣ رفع ملفات HTML:
```
/public_html/skyicon/
├── index.html
├── admin.html (احتفظ به للنسخ الاحتياطي)
└── admin_content.html
```

#### 2️⃣ رفع ملفات PHP:
```
/public_html/skyicon/
├── admin.php              ← لوحة التحكم الجديدة
├── login.php              ← صفحة تسجيل الدخول
├── logout.php             ← تسجيل الخروج
├── auth.php               ← نظام الحماية
└── api/
    ├── index.php
    ├── config.php
    └── .htaccess
```

#### 3️⃣ رفع مجلد CSS:
```
/public_html/skyicon/css/
├── style.css
└── admin.css
```

#### 4️⃣ رفع مجلد JS:
```
/public_html/skyicon/js/
├── config.js              ← جديد
├── translations.js
├── main.js                ← محدث
├── admin.js
├── admin-articles.js
└── admin-announcements.js
```

---

## 🗄️ إعداد قاعدة البيانات {#database}

### الخطوة 1: إنشاء قاعدة البيانات

**في Hostinger hPanel:**
1. اذهب إلى: `Database Manager`
2. اضغط `Create New Database`
3. املأ البيانات:
   ```
   Database Name: [your_username]_skyicon
   Database User: [your_username]_skyicon_user
   Password: [اختر كلمة مرور قوية]
   ```
4. احفظ المعلومات!

### الخطوة 2: تنفيذ سكريبتات SQL

**افتح phpMyAdmin:**
1. اذهب إلى Database Manager
2. اضغط `Manage` → `phpMyAdmin`
3. اختر قاعدة البيانات
4. اضغط `SQL`

**نفذ السكريبت التالي:**

```sql
-- جدول 1: الإعدادات العامة
CREATE TABLE `settings` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'settings',
  `site_name_ar` TEXT,
  `site_name_en` TEXT,
  `site_name_fr` TEXT,
  `logo_url` TEXT,
  `phone` VARCHAR(50),
  `email` VARCHAR(100),
  `whatsapp` VARCHAR(50),
  `address_ar` TEXT,
  `address_en` TEXT,
  `address_fr` TEXT,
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

-- بيانات افتراضية
INSERT INTO `settings` VALUES (
  UUID(),
  'sky_icon_project',
  'settings',
  'سكاي آيكون للسفريات والسياحة والحج والعمرة',
  'Sky Icon Travel, Tourism, Hajj & Umrah',
  'Sky Icon Voyages, Tourisme, Hajj & Omra',
  '',
  '+967 775222520',
  'info@skyicon.com-skyicontravel.1@gmail.com',
  '+967 777180875',
  'صنعاء، الجمهورية اليمنية ',
  'Sanaa, Yemen',
  'Sanaa, Yemen Saoudit',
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
  FALSE
);

-- جدول 2: السلايدر
CREATE TABLE `sliders` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'sliders',
  `image` TEXT,
  `title_ar` TEXT,
  `title_en` TEXT,
  `title_fr` TEXT,
  `subtitle_ar` TEXT,
  `subtitle_en` TEXT,
  `subtitle_fr` TEXT,
  `button_ar` VARCHAR(100),
  `button_en` VARCHAR(100),
  `button_fr` VARCHAR(100),
  `link` VARCHAR(255),
  `order` INT DEFAULT 0,
  `active` BOOLEAN DEFAULT TRUE,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- جدول 3: الخدمات
CREATE TABLE `services` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'services',
  `icon` VARCHAR(100),
  `title_ar` TEXT,
  `title_en` TEXT,
  `title_fr` TEXT,
  `description_ar` TEXT,
  `description_en` TEXT,
  `description_fr` TEXT,
  `order` INT DEFAULT 0,
  `active` BOOLEAN DEFAULT TRUE,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- جدول 4: الباقات
CREATE TABLE `packages` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'packages',
  `title_ar` TEXT,
  `title_en` TEXT,
  `title_fr` TEXT,
  `description_ar` TEXT,
  `description_en` TEXT,
  `description_fr` TEXT,
  `price` DECIMAL(10,2),
  `currency` VARCHAR(10) DEFAULT 'SAR',
  `duration` VARCHAR(50),
  `image` TEXT,
  `features` TEXT,
  `category` VARCHAR(50),
  `active` BOOLEAN DEFAULT TRUE,
  `featured` BOOLEAN DEFAULT FALSE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- جدول 5: آراء العملاء
CREATE TABLE `testimonials` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'testimonials',
  `name` VARCHAR(100),
  `comment_ar` TEXT,
  `comment_en` TEXT,
  `comment_fr` TEXT,
  `rating` INT DEFAULT 5,
  `image` TEXT,
  `location` VARCHAR(100),
  `active` BOOLEAN DEFAULT TRUE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- جدول 6: معرض الصور
CREATE TABLE `gallery` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'gallery',
  `title_ar` TEXT,
  `title_en` TEXT,
  `title_fr` TEXT,
  `image` TEXT,
  `category` VARCHAR(50),
  `active` BOOLEAN DEFAULT TRUE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- جدول 7: المقالات
CREATE TABLE `articles` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'articles',
  `title_ar` TEXT,
  `title_en` TEXT,
  `title_fr` TEXT,
  `summary_ar` TEXT,
  `summary_en` TEXT,
  `summary_fr` TEXT,
  `content_ar` LONGTEXT,
  `content_en` LONGTEXT,
  `content_fr` LONGTEXT,
  `image` TEXT,
  `author_ar` VARCHAR(100),
  `author_en` VARCHAR(100),
  `author_fr` VARCHAR(100),
  `category_ar` VARCHAR(100),
  `category_en` VARCHAR(100),
  `category_fr` VARCHAR(100),
  `publish_date` BIGINT,
  `slug` VARCHAR(255),
  `active` BOOLEAN DEFAULT TRUE,
  `featured` BOOLEAN DEFAULT FALSE,
  `order` INT DEFAULT 0,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- جدول 8: الإعلانات
CREATE TABLE `announcements` (
  `id` VARCHAR(36) PRIMARY KEY,
  `gs_project_id` VARCHAR(100),
  `gs_table_name` VARCHAR(50) DEFAULT 'announcements',
  `title_ar` TEXT,
  `title_en` TEXT,
  `title_fr` TEXT,
  `content_ar` TEXT,
  `content_en` TEXT,
  `content_fr` TEXT,
  `media_type` VARCHAR(20) DEFAULT 'text',
  `media_url` TEXT,
  `video_thumbnail` TEXT,
  `type` VARCHAR(50) DEFAULT 'announcement',
  `link_url` TEXT,
  `link_text_ar` VARCHAR(100),
  `link_text_en` VARCHAR(100),
  `link_text_fr` VARCHAR(100),
  `start_date` BIGINT,
  `end_date` BIGINT,
  `priority` INT DEFAULT 5,
  `order` INT DEFAULT 0,
  `active` BOOLEAN DEFAULT TRUE,
  `featured` BOOLEAN DEFAULT FALSE,
  `created_at` BIGINT,
  `updated_at` BIGINT,
  `deleted` BOOLEAN DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

---

## ⚙️ تكوين API {#api-config}

### تحديث api/config.php:

**افتح:** `/public_html/skyicon/api/config.php`

**غيّر هذه القيم:**

```php
// إعدادات قاعدة البيانات
define('DB_HOST', 'localhost');
define('DB_NAME', '[your_database_name]');      // ← غيّرها
define('DB_USER', '[your_database_user]');      // ← غيّرها
define('DB_PASS', '[your_database_password]');  // ← غيّرها
define('DB_CHARSET', 'utf8mb4');

// إعدادات المشروع
define('PROJECT_ID', 'sky_icon_project');
define('SITE_URL', 'https://skyicon.matrxe.com');
define('BASE_PATH', '/skyicon');

// إعدادات الأمان
define('ADMIN_PASSWORD', 'skyicon123'); // ← يمكنك تغييرها
```

---

## 🔒 الحماية والأمان {#security}

### 1. تغيير كلمة مرور لوحة التحكم:

**افتح:** `/public_html/skyicon/auth.php`

**غيّر السطر:**
```php
define('ADMIN_PASSWORD', 'skyicon123');
```

**إلى:**
```php
define('ADMIN_PASSWORD', 'YOUR_SECURE_PASSWORD');
```

### 2. تفعيل HTTPS:

في `api/config.php` تأكد من:
```php
define('SITE_URL', 'https://skyicon.matrxe.com');
```

### 3. حماية ملفات API:

تأكد من وجود `/public_html/skyicon/api/.htaccess`

---

## ✅ الاختبار {#testing}

### 1. اختبار الصفحة الرئيسية:

```
افتح: https://skyicon.matrxe.com/skyicon/index.html

تحقق من:
✓ الصفحة تظهر بشكل صحيح
✓ السلايدر يعمل
✓ تبديل اللغات يعمل
✓ القوائم تعمل
```

### 2. اختبار API:

```
افتح: https://skyicon.matrxe.com/skyicon/api/tables/settings?limit=1

يجب أن ترى:
✓ بيانات JSON
✓ معلومات الإعدادات
```

### 3. اختبار لوحة التحكم:

```
1. افتح: https://skyicon.matrxe.com/skyicon/login.php
2. أدخل كلمة المرور: skyicon123
3. يجب أن تنتقل إلى: admin.php
4. اختبر إضافة/تعديل/حذف محتوى
```

---

## 🐛 حل المشاكل الشائعة

### المشكلة 1: خطأ 500 في API

**الحل:**
- تحقق من معلومات قاعدة البيانات في `api/config.php`
- تأكد من وجود قاعدة البيانات والجداول
- تحقق من صلاحيات المستخدم

### المشكلة 2: صفحة تسجيل الدخول لا تعمل

**الحل:**
- تأكد من رفع ملف `auth.php`
- تحقق من كلمة المرور في `auth.php`
- امسح cookies والـcache

### المشكلة 3: لا تظهر البيانات في الصفحة الرئيسية

**الحل:**
- افتح Console (F12)
- ابحث عن أخطاء JavaScript
- تحقق من مسارات API في `js/config.js`
- تأكد من وجود بيانات في قاعدة البيانات

---

## 📞 الدعم

**للمساعدة:**
- راجع: `README.md`
- راجع: `ADMIN_PANEL_GUIDE.md`
- Hostinger Support: https://support.hostinger.com

---

**✅ تم بحمد الله!**

📅 **التاريخ:** 2025-11-26  
📝 **الإصدار:** v2.1 Final + API
