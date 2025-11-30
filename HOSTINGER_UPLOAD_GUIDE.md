# 📤 دليل رفع الموقع على Hostinger
## Complete Hostinger Upload Guide

**آخر تحديث:** 2025-11-24  
**الإصدار:** 2.1.1

---

## 🎯 نظرة عامة

هذا الدليل يشرح كيفية رفع موقع سكاي آيكون على استضافة Hostinger خطوة بخطوة.

**المدة المتوقعة:** 15-20 دقيقة

---

## 📋 المتطلبات الأساسية

### ما تحتاجه:

1. ✅ **حساب Hostinger** نشط
2. ✅ **خطة استضافة** (Premium أو Business)
3. ✅ **بيانات الدخول** (اسم المستخدم وكلمة المرور)
4. ✅ **ملفات المشروع** (جميع ملفات الموقع)

### الملفات التي يجب رفعها:

```
📁 Sky Icon Travel Files
├── 📄 index.html               (الصفحة الرئيسية)
├── 📄 admin.html               (لوحة التحكم)
├── 📁 css/
│   ├── style.css
│   └── admin.css
├── 📁 js/
│   ├── main.js
│   ├── translations.js
│   ├── admin.js
│   ├── admin-articles.js
│   └── admin-announcements.js
└── 📁 docs/ (اختياري)
    ├── README.md
    ├── FIXES_AND_SOLUTIONS.md
    └── ...
```

---

## 🚀 خطوات الرفع

### الطريقة 1: عبر File Manager (الأسهل) ⭐

#### الخطوة 1: تسجيل الدخول لـ Hostinger

1. **اذهب إلى** https://www.hostinger.com
2. **انقر** "Login" في الأعلى
3. **أدخل** بريدك الإلكتروني وكلمة المرور
4. **انقر** "Log In"

#### الخطوة 2: الدخول لـ hPanel

1. **من الصفحة الرئيسية**، انقر "Go to hPanel"
2. **أو** اذهب مباشرة إلى https://hpanel.hostinger.com

#### الخطوة 3: اختيار الموقع

1. **إذا كان لديك أكثر من موقع:**
   - اختر الموقع المطلوب من القائمة
2. **إذا كان موقع واحد:**
   - ستذهب مباشرة للوحة التحكم

#### الخطوة 4: فتح File Manager

1. **في القائمة الجانبية**، اذهب لـ "Files"
2. **انقر** "File Manager"
3. **سيفتح** File Manager في تبويب جديد

```
hPanel
├── Dashboard
├── Websites
├── Files
│   └── File Manager  ← انقر هنا
├── Domains
└── Email
```

#### الخطوة 5: الذهاب لمجلد public_html

1. **في File Manager**، ستجد قائمة بالمجلدات
2. **ابحث عن** مجلد `public_html`
3. **انقر عليه مرتين** (Double Click) لفتحه

```
/ (Root)
├── .cache/
├── .cl.selector/
├── logs/
├── public_html/  ← افتح هذا المجلد
├── .htaccess
└── error_log
```

**⚠️ مهم جداً:**
- **public_html** هو مجلد الموقع الرئيسي
- كل ملف هنا سيكون متاحاً على https://yourdomain.com

#### الخطوة 6: حذف الملفات الافتراضية (اختياري)

إذا كان المجلد يحتوي على ملفات افتراضية من Hostinger:

1. **حدد** جميع الملفات (Ctrl+A أو Cmd+A)
2. **انقر** زر "Delete" أو أيقونة سلة المهملات
3. **أكّد** الحذف

**الملفات التي يمكن حذفها:**
- `index.html` (الصفحة الافتراضية)
- `default.html`
- `index.php`
- أي ملفات أخرى غير ضرورية

#### الخطوة 7: رفع ملفات المشروع

**الطريقة الأولى: رفع مباشر (ملف تلو الآخر)**

1. **انقر** زر "Upload" في الأعلى
2. **اختر** "Upload Files"
3. **اختر** الملفات من جهازك:
   - أولاً: `index.html`
   - ثانياً: `admin.html`
4. **انتظر** حتى يكتمل الرفع
5. **كرر** نفس العملية لبقية الملفات

