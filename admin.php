<?php
/**
 * Sky Icon Travel - لوحة التحكم المحمية
 * Protected Admin Panel
 */

require_once 'auth.php';
requireAuth(); // حماية الصفحة
?>
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>لوحة التحكم - سكاي أيكون</title>
    
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@300;400;500;700;900&display=swap" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css">
    
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/admin.css">
</head>
<body>
    <!-- Sidebar -->
    <aside class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <img src="https://via.placeholder.com/200x80/1e3a8a/ffffff?text=Sky+Icon" alt="Logo" class="sidebar-logo" id="sidebar-logo">
            <button class="sidebar-toggle" id="sidebar-toggle">
                <i class="fas fa-times"></i>
            </button>
        </div>
        <nav class="sidebar-nav">
            <a href="#dashboard" class="nav-item active" data-section="dashboard">
                <i class="fas fa-tachometer-alt"></i>
                <span>لوحة التحكم</span>
            </a>
            <a href="#settings" class="nav-item" data-section="settings">
                <i class="fas fa-cog"></i>
                <span>الإعدادات العامة</span>
            </a>
            <a href="#sliders" class="nav-item" data-section="sliders">
                <i class="fas fa-images"></i>
                <span>إدارة السلايدر</span>
            </a>
            <a href="#services" class="nav-item" data-section="services">
                <i class="fas fa-concierge-bell"></i>
                <span>الخدمات</span>
            </a>
            <a href="#packages" class="nav-item" data-section="packages">
                <i class="fas fa-box"></i>
                <span>الباقات</span>
            </a>
            <a href="#testimonials" class="nav-item" data-section="testimonials">
                <i class="fas fa-comments"></i>
                <span>آراء العملاء</span>
            </a>
            <a href="#gallery" class="nav-item" data-section="gallery">
                <i class="fas fa-image"></i>
                <span>معرض الصور</span>
            </a>
            <a href="#articles" class="nav-item" data-section="articles">
                <i class="fas fa-newspaper"></i>
                <span>المقالات</span>
            </a>
            <a href="#announcements" class="nav-item" data-section="announcements">
                <i class="fas fa-bullhorn"></i>
                <span>الإعلانات والمنشورات</span>
            </a>
            <a href="logout.php" class="nav-item" style="margin-top: auto; border-top: 1px solid rgba(255,255,255,0.1); color: #ff6b6b;">
                <i class="fas fa-sign-out-alt"></i>
                <span>تسجيل الخروج</span>
            </a>
        </nav>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Header -->
        <header class="header">
            <button class="mobile-menu-btn" id="mobile-menu-btn">
                <i class="fas fa-bars"></i>
            </button>
            <h1 class="page-title" id="page-title">لوحة التحكم</h1>
            <div class="header-actions">
                <a href="index.html" target="_blank" class="btn btn-outline">
                    <i class="fas fa-external-link-alt"></i>
                    معاينة الموقع
                </a>
                <a href="logout.php" class="btn btn-danger">
                    <i class="fas fa-sign-out-alt"></i>
                    تسجيل الخروج
                </a>
            </div>
        </header>

        <!-- Dashboard Section -->
        <section id="dashboard-section" class="content-section active">
            <div class="section-header">
                <h2>مرحباً بك في لوحة التحكم</h2>
                <p>إحصائيات سريعة عن محتوى موقعك</p>
            </div>

            <div class="stat-cards">
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-concierge-bell"></i></div>
                    <div class="stat-details">
                        <h3 id="services-count">0</h3>
                        <p>الخدمات</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-box"></i></div>
                    <div class="stat-details">
                        <h3 id="packages-count">0</h3>
                        <p>الباقات</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-images"></i></div>
                    <div class="stat-details">
                        <h3 id="sliders-count">0</h3>
                        <p>السلايدر</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-comments"></i></div>
                    <div class="stat-details">
                        <h3 id="testimonials-count">0</h3>
                        <p>آراء العملاء</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-newspaper"></i></div>
                    <div class="stat-details">
                        <h3 id="articles-count">0</h3>
                        <p>المقالات</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon"><i class="fas fa-bullhorn"></i></div>
                    <div class="stat-details">
                        <h3 id="announcements-count">0</h3>
                        <p>الإعلانات</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Settings Section -->
        <section id="settings-section" class="content-section">
            <div class="section-header">
                <h2>الإعدادات العامة</h2>
                <p>إدارة معلومات الموقع الأساسية</p>
            </div>

            <form id="settings-form" class="content-form">
                <!-- Logo Upload -->
                <div class="form-section">
                    <h3>شعار الموقع</h3>
                    <div class="logo-upload">
                        <div class="logo-preview" id="logo-preview">
                            <i class="fas fa-image"></i>
                            <p>لا يوجد شعار</p>
                        </div>
                        <input type="file" id="logo-file-input" accept="image/*" style="display: none;">
                        <button type="button" class="btn btn-primary" onclick="document.getElementById('logo-file-input').click()">
                            <i class="fas fa-upload"></i>
                            رفع الشعار
                        </button>
                        <div class="upload-progress" id="logo-upload-progress" style="display: none;">
                            <div class="progress-bar"></div>
                        </div>
                    </div>
                </div>

                <!-- Site Names -->
                <div class="form-section">
                    <h3>اسم الموقع</h3>
                    <div class="form-tabs">
                        <button type="button" class="tab-btn active" data-tab="ar">العربية</button>
                        <button type="button" class="tab-btn" data-tab="en">English</button>
                        <button type="button" class="tab-btn" data-tab="fr">Français</button>
                    </div>
                    
                    <div class="tab-content active" data-tab-content="ar">
                        <div class="form-group">
                            <label>اسم الموقع بالعربية <span class="required">*</span></label>
                            <input type="text" name="site_name_ar" required>
                        </div>
                    </div>
                    
                    <div class="tab-content" data-tab-content="en">
                        <div class="form-group">
                            <label>Site Name in English</label>
                            <input type="text" name="site_name_en">
                        </div>
                    </div>
                    
                    <div class="tab-content" data-tab-content="fr">
                        <div class="form-group">
                            <label>Nom du site en Français</label>
                            <input type="text" name="site_name_fr">
                        </div>
                    </div>
                </div>

                <!-- Contact Info -->
                <div class="form-section">
                    <h3>معلومات التواصل</h3>
                    <div class="form-row">
                        <div class="form-group">
                            <label>رقم الهاتف <span class="required">*</span></label>
                            <input type="tel" name="phone" required>
                        </div>
                        <div class="form-group">
                            <label>البريد الإلكتروني <span class="required">*</span></label>
                            <input type="email" name="email" required>
                        </div>
                        <div class="form-group">
                            <label>واتساب <span class="required">*</span></label>
                            <input type="tel" name="whatsapp" required>
                        </div>
                    </div>
                </div>

                <!-- Address -->
                <div class="form-section">
                    <h3>العنوان</h3>
                    <div class="form-tabs">
                        <button type="button" class="tab-btn active" data-tab="ar">العربية</button>
                        <button type="button" class="tab-btn" data-tab="en">English</button>
                        <button type="button" class="tab-btn" data-tab="fr">Français</button>
                    </div>
                    
                    <div class="tab-content active" data-tab-content="ar">
                        <div class="form-group">
                            <label>العنوان بالعربية</label>
                            <textarea name="address_ar" rows="3"></textarea>
                        </div>
                    </div>
                    
                    <div class="tab-content" data-tab-content="en">
                        <div class="form-group">
                            <label>Address in English</label>
                            <textarea name="address_en" rows="3"></textarea>
                        </div>
                    </div>
                    
                    <div class="tab-content" data-tab-content="fr">
                        <div class="form-group">
                            <label>Adresse en Français</label>
                            <textarea name="address_fr" rows="3"></textarea>
                        </div>
                    </div>
                </div>

                <!-- Social Media -->
                <div class="form-section">
                    <h3>روابط وسائل التواصل الاجتماعي</h3>
                    <div class="form-row">
                        <div class="form-group">
                            <label><i class="fab fa-facebook"></i> Facebook</label>
                            <input type="url" name="facebook" placeholder="https://facebook.com/...">
                        </div>
                        <div class="form-group">
                            <label><i class="fab fa-twitter"></i> Twitter</label>
                            <input type="url" name="twitter" placeholder="https://twitter.com/...">
                        </div>
                        <div class="form-group">
                            <label><i class="fab fa-instagram"></i> Instagram</label>
                            <input type="url" name="instagram" placeholder="https://instagram.com/...">
                        </div>
                        <div class="form-group">
                            <label><i class="fab fa-youtube"></i> YouTube</label>
                            <input type="url" name="youtube" placeholder="https://youtube.com/...">
                        </div>
                        <div class="form-group">
                            <label><i class="fab fa-linkedin"></i> LinkedIn</label>
                            <input type="url" name="linkedin" placeholder="https://linkedin.com/...">
                        </div>
                        <div class="form-group">
                            <label><i class="fab fa-tiktok"></i> TikTok</label>
                            <input type="url" name="tiktok" placeholder="https://tiktok.com/...">
                        </div>
                        <div class="form-group">
                            <label><i class="fab fa-snapchat"></i> Snapchat</label>
                            <input type="url" name="snapchat" placeholder="https://snapchat.com/...">
                        </div>
                        <div class="form-group">
                            <label><i class="fab fa-telegram"></i> Telegram</label>
                            <input type="url" name="telegram" placeholder="https://t.me/...">
                        </div>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i>
                        حفظ التغييرات
                    </button>
                </div>
            </form>
        </section>

        <!-- Sliders Section -->
        <section id="sliders-section" class="content-section">
            <div class="section-header">
                <h2>إدارة السلايدر</h2>
                <button class="btn btn-primary" onclick="createSliderModal()">
                    <i class="fas fa-plus"></i>
                    إضافة شريحة جديدة
                </button>
            </div>
            <div id="sliders-list" class="items-list"></div>
        </section>

        <!-- Services Section -->
        <section id="services-section" class="content-section">
            <div class="section-header">
                <h2>إدارة الخدمات</h2>
                <button class="btn btn-primary" onclick="createServiceModal()">
                    <i class="fas fa-plus"></i>
                    إضافة خدمة جديدة
                </button>
            </div>
            <div id="services-list" class="items-list"></div>
        </section>

        <!-- Packages Section -->
        <section id="packages-section" class="content-section">
            <div class="section-header">
                <h2>إدارة الباقات</h2>
                <button class="btn btn-primary" onclick="createPackageModal()">
                    <i class="fas fa-plus"></i>
                    إضافة باقة جديدة
                </button>
            </div>
            <div id="packages-list" class="items-list"></div>
        </section>

        <!-- Testimonials Section -->
        <section id="testimonials-section" class="content-section">
            <div class="section-header">
                <h2>إدارة آراء العملاء</h2>
                <button class="btn btn-primary" onclick="createTestimonialModal()">
                    <i class="fas fa-plus"></i>
                    إضافة رأي جديد
                </button>
            </div>
            <div id="testimonials-list" class="items-list"></div>
        </section>

        <!-- Gallery Section -->
        <section id="gallery-section" class="content-section">
            <div class="section-header">
                <h2>إدارة معرض الصور</h2>
                <button class="btn btn-primary" onclick="createGalleryModal()">
                    <i class="fas fa-plus"></i>
                    إضافة صورة جديدة
                </button>
            </div>
            <div id="gallery-list" class="items-grid"></div>
        </section>

        <!-- Articles Section -->
        <section id="articles-section" class="content-section">
            <div class="section-header">
                <h2>إدارة المقالات</h2>
                <button class="btn btn-primary" onclick="createArticleModal()">
                    <i class="fas fa-plus"></i>
                    إضافة مقال جديد
                </button>
            </div>
            <div id="articles-list" class="items-list"></div>
        </section>

        <!-- Announcements Section -->
        <section id="announcements-section" class="content-section">
            <div class="section-header">
                <h2>إدارة الإعلانات والمنشورات</h2>
                <button class="btn btn-primary" onclick="createAnnouncementModal()">
                    <i class="fas fa-plus"></i>
                    إضافة إعلان جديد
                </button>
            </div>
            <div id="announcements-list" class="items-list"></div>
        </section>
    </main>

    <!-- Modal Container -->
    <div id="modal-container"></div>

    <!-- Scripts -->
    <script src="js/config.js"></script>
    <script src="js/admin.js"></script>
    <script src="js/admin-articles.js"></script>
    <script src="js/admin-announcements.js"></script>
</body>
</html>
