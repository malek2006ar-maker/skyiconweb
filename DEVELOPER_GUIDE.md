# دليل المطورين - Sky Icon Travel Website
## Developer Guide

---

## 📂 هيكل المشروع التفصيلي / Detailed Project Structure

```
sky-icon-travel/
│
├── index.html                  # الصفحة الرئيسية - 21KB
│   ├── Hero Slider Section    # سلايدر رئيسي ديناميكي
│   ├── About Section          # قسم من نحن
│   ├── Services Section       # الخدمات (ديناميكي من API)
│   ├── Packages Section       # الباقات (ديناميكي مع تصفية)
│   ├── Statistics Section     # إحصائيات متحركة
│   ├── Gallery Section        # معرض الصور
│   ├── Testimonials Section   # آراء العملاء
│   ├── Contact Section        # نموذج الاتصال
│   └── Footer                 # التذييل
│
├── admin.html                  # لوحة التحكم - 13KB
│   ├── Dashboard              # لوحة الإحصائيات
│   ├── Settings Management    # إدارة الإعدادات العامة
│   ├── Sliders Management     # إدارة السلايدر
│   ├── Services Management    # إدارة الخدمات
│   ├── Packages Management    # إدارة الباقات
│   ├── Testimonials Mgmt      # إدارة آراء العملاء
│   └── Gallery Management     # إدارة معرض الصور
│
├── css/
│   ├── style.css              # تنسيقات الموقع الرئيسي - 23KB
│   │   ├── Global Styles
│   │   ├── Loading Screen
│   │   ├── Top Bar
│   │   ├── Navigation
│   │   ├── Hero Slider
│   │   ├── All Sections
│   │   ├── Footer
│   │   ├── Floating Elements
│   │   └── Responsive Design
│   │
│   └── admin.css              # تنسيقات لوحة التحكم - 12KB
│       ├── Sidebar
│       ├── Main Content
│       ├── Forms
│       ├── Data Table
│       ├── Modals
│       ├── Toast Notifications
│       └── Responsive Design
│
└── js/
    ├── main.js                # JavaScript الرئيسي - 20KB
    │   ├── Data Loading (API calls)
    │   ├── Dynamic Rendering
    │   ├── Language Switching
    │   ├── Slider Control
    │   ├── Filters
    │   ├── Animations
    │   └── Event Handlers
    │
    ├── translations.js        # ملف الترجمات - 12KB
    │   ├── Arabic (ar)
    │   ├── English (en)
    │   └── French (fr)
    │
    └── admin.js               # JavaScript لوحة التحكم - 48KB
        ├── CRUD Operations
        ├── Modal Management
        ├── Form Handling
        ├── Data Validation
        └── API Integration
```

---

## 🗃️ قاعدة البيانات / Database Schema

### جداول البيانات / Tables Overview

```javascript
// 1. settings - إعدادات الموقع العامة
{
  id: "main",                    // معرف ثابت
  site_name_ar: string,          // اسم الموقع بالعربية
  site_name_en: string,          // اسم الموقع بالإنجليزية
  site_name_fr: string,          // اسم الموقع بالفرنسية
  logo_url: string,              // رابط الشعار
  phone: string,                 // رقم الهاتف
  email: string,                 // البريد الإلكتروني
  whatsapp: string,              // رقم الواتساب
  address_ar: string,            // العنوان بالعربية
  address_en: string,            // العنوان بالإنجليزية
  address_fr: string,            // العنوان بالفرنسية
  facebook: string,              // رابط فيسبوك
  instagram: string,             // رابط إنستجرام
  twitter: string,               // رابط تويتر
  youtube: string                // رابط يوتيوب
}

// 2. sliders - السلايدر الرئيسي
{
  id: string (auto),             // معرف فريد
  title_ar: string,              // العنوان بالعربية
  title_en: string,              // العنوان بالإنجليزية
  title_fr: string,              // العنوان بالفرنسية
  subtitle_ar: string,           // العنوان الفرعي بالعربية
  subtitle_en: string,           // العنوان الفرعي بالإنجليزية
  subtitle_fr: string,           // العنوان الفرعي بالفرنسية
  image_url: string,             // رابط الصورة
  button_text_ar: string,        // نص الزر بالعربية
  button_text_en: string,        // نص الزر بالإنجليزية
  button_text_fr: string,        // نص الزر بالفرنسية
  button_link: string,           // رابط الزر
  order: number,                 // ترتيب العرض
  active: boolean,               // نشط/غير نشط
  created_at: timestamp,         // تاريخ الإنشاء (تلقائي)
  updated_at: timestamp          // تاريخ آخر تحديث (تلقائي)
}

// 3. services - الخدمات
{
  id: string (auto),
  title_ar: string,
  title_en: string,
  title_fr: string,
  description_ar: string,        // الوصف بالعربية
  description_en: string,        // الوصف بالإنجليزية
  description_fr: string,        // الوصف بالفرنسية
  icon: string,                  // Font Awesome class
  order: number,
  active: boolean,
  created_at: timestamp,
  updated_at: timestamp
}

// 4. packages - الباقات السياحية
{
  id: string (auto),
  title_ar: string,
  title_en: string,
  title_fr: string,
  description_ar: string,
  description_en: string,
  description_fr: string,
  price: number,                 // السعر
  currency: string,              // العملة (SAR, USD, EUR)
  duration: string,              // المدة
  image_url: string,
  features: array<string>,       // قائمة المميزات
  category: enum,                // hajj | umrah | tourism
  active: boolean,
  featured: boolean,             // مميز/عادي
  created_at: timestamp,
  updated_at: timestamp
}

// 5. testimonials - آراء العملاء
{
  id: string (auto),
  name: string,                  // اسم العميل
  comment_ar: string,            // التعليق بالعربية
  comment_en: string,            // التعليق بالإنجليزية
  comment_fr: string,            // التعليق بالفرنسية
  rating: number (1-5),          // التقييم
  image_url: string,             // صورة العميل
  location: string,              // الموقع
  active: boolean,
  created_at: timestamp,
  updated_at: timestamp
}

// 6. gallery - معرض الصور
{
  id: string (auto),
  title_ar: string,
  title_en: string,
  title_fr: string,
  image_url: string,
  category: enum,                // hajj | umrah | tourism
  active: boolean,
  created_at: timestamp,
  updated_at: timestamp
}
```