**الطريقة الثانية: رفع مجلدات كاملة (أسرع) ⭐**

1. **ضغط الملفات** على جهازك:
   - حدد جميع ملفات المشروع
   - انقر بزر الماوس الأيمن
   - اختر "Compress" أو "Add to ZIP"
   - سمّها `skyicon.zip`

2. **رفع ملف ZIP:**
   - في File Manager، انقر "Upload"
   - اختر ملف `skyicon.zip`
   - انتظر حتى يكتمل الرفع

3. **استخراج الملفات:**
   - انقر بزر الماوس الأيمن على `skyicon.zip`
   - اختر "Extract"
   - اختر "public_html" كمجلد الاستخراج
   - انقر "Extract"
   - احذف `skyicon.zip` بعد الانتهاء

#### الخطوة 8: ترتيب المجلدات

بعد الرفع، يجب أن تكون البنية هكذا:

```
public_html/
├── index.html           ← الصفحة الرئيسية
├── admin.html           ← لوحة التحكم
├── css/
│   ├── style.css
│   └── admin.css
└── js/
    ├── main.js
    ├── translations.js
    ├── admin.js
    ├── admin-articles.js
    └── admin-announcements.js
```

**⚠️ تأكد من أن الملفات في المكان الصحيح!**

**إذا كانت الملفات في مجلد فرعي:**
```
public_html/
└── skyicon/  ← خطأ! انقل الملفات للأعلى
    ├── index.html
    └── ...
```

**لنقل الملفات:**
1. حدد جميع الملفات داخل المجلد الفرعي
2. انقر "Move"
3. اختر `public_html` كوجهة
4. احذف المجلد الفرعي الفارغ

#### الخطوة 9: ضبط الصلاحيات (Permissions)

**للملفات HTML, CSS, JS:**
- الصلاحيات: `644`
- كيفية التغيير:
  1. انقر بزر الماوس الأيمن على الملف
  2. اختر "Permissions" أو "Change Permissions"
  3. اضبط على `644`
  4. احفظ

**للمجلدات (css, js):**
- الصلاحيات: `755`

**الصلاحيات المثالية:**
```
public_html/           755
├── index.html         644
├── admin.html         644
├── css/               755
│   ├── style.css      644
│   └── admin.css      644
└── js/                755
    ├── main.js        644
    └── ...            644
```

#### الخطوة 10: اختبار الموقع

1. **افتح متصفح جديد**
2. **اذهب إلى** https://yourdomain.com
3. **يجب أن ترى** الصفحة الرئيسية لسكاي آيكون!

**للوحة التحكم:**
- https://yourdomain.com/admin.html

**إذا لم يعمل:**
- تحقق من مسار الملفات
- تحقق من الصلاحيات
- انتظر 5-10 دقائق (للتحديث)
- امسح الكاش في المتصفح (Ctrl+Shift+Del)

---

### الطريقة 2: عبر FTP (للمحترفين)

#### الأدوات المطلوبة:

- **FileZilla** (مجاني) - https://filezilla-project.org
- **WinSCP** (للويندوز) - https://winscp.net
- **Cyberduck** (للماك) - https://cyberduck.io

#### بيانات الاتصال:

**الحصول على بيانات FTP:**

1. **في hPanel**، اذهب لـ "Files" → "FTP Accounts"
2. **ستجد:**
   - Hostname: `ftp.yourdomain.com`
   - Username: `yourusername@yourdomain.com`
   - Password: (انقر "Show" لعرضها)
   - Port: `21`

#### خطوات الاتصال (FileZilla):

1. **افتح FileZilla**
2. **في الأعلى:**
   - Host: `ftp.yourdomain.com`
   - Username: `yourusername@yourdomain.com`
   - Password: `your_password`
   - Port: `21`
3. **انقر** "Quickconnect"

#### رفع الملفات:

1. **الجانب الأيسر:** ملفات جهازك
2. **الجانب الأيمن:** ملفات السيرفر
3. **في الجانب الأيمن:**، افتح مجلد `public_html`
4. **في الجانب الأيسر:**، اختر ملفات المشروع
5. **اسحب وأفلت** الملفات من اليسار لليمين
6. **انتظر** حتى يكتمل الرفع

