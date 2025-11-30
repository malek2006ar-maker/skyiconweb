# دليل الرفع النهائي على Hostinger | Final Hostinger Deployment Guide

📅 **تاريخ التحديث:** 2025-11-26  
🌟 **الإصدار:** v2.1 - جاهز للرفع 100%

---

## 📋 المحتويات | Contents

1. [قبل البدء - Before Starting](#before-starting)
2. [الملفات المطلوبة للرفع - Required Files](#required-files)
3. [خطوات الرفع التفصيلية - Detailed Upload Steps](#detailed-steps)
4. [إعداد قاعدة البيانات - Database Setup](#database-setup)
5. [التحقق من النشر - Deployment Verification](#verification)
6. [حل المشاكل الشائعة - Troubleshooting](#troubleshooting)

---

## 🎯 قبل البدء | Before Starting {#before-starting}

### ✅ المتطلبات الأساسية | Prerequisites

1. **حساب Hostinger نشط** مع:
   - Web Hosting أو Cloud Hosting أو Premium Hosting
   - صلاحية الوصول إلى File Manager أو FTP
   - صلاحية إنشاء قواعد بيانات MySQL

2. **معلومات تسجيل الدخول:**
   - رابط لوحة تحكم Hostinger: `https://hpanel.hostinger.com`
   - اسم المستخدم وكلمة المرور

3. **اتصال إنترنت جيد:**
   - ننصح باستخدام اتصال مستقر لرفع الملفات

---

## 📦 الملفات المطلوبة للرفع | Required Files {#required-files}

### 🗂️ هيكل المشروع الكامل | Full Project Structure

```
📁 sky-icon-travel/
├── 📁 css/
│   ├── style.css (29 KB)
│   └── admin.css (14 KB)
├── 📁 js/
│   ├── translations.js (14 KB)
│   ├── main.js (29 KB)
│   ├── admin.js (58 KB)
│   ├── admin-articles.js (20 KB)
│   └── admin-announcements.js (22 KB)
├── 📄 index.html (23 KB) - الصفحة الرئيسية
├── 📄 admin.html (20 KB) - لوحة التحكم
└── 📁 docs/ (اختياري - ملفات التوثيق)
    ├── README.md
    ├── ADMIN_PANEL_GUIDE.md
    ├── DEPLOYMENT_CHECKLIST.md
    └── ... (باقي ملفات التوثيق)
```

### 📊 إحصائيات المشروع | Project Statistics

- **إجمالي الملفات:** 8 ملفات رئيسية
- **إجمالي الحجم:** ~200 KB فقط
- **أكواد مكتوبة:** ~5,000+ سطر
- **اللغات المدعومة:** 3 (عربي، إنجليزي، فرنسي)
- **الجداول:** 8 جداول (settings, sliders, services, packages, testimonials, gallery, articles, announcements)

---

## 🚀 خطوات الرفع التفصيلية | Detailed Upload Steps {#detailed-steps}

### 📍 المرحلة 1: تسجيل الدخول | Login Phase

1. **افتح متصفح الإنترنت**
2. **انتقل إلى:** `https://hpanel.hostinger.com`
3. **أدخل معلومات الدخول:**
   - Email/Username
   - Password
4. **اضغط "Sign In"**

---

### 📍 المرحلة 2: الوصول إلى File Manager | File Manager Access

#### الطريقة الأولى: File Manager (مُوصى بها)

1. **في لوحة hPanel الرئيسية:**
   - ابحث عن "File Manager" في قسم "Files"
   - أو اذهب إلى: `Websites` → اختر موقعك → `File Manager`

2. **انتقل إلى المجلد الرئيسي:**
   - انتقل إلى `/public_html`
   - هذا هو المجلد الذي سيحتوي على ملفات موقعك

3. **احذف الملفات الافتراضية (إن وُجدت):**
   - حدد جميع الملفات الموجودة في `public_html`
   - اضغط "Delete" لحذفها
   - ⚠️ **تحذير:** تأكد أنك في المجلد الصحيح!

#### الطريقة الثانية: FTP (للمتقدمين)

**معلومات الاتصال:**
```
Host: ftp.yourdomain.com (أو FTP Hostname من Hostinger)
Username: your_ftp_username
Password: your_ftp_password
Port: 21
```

**برامج FTP الموصى بها:**
- FileZilla (مجاني)
- WinSCP (Windows)
- Cyberduck (Mac)

---

### 📍 المرحلة 3: رفع الملفات | Upload Files

#### ✅ خطوات الرفع بالترتيب:

##### 1️⃣ رفع الصفحات الرئيسية

**في File Manager:**
1. **اضغط "Upload Files"** (أعلى يمين الصفحة)
2. **اختر الملفات التالية:**
   - `index.html`
   - `admin.html`
3. **انتظر حتى يكتمل الرفع**
4. **تحقق من الأيقونة الخضراء ✓**

##### 2️⃣ إنشاء مجلد CSS ورفع ملفاته

1. **اضغط "New Folder"** في `/public_html`
2. **اسم المجلد:** `css`
3. **اضغط "Create"**
4. **افتح المجلد `css`**
5. **اضغط "Upload Files"**
6. **اختر الملفات:**
   - `style.css`
   - `admin.css`
7. **انتظر الرفع الكامل**

##### 3️⃣ إنشاء مجلد JS ورفع ملفاته

1. **ارجع إلى `/public_html`**
2. **اضغط "New Folder"**
3. **اسم المجلد:** `js`
4. **اضغط "Create"**
5. **افتح المجلد `js`**
6. **اضغط "Upload Files"**
7. **اختر جميع ملفات JS:**
   - `translations.js`
   - `main.js`
   - `admin.js`
   - `admin-articles.js`
   - `admin-announcements.js`
8. **انتظر الرفع الكامل**

##### 4️⃣ (اختياري) رفع ملفات التوثيق

1. **ارجع إلى `/public_html`**
2. **أنشئ مجلد `docs`**
3. **ارفع جميع ملفات `.md`:**
   - `README.md`
   - `ADMIN_PANEL_GUIDE.md`
   - `DEPLOYMENT_CHECKLIST.md`
   - وجميع الملفات الأخرى

---

### 📍 المرحلة 4: إعداد قاعدة البيانات | Database Setup {#database-setup}

#### 🗄️ إنشاء قاعدة البيانات

1. **في hPanel الرئيسية:**
   - اذهب إلى: `Websites` → موقعك → `Database Manager`
   - أو ابحث عن "MySQL Databases"

2. **إنشاء قاعدة بيانات جديدة:**
   ```
   Database Name: skyicon_db (أو أي اسم تريده)
   Database User: skyicon_user
   Password: [أنشئ كلمة مرور قوية]
   ```

3. **احفظ معلومات الاتصال:**
   ```
   Database Host: localhost (أو عنوان الخادم من Hostinger)
   Database Name: skyicon_db
   Database Username: skyicon_user
   Database Password: [كلمة المرور التي أنشأتها]
   ```

#### 🛠️ إنشاء الجداول (Tables)

**افتح phpMyAdmin:**
1. في Database Manager، اضغط "Manage" بجانب قاعدة البيانات
2. اضغط "phpMyAdmin"
3. اختر قاعدة البيانات من القائمة اليسرى
4. اضغط "SQL" في القائمة العلوية

**نفذ السكريبتات التالية بالترتيب:**

##### 1. جدول الإعدادات العامة | Settings Table

```sql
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

-- إدراج البيانات الافتراضية
INSERT INTO `settings` VALUES (
  UUID(),
  'sky_icon_project',
  'settings',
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
  FALSE
);
```

##### 2. جدول السلايدر | Sliders Table

```sql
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
```

##### 3. جدول الخدمات | Services Table

```sql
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
```

##### 4. جدول الباقات | Packages Table

```sql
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
```

##### 5. جدول آراء العملاء | Testimonials Table

```sql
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
```

##### 6. جدول معرض الصور | Gallery Table

```sql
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
```

##### 7. جدول المقالات | Articles Table

```sql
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
```

##### 8. جدول الإعلانات | Announcements Table

```sql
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

### 📍 المرحلة 5: إعداد ملف الاتصال بقاعدة البيانات | Database Connection File

⚠️ **ملاحظة مهمة جداً:**

هذا المشروع هو **موقع ثابت (Static Website)** يستخدم **RESTful API** للاتصال بقاعدة البيانات.

**الخيارات المتاحة:**

#### الخيار 1: استخدام Hostinger API (إذا كان متاحاً)

تحقق من وثائق Hostinger إذا كانوا يوفرون RESTful API للوصول إلى قواعد البيانات.

#### الخيار 2: إنشاء PHP API بسيط (موصى به)

أنشئ ملف `api.php` في `/public_html`:

```php
<?php
header('Access-Control-Allow-Origin: *');
header('Content-Type: application/json');
header('Access-Control-Allow-Methods: GET, POST, PUT, PATCH, DELETE');
header('Access-Control-Allow-Headers: Content-Type');

// معلومات الاتصال بقاعدة البيانات
$host = 'localhost';
$dbname = 'skyicon_db';
$username = 'skyicon_user';
$password = 'YOUR_PASSWORD_HERE';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    $method = $_SERVER['REQUEST_METHOD'];
    $request = $_SERVER['REQUEST_URI'];
    
    // التعامل مع الطلبات هنا
    // يمكنك توسيع هذا الملف حسب الحاجة
    
} catch(PDOException $e) {
    http_response_code(500);
    echo json_encode(['error' => 'Database connection failed']);
}
?>
```

#### الخيار 3: استخدام خدمة API خارجية

يمكنك استخدام خدمات مثل:
- **Supabase** (مجاني)
- **Firebase** (مجاني مع قيود)
- **MongoDB Atlas** (مجاني مع قيود)

**ستحتاج إلى:**
1. تعديل ملفات JS لتوجيه الطلبات إلى API الخارجي
2. تحديث endpoints في:
   - `js/main.js`
   - `js/admin.js`
   - `js/admin-articles.js`
   - `js/admin-announcements.js`

---

## ✅ التحقق من النشر | Deployment Verification {#verification}

### 🔍 اختبار الموقع الرئيسي

1. **افتح متصفح جديد**
2. **اذهب إلى:** `https://yourdomain.com` (استبدل بنطاقك)
3. **تحقق من:**
   - ✓ ظهور الصفحة الرئيسية بشكل صحيح
   - ✓ عمل تبديل اللغات (عربي/إنجليزي/فرنسي)
   - ✓ ظهور القوائم والأزرار
   - ✓ عمل الروابط
   - ✓ تحميل الصور والأيقونات

### 🔧 اختبار لوحة التحكم

1. **اذهب إلى:** `https://yourdomain.com/admin.html`
2. **تحقق من:**
   - ✓ ظهور لوحة التحكم
   - ✓ عمل القوائم الجانبية
   - ✓ إمكانية التنقل بين الأقسام

### 📊 اختبار قاعدة البيانات

1. **جرب إضافة محتوى جديد** من لوحة التحكم
2. **تحقق من ظهوره** في الموقع الرئيسي
3. **جرب التعديل والحذف**

---

## 🛠️ حل المشاكل الشائعة | Troubleshooting {#troubleshooting}

### ❌ المشكلة: الصفحة تظهر فارغة أو بيضاء

**الحلول:**
1. **افتح Console في المتصفح:**
   - اضغط `F12`
   - اذهب إلى تبويب "Console"
   - ابحث عن أخطاء JavaScript

2. **تحقق من مسارات الملفات:**
   - تأكد أن مجلدات `css` و `js` في نفس مستوى `index.html`

3. **تحقق من صلاحيات الملفات:**
   - الملفات: 644
   - المجلدات: 755

---

### ❌ المشكلة: CSS غير محمّل (الموقع بدون تنسيق)

**الحلول:**
1. **تحقق من وجود ملف `css/style.css`**
2. **تحقق من مسار الملف في `index.html`:**
   ```html
   <link rel="stylesheet" href="css/style.css">
   ```
3. **افتح الملف مباشرة في المتصفح:**
   `https://yourdomain.com/css/style.css`
   - إذا ظهر خطأ 404، الملف غير موجود

---

### ❌ المشكلة: JavaScript لا يعمل

**الحلول:**
1. **تحقق من ملفات JS:**
   - `js/translations.js`
   - `js/main.js`
   - إلخ...

2. **تحقق من Console للأخطاء**

3. **تأكد من ترتيب تحميل الملفات في HTML:**
   ```html
   <script src="js/translations.js"></script>
   <script src="js/main.js"></script>
   ```

---

### ❌ المشكلة: عدم الاتصال بقاعدة البيانات

**الحلول:**
1. **تحقق من معلومات الاتصال:**
   - Database Host
   - Database Name
   - Username
   - Password

2. **تأكد من وجود الجداول:**
   - افتح phpMyAdmin
   - تحقق من وجود 8 جداول

3. **تحقق من صلاحيات المستخدم:**
   - يجب أن يملك صلاحيات SELECT, INSERT, UPDATE, DELETE

---

### ❌ المشكلة: رفع الصور لا يعمل

**الحلول:**
1. **هذا المشروع يستخدم Base64** لتخزين الصور
2. **لا يوجد رفع ملفات فعلي** على السيرفر
3. **الصور تُحفظ في قاعدة البيانات** كـ Base64 string
4. **تحقق من:**
   - حجم الصورة (يُنصح بأقل من 500KB)
   - صيغة الصورة (JPG, PNG, WEBP)

---

### ❌ المشكلة: اللغات لا تتبدل

**الحلول:**
1. **تحقق من ملف `js/translations.js`**
2. **افتح Console وابحث عن أخطاء**
3. **تأكد من وجود أزرار اللغات في HTML:**
   ```html
   <button class="lang-btn" data-lang="ar">العربية</button>
   <button class="lang-btn" data-lang="en">English</button>
   <button class="lang-btn" data-lang="fr">Français</button>
   ```

---

## 📞 الدعم والمساعدة | Support

### 📚 ملفات مساعدة إضافية:

1. **`README.md`** - معلومات عامة عن المشروع
2. **`ADMIN_PANEL_GUIDE.md`** - دليل استخدام لوحة التحكم
3. **`DEPLOYMENT_CHECKLIST.md`** - قائمة تحقق النشر
4. **`HOSTINGER_DEPLOYMENT_GUIDE.md`** - دليل النشر على Hostinger
5. **`FIXES_AND_SOLUTIONS.md`** - حلول المشاكل

### 🔗 روابط مفيدة:

- **Hostinger Help Center:** https://support.hostinger.com
- **Hostinger Tutorials:** https://www.hostinger.com/tutorials/
- **File Manager Guide:** https://support.hostinger.com/en/articles/1583283-how-to-use-the-file-manager

---

## ✅ قائمة التحقق النهائية | Final Checklist

قبل إغلاق المتصفح، تأكد من:

- [ ] رفعت جميع ملفات HTML (index.html, admin.html)
- [ ] رفعت جميع ملفات CSS في مجلد `css/`
- [ ] رفعت جميع ملفات JS في مجلد `js/`
- [ ] أنشأت قاعدة البيانات
- [ ] نفذت جميع سكريبتات SQL للجداول الـ8
- [ ] أدرجت البيانات الافتراضية في جدول `settings`
- [ ] اختبرت الصفحة الرئيسية
- [ ] اختبرت لوحة التحكم
- [ ] جربت إضافة/تعديل/حذف محتوى
- [ ] اختبرت تبديل اللغات
- [ ] اختبرت الموقع على الهاتف المحمول

---

## 🎉 تهانينا! موقعك الآن على الإنترنت

موقع **سكاي آيكون للسفريات والسياحة والحج والعمرة** أصبح الآن:
- ✅ منشور على الإنترنت
- ✅ يعمل بثلاث لغات
- ✅ جاهز لإضافة المحتوى
- ✅ متجاوب مع جميع الأجهزة
- ✅ يحتوي على لوحة تحكم كاملة

---

**🌟 حظاً موفقاً في مشروعك! Good Luck!**

---

📅 **آخر تحديث:** 2025-11-26  
📝 **الإصدار:** v2.1 Final