---

## 🔌 RESTful API Documentation

### Base URL
```
/tables/
```

### Authentication
⚠️ **No authentication required** (Add authentication before production!)

### Endpoints

#### 1. GET `/tables/{table_name}`
**Get all records from a table**

**Query Parameters:**
- `page` (optional): Page number (default: 1)
- `limit` (optional): Records per page (default: 100)
- `search` (optional): Search query
- `sort` (optional): Sort field (e.g., "order", "-created_at")

**Response:**
```json
{
  "data": [...],
  "total": 10,
  "page": 1,
  "limit": 100,
  "table": "services",
  "schema": {...}
}
```

**Example:**
```javascript
const response = await fetch('tables/services?sort=order&limit=10');
const data = await response.json();
```

---

#### 2. GET `/tables/{table_name}/{record_id}`
**Get a single record**

**Response:**
```json
{
  "id": "...",
  "title_ar": "...",
  ...
}
```

**Example:**
```javascript
const response = await fetch('tables/services/service1');
const service = await response.json();
```

---

#### 3. POST `/tables/{table_name}`
**Create a new record**

**Request Body:**
```json
{
  "title_ar": "...",
  "title_en": "...",
  "active": true,
  ...
}
```

**Response:** Created record with system fields

**Example:**
```javascript
const response = await fetch('tables/services', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    title_ar: 'خدمة جديدة',
    title_en: 'New Service',
    title_fr: 'Nouveau Service',
    description_ar: 'وصف الخدمة',
    description_en: 'Service description',
    description_fr: 'Description du service',
    icon: 'fa-star',
    order: 1,
    active: true
  })
});
const newService = await response.json();
```

---

#### 4. PUT `/tables/{table_name}/{record_id}`
**Full update (replaces all fields)**

**Request Body:** Complete record object

**Example:**
```javascript
const response = await fetch('tables/services/service1', {
  method: 'PUT',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    title_ar: 'خدمة محدثة',
    title_en: 'Updated Service',
    // ... all other fields
  })
});
```

---

#### 5. PATCH `/tables/{table_name}/{record_id}`
**Partial update (update specific fields only)**

**Request Body:** Only fields to update

**Example:**
```javascript
const response = await fetch('tables/services/service1', {
  method: 'PATCH',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    active: false  // Only update the active field
  })
});
```

---

#### 6. DELETE `/tables/{table_name}/{record_id}`
**Delete a record (soft delete)**

**Response:** 204 No Content

**Example:**
```javascript
await fetch('tables/services/service1', {
  method: 'DELETE'
});
```

---

## 🎨 CSS Architecture

### CSS Variables (في :root)
```css
:root {
  --primary-color: #1e3a8a;      /* الأزرق الداكن - Primary Blue */
  --secondary-color: #f59e0b;    /* البرتقالي - Orange */
  --accent-color: #10b981;       /* الأخضر - Green */
  --dark-color: #1f2937;         /* الرمادي الداكن - Dark Gray */
  --light-color: #f9fafb;        /* الرمادي الفاتح - Light Gray */
  --text-color: #374151;         /* لون النص - Text Color */
  --border-color: #e5e7eb;       /* لون الحدود - Border Color */
  --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
  --shadow-lg: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
  --transition: all 0.3s ease;
}
```

