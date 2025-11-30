# 🔧 دليل تحديث استدعاءات API في JavaScript

**Sky Icon Travel Website**  
📅 **التاريخ:** 2025-11-26

---

## 📋 الملفات التي تحتاج تحديث

1. ✅ `js/main.js` - تم التحديث جزئياً
2. ❌ `js/admin.js` - يحتاج تحديث
3. ❌ `js/admin-articles.js` - يحتاج تحديث
4. ❌ `js/admin-announcements.js` - يحتاج تحديث

---

## 🔄 التغييرات المطلوبة

### القاعدة الأساسية:

**قبل:**
```javascript
fetch('tables/settings')
fetch(`tables/settings/${id}`)
```

**بعد:**
```javascript
fetch(getAPIUrl('settings'))
fetch(getAPIUrl('settings', id))
```

---

## 📝 التحديثات في كل ملف

### 1. js/main.js ✅ (مكتمل جزئياً)

**تم تحديث:**
- ✅ `loadDataInBackground()` - جميع استدعاءات fetch

**ما زال يحتاج فحص:**
- جميع استدعاءات API الأخرى في الملف

---

### 2. js/admin.js ❌ (يحتاج تحديث كامل)

**الدوال التي تحتاج تحديث:**

#### loadSettings()
```javascript
// قبل
const response = await fetch('tables/settings?limit=1');

// بعد
const response = await fetch(getAPIUrl('settings') + '?limit=1');
```

#### updateSettings()
```javascript
// قبل
const response = await fetch(`tables/settings/${id}`, {

// بعد
const response = await fetch(getAPIUrl('settings', id), {
```

#### loadSliders()
```javascript
// قبل
const response = await fetch('tables/sliders');

// بعد
const response = await fetch(getAPIUrl('sliders'));
```

#### saveSlider()
```javascript
// قبل - لإنشاء جديد
const response = await fetch('tables/sliders', {

// بعد
const response = await fetch(getAPIUrl('sliders'), {

// قبل - للتحديث
const response = await fetch(`tables/sliders/${id}`, {

// بعد
const response = await fetch(getAPIUrl('sliders', id), {
```

#### deleteSlider()
```javascript
// قبل
const response = await fetch(`tables/sliders/${id}`, {

// بعد
const response = await fetch(getAPIUrl('sliders', id), {
```

**وهكذا لجميع الجداول:**
- services
- packages
- testimonials
- gallery

---

### 3. js/admin-articles.js ❌ (يحتاج تحديث)

#### loadArticles()
```javascript
// قبل
const response = await fetch('tables/articles');

// بعد
const response = await fetch(getAPIUrl('articles'));
```

#### saveArticle()
```javascript
// قبل - إنشاء
const response = await fetch('tables/articles', {

// بعد
const response = await fetch(getAPIUrl('articles'), {

// قبل - تحديث
const response = await fetch(`tables/articles/${id}`, {

// بعد
const response = await fetch(getAPIUrl('articles', id), {
```

#### deleteArticle()
```javascript
// قبل
await fetch(`tables/articles/${id}`, {

// بعد
await fetch(getAPIUrl('articles', id), {
```

---

### 4. js/admin-announcements.js ❌ (يحتاج تحديث)

#### loadAnnouncements()
```javascript
// قبل
const response = await fetch('tables/announcements');

// بعد
const response = await fetch(getAPIUrl('announcements'));
```

#### saveAnnouncement()
```javascript
// قبل - إنشاء
const response = await fetch('tables/announcements', {

// بعد
const response = await fetch(getAPIUrl('announcements'), {

// قبل - تحديث
const response = await fetch(`tables/announcements/${id}`, {

// بعد
const response = await fetch(getAPIUrl('announcements', id), {
```

#### deleteAnnouncement()
```javascript
// قبل
await fetch(`tables/announcements/${id}`, {

// بعد
await fetch(getAPIUrl('announcements', id), {
```

---

## 🔍 كيفية البحث والاستبدال

### في كل ملف JavaScript:

1. **افتح الملف**
2. **ابحث عن:** `fetch('tables/`
3. **استبدل بـ:** `fetch(getAPIUrl('`
4. **ابحث عن:** `fetch(\`tables/${`
5. **استبدل بـ:** `fetch(getAPIUrl(`
6. **أصلح الأقواس**

---

## ✅ التحقق من النجاح

بعد التحديث، يجب أن تكون جميع الاستدعاءات بهذا الشكل:

```javascript
// ✅ صحيح
fetch(getAPIUrl('settings'))
fetch(getAPIUrl('settings', id))
fetch(getAPIUrl('sliders') + '?sort=order')

// ❌ خطأ
fetch('tables/settings')
fetch(`tables/settings/${id}`)
```

---

## 🧪 الاختبار

بعد التحديثات:

1. **افتح الموقع:** `https://skyicon.matrxe.com/skyicon/`
2. **افتح Console (F12)**
3. **ابحث عن أخطاء**
4. **تحقق من:**
   - تحميل البيانات في الصفحة الرئيسية
   - عمل لوحة التحكم
   - إضافة/تعديل/حذف محتوى

---

## 📦 ملف config.js المرجعي

تأكد من تضمين `js/config.js` قبل جميع ملفات JS الأخرى:

```html
<script src="js/config.js"></script>
<script src="js/main.js"></script>
<script src="js/admin.js"></script>
<!-- ... إلخ -->
```

---

## 🎯 ملخص التغييرات

| الملف | الحالة | عدد التغييرات المطلوبة |
|-------|--------|------------------------|
| `js/config.js` | ✅ جديد | - |
| `js/main.js` | ⚠️ جزئي | ~3-5 |
| `js/admin.js` | ❌ يحتاج | ~30-40 |
| `js/admin-articles.js` | ❌ يحتاج | ~10-15 |
| `js/admin-announcements.js` | ❌ يحتاج | ~10-15 |

---

## 💡 نصائح

1. **استخدم محرر نصوص متقدم** مثل VS Code
2. **استخدم Find & Replace** للتغييرات المتكررة
3. **اختبر بعد كل تغيير**
4. **احتفظ بنسخة احتياطية** قبل التعديل

---

**✅ حظاً موفقاً!**

📅 **التاريخ:** 2025-11-26  
📝 **الإصدار:** v2.1 + API