**مزايا FTP:**
- ✅ أسرع لرفع عدد كبير من الملفات
- ✅ يمكن استئناف الرفع إذا انقطع الاتصال
- ✅ سهولة التعديل على الملفات

**عيوب FTP:**
- ❌ يحتاج برنامج إضافي
- ❌ أكثر تعقيداً للمبتدئين

---

## ⚙️ إعدادات إضافية (اختياري)

### 1. ربط النطاق (Domain)

**إذا كان لديك نطاق خاص:**

1. **في hPanel**، اذهب لـ "Domains"
2. **انقر** "Manage"
3. **أضف** النطاق الخاص بك
4. **اتبع** التعليمات لربط DNS

**إذا كنت تستخدم نطاق Hostinger مجاني:**
- سيكون مثل: `yoursite.hostingersite.com`
- يعمل فوراً بدون إعدادات

### 2. شهادة SSL (HTTPS)

**لتفعيل HTTPS:**

1. **في hPanel**، اذهب لـ "Security"
2. **انقر** "SSL"
3. **فعّل** "Auto SSL"
4. **انتظر** 5-15 دقيقة للتفعيل

**بعد التفعيل:**
- سيعمل الموقع على `https://yourdomain.com`
- سيكون آمناً ومحمياً

### 3. إعادة التوجيه للـ HTTPS

**لإجبار الموقع على استخدام HTTPS:**

1. **في public_html**، أنشئ ملف `.htaccess`
2. **أضف هذا الكود:**

```apache
# Force HTTPS
RewriteEngine On
RewriteCond %{HTTPS} off
RewriteRule ^(.*)$ https://%{HTTP_HOST}%{REQUEST_URI} [L,R=301]
```

3. **احفظ** الملف

**أو استخدم إعدادات Hostinger:**
1. **في hPanel**، اذهب لـ "Advanced" → "Force HTTPS"
2. **فعّله**

### 4. ملف .htaccess للأداء

**لتحسين سرعة الموقع:**

```apache
# Enable Gzip Compression
<IfModule mod_deflate.c>
AddOutputFilterByType DEFLATE text/html text/plain text/xml text/css text/javascript application/javascript application/json
</IfModule>

# Browser Caching
<IfModule mod_expires.c>
ExpiresActive On
ExpiresByType image/jpg "access plus 1 year"
ExpiresByType image/jpeg "access plus 1 year"
ExpiresByType image/gif "access plus 1 year"
ExpiresByType image/png "access plus 1 year"
ExpiresByType text/css "access plus 1 month"
ExpiresByType application/javascript "access plus 1 month"
</IfModule>

# Custom Error Pages
ErrorDocument 404 /404.html
ErrorDocument 500 /500.html
```

---

## 🔒 الأمان

### حماية لوحة التحكم

**لحماية admin.html:**

#### الطريقة 1: Password Protection (عبر hPanel)

1. **في hPanel**، اذهب لـ "Advanced" → "Directory Privacy"
2. **اختر** مجلد أو ملف
3. **انقر** "Set Password"
4. **أدخل:**
   - Username: admin
   - Password: كلمة مرور قوية
5. **احفظ**

#### الطريقة 2: إخفاء admin.html

**إعادة تسمية الملف:**
```
admin.html  →  my-secret-admin-panel-2025.html
```

**لن يتمكن أحد من الوصول إلا إذا عرف الاسم الجديد!**

#### الطريقة 3: IP Whitelisting

**السماح لـ IP معين فقط:**

في `.htaccess`:
```apache
<Files "admin.html">
    Order Deny,Allow
    Deny from all
    Allow from 123.456.789.0  # ضع IP الخاص بك هنا
</Files>
```

---

## 🐛 حل المشاكل الشائعة

### Problem 1: صفحة بيضاء فارغة

**الأسباب المحتملة:**
- ❌ الملفات في المجلد الخطأ
- ❌ اسم الملف غير صحيح
- ❌ صلاحيات خاطئة

**الحلول:**
1. تأكد من أن `index.html` في `public_html` مباشرة
2. تأكد من الأحرف الكبيرة/الصغيرة (case-sensitive)
3. اضبط الصلاحيات على `644`