### تغيير الألوان / Change Colors
```css
/* مثال: تغيير اللون الأساسي إلى الأخضر */
:root {
  --primary-color: #059669;
  --secondary-color: #fbbf24;
}
```

### Breakpoints للتجاوب
```css
/* Mobile First Approach */
/* Mobile: 320px - 767px (default) */

/* Tablet */
@media (min-width: 768px) { }

/* Desktop */
@media (min-width: 1024px) { }

/* Large Desktop */
@media (min-width: 1280px) { }
```

---

## 🔧 JavaScript Architecture

### Main Functions Overview

#### في main.js:

```javascript
// Data Loading
async function loadSettings()          // تحميل الإعدادات
async function loadSliders()           // تحميل السلايدر
async function loadServices()          // تحميل الخدمات
async function loadPackages()          // تحميل الباقات
async function loadTestimonials()      // تحميل آراء العملاء
async function loadGallery()           // تحميل المعرض

// Rendering
function renderSlider()                // عرض السلايدر
function renderServices()              // عرض الخدمات
function renderPackages()              // عرض الباقات
function renderTestimonials()          // عرض آراء العملاء
function renderGallery()               // عرض المعرض

// Language Management
function switchLanguage(lang)          // تبديل اللغة
function updateTranslations()          // تحديث الترجمات

// Interactive Features
function initSlider()                  // تهيئة السلايدر
function initPackageFilters()          // تهيئة التصفية
function initStats()                   // تهيئة الإحصائيات
function initScrollToTop()             // زر الصعود للأعلى
function initContactForm()             // نموذج الاتصال
```

#### في admin.js:

```javascript
// CRUD Operations
async function loadAllData()           // تحميل جميع البيانات
async function updateSettings(id, data) // تحديث الإعدادات
async function createNewItem(type, data) // إنشاء عنصر جديد
async function deleteItem(table, id)   // حذف عنصر

// Modal Management
function openModal(type)               // فتح نافذة منبثقة
function closeModal()                  // إغلاق النافذة

// UI Functions
function showToast(message, type)      // إظهار إشعار
function navigateToSection(section)    // التنقل بين الأقسام
```

---

## 🌍 نظام الترجمة / Translation System

### إضافة لغة جديدة

1. في `js/translations.js`:
```javascript
const translations = {
  ar: { ... },
  en: { ... },
  fr: { ... },
  // إضافة لغة جديدة
  es: {  // Spanish
    'nav-home': 'Inicio',
    'nav-about': 'Sobre Nosotros',
    // ... إكمال جميع المفاتيح
  }
};
```

2. في `index.html`:
```html
<!-- إضافة زر اللغة -->
<button class="lang-btn" data-lang="es">Español</button>
```

3. تحديث `main.js`:
```javascript
function switchLanguage(lang) {
  // سيعمل تلقائياً مع اللغة الجديدة
}
```

---

## 🎯 إضافة ميزات جديدة / Adding New Features

### مثال: إضافة قسم "الشركاء"

#### 1. إنشاء جدول في قاعدة البيانات
```javascript
// استخدم TableSchemaUpdate
{
  name: "partners",
  fields: [
    { name: "id", type: "text" },
    { name: "name", type: "text" },
    { name: "logo_url", type: "text" },
    { name: "website", type: "text" },
    { name: "order", type: "number" },
    { name: "active", type: "bool" }
  ]
}
```

#### 2. إضافة قسم في HTML
```html
<section class="partners-section section-padding">
  <div class="container">
    <div class="section-header">
      <h2 class="section-title">شركاؤنا</h2>
    </div>
    <div id="partners-grid" class="partners-grid"></div>
  </div>
</section>
```

#### 3. إضافة التنسيقات في CSS
```css
.partners-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 30px;
}

.partner-item {
  background: white;
  padding: 20px;
  border-radius: 12px;
  box-shadow: var(--shadow);
}
```

#### 4. إضافة منطق JavaScript
```javascript
async function loadPartners() {
  const response = await fetch('tables/partners?sort=order');
  const data = await response.json();
  
  const container = document.getElementById('partners-grid');
  container.innerHTML = data.data.map(partner => `
    <div class="partner-item">
      <img src="${partner.logo_url}" alt="${partner.name}">
      <h4>${partner.name}</h4>
      <a href="${partner.website}" target="_blank">زيارة الموقع</a>
    </div>
  `).join('');
}
```

#### 5. إضافة في لوحة التحكم
```javascript
// في admin.html و admin.js
// إضافة قسم إدارة الشركاء مشابه للأقسام الأخرى
```

---

## 🐛 Debugging Tips

### 1. فحص Console
```javascript
// إضافة logs للتتبع
console.log('Loading data...');
console.log('Data:', data);
console.error('Error:', error);
```

### 2. فحص Network
- افتح Developer Tools (F12)
- تبويب Network
- راقب طلبات API

### 3. فحص البيانات
```javascript
// عرض جميع البيانات
fetch('tables/services')
  .then(r => r.json())
  .then(data => console.table(data.data));
```

---

## 📊 Performance Optimization

### 1. Lazy Loading للصور
```html
<img src="image.jpg" loading="lazy" alt="...">
```

### 2. Caching
```javascript
// حفظ البيانات محلياً
const cacheData = (key, data) => {
  localStorage.setItem(key, JSON.stringify(data));
};

const getCachedData = (key) => {
  const data = localStorage.getItem(key);
  return data ? JSON.parse(data) : null;
};
```

### 3. Debouncing للبحث
```javascript
function debounce(func, wait) {
  let timeout;
  return function executedFunction(...args) {
    clearTimeout(timeout);
    timeout = setTimeout(() => func(...args), wait);
  };
}

const searchInput = debounce((query) => {
  // البحث
}, 300);
```

---

## 🔒 Security Best Practices

### 1. Input Validation
```javascript
function validateEmail(email) {
  const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return re.test(email);
}

function sanitizeInput(input) {
  return input.replace(/[<>]/g, '');
}
```

### 2. XSS Prevention
```javascript
function escapeHtml(text) {
  const div = document.createElement('div');
  div.textContent = text;
  return div.innerHTML;
}
```

### 3. HTTPS Only
```javascript
// تحقق من HTTPS في الإنتاج
if (location.protocol !== 'https:' && location.hostname !== 'localhost') {
  location.replace(`https:${location.href.substring(location.protocol.length)}`);
}
```

---

## 📚 مكتبات خارجية مستخدمة / External Libraries

### 1. Font Awesome (6.4.0)
```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css">
```

### 2. AOS Animation (2.3.1)
```html
<link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
```

### 3. Google Fonts
```html
<link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@300;400;500;700;900&family=Playfair+Display:wght@400;700&family=Montserrat:wght@300;400;500;700&display=swap" rel="stylesheet">
```

---

## 🧪 Testing Guidelines

### Manual Testing Checklist
- [ ] جميع الصفحات تحمل بشكل صحيح
- [ ] تبديل اللغات يعمل
- [ ] جميع الروابط تعمل
- [ ] النماذج تُرسل بشكل صحيح
- [ ] التصفية تعمل
- [ ] لوحة التحكم تعمل بشكل كامل
- [ ] CRUD operations تعمل
- [ ] التجاوب على جميع الأجهزة

### Browser Testing
- [ ] Chrome
- [ ] Firefox
- [ ] Safari
- [ ] Edge
- [ ] Mobile browsers

---

## 📞 API Error Handling

```javascript
async function apiRequest(url, options = {}) {
  try {
    const response = await fetch(url, options);
    
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    
    return await response.json();
  } catch (error) {
    console.error('API Error:', error);
    showToast('حدث خطأ في الاتصال', 'error');
    return null;
  }
}

// Usage
const data = await apiRequest('tables/services');
if (data) {
  renderServices(data.data);
}
```

---

## 🎓 Learning Resources

### Recommended:
- **MDN Web Docs**: https://developer.mozilla.org
- **CSS Tricks**: https://css-tricks.com
- **JavaScript.info**: https://javascript.info
- **Web.dev**: https://web.dev

---

## 📝 Code Style Guide

### JavaScript
```javascript
// Use camelCase for variables and functions
const userName = 'John';
function getUserData() { }

// Use PascalCase for classes
class UserProfile { }

// Constants in UPPERCASE
const API_URL = 'https://api.example.com';

// Use async/await instead of .then()
async function loadData() {
  const data = await fetch(url);
  return data.json();
}
```

### CSS
```css
/* Use kebab-case for class names */
.service-card { }
.package-item { }

/* Group related properties */
.element {
  /* Positioning */
  position: relative;
  top: 0;
  
  /* Display & Box Model */
  display: flex;
  width: 100%;
  padding: 20px;
  
  /* Typography */
  font-size: 1rem;
  color: #333;
  
  /* Visual */
  background: white;
  border-radius: 8px;
  
  /* Misc */
  transition: all 0.3s ease;
}
```

---

## 🚀 Deployment Checklist

- [ ] تحديث جميع المعلومات الحقيقية
- [ ] استبدال الصور الافتراضية
- [ ] إضافة نظام الأمان
- [ ] تفعيل HTTPS
- [ ] إعداد Google Analytics
- [ ] تحسين SEO
- [ ] ضغط الملفات
- [ ] اختبار الأداء
- [ ] نسخ احتياطي للبيانات
- [ ] مراجعة نهائية

---

**Happy Coding! 💻✨**