### Problem 2: CSS/JS لا يعمل

**الأسباب المحتملة:**
- ❌ المسارات خاطئة
- ❌ المجلدات في المكان الخطأ
- ❌ الصلاحيات خاطئة

**الحلول:**
```
✓ تأكد من البنية:
  public_html/
  ├── index.html
  ├── css/style.css  ← المسار الصحيح
  └── js/main.js     ← المسار الصحيح

✗ ليس:
  public_html/skyicon/css/style.css  ← خطأ!
```

### Problem 3: "Index of /" يظهر

**السبب:**
- لا يوجد `index.html` في المجلد

**الحل:**
1. تأكد من وجود `index.html` في `public_html`
2. تأكد من كتابة الاسم بشكل صحيح (lowercase)

### Problem 4: الصور لا تظهر

**الأسباب:**
- ❌ روابط خارجية معطلة
- ❌ مسارات خاطئة

**الحلول:**
1. استخدم Base64 للصور المهمة
2. رفع الصور على نفس السيرفر
3. تحقق من الروابط

### Problem 5: البيانات لا تُحفظ

**السبب:**
- API endpoints لا تعمل على Hostinger مباشرة
- تحتاج backend

**الحل:**
- استخدم RESTful Table API المدمج
- أو استخدم Firebase/Supabase كـ backend

---

## 📊 ما بعد الرفع

### 1. اختبار شامل

**اختبر جميع الصفحات:**
```
✓ https://yourdomain.com
✓ https://yourdomain.com/admin.html
✓ جميع الروابط في القوائم
✓ النماذج والأزرار
✓ رفع الصور
✓ لوحة التحكم
```

### 2. اختبار الأجهزة

```
✓ Desktop (Chrome, Firefox, Safari)
✓ Tablet (iPad, Android)
✓ Mobile (iPhone, Android)
```

### 3. اختبار السرعة

**استخدم:**
- https://pagespeed.web.dev
- https://gtmetrix.com
- https://tools.pingdom.com

**الهدف:**
- ⚡ أقل من 3 ثوانٍ للتحميل
- 🎯 درجة أعلى من 90/100

### 4. SEO الأساسي

**تأكد من:**
- ✅ عنوان الصفحة مناسب (`<title>`)
- ✅ وصف الصفحة (`<meta name="description">`)
- ✅ الكلمات المفتاحية (`<meta name="keywords">`)
- ✅ عناوين صحيحة (`<h1>`, `<h2>`, إلخ)

---

## 📞 الدعم

**إذا واجهت مشاكل:**

1. **راجع هذا الدليل** أولاً
2. **تحقق من** `FIXES_AND_SOLUTIONS.md`
3. **اتصل بدعم Hostinger:**
   - Live Chat: متاح 24/7
   - Email: support@hostinger.com
   - Help Center: https://support.hostinger.com

---

## ✅ قائمة التحقق النهائية

قبل اعتبار الرفع مكتملاً:

**الملفات:**
- [ ] جميع الملفات في `public_html`
- [ ] البنية صحيحة (index.html, css/, js/)
- [ ] الصلاحيات صحيحة (644/755)

**الاختبار:**
- [ ] الصفحة الرئيسية تعمل
- [ ] لوحة التحكم تعمل
- [ ] جميع الروابط تعمل
- [ ] CSS/JS يُحمّل بشكل صحيح
- [ ] الصور تظهر
- [ ] يعمل على الموبايل

**الأمان:**
- [ ] SSL مفعّل (HTTPS)
- [ ] لوحة التحكم محمية
- [ ] كلمات مرور قوية

**الأداء:**
- [ ] سرعة التحميل جيدة
- [ ] Gzip مفعّل
- [ ] Browser caching مفعّل

✅ **مبروك! موقعك الآن online ويعمل!** 🎉

---

**Sky Icon Travel - Tourism, Hajj & Umrah**  
**سكاي آيكون للسفريات والسياحة والحج والعمرة**

**دليل الرفع:** v2.1.1  
**التاريخ:** 2025-11-24

---

© 2025 Sky Icon Travel. All rights reserved.
