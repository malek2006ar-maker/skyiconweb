<?php
/**
 * Sky Icon Travel - نظام المصادقة
 * Authentication System
 */

// بدء الجلسة
session_start();

// كلمة المرور الافتراضية (يمكن تغييرها)
define('ADMIN_PASSWORD', 'skyicon123');

// التحقق من تسجيل الدخول
function isLoggedIn() {
    return isset($_SESSION['admin_logged_in']) && $_SESSION['admin_logged_in'] === true;
}

// تسجيل الدخول
function login($password) {
    if ($password === ADMIN_PASSWORD) {
        $_SESSION['admin_logged_in'] = true;
        $_SESSION['login_time'] = time();
        return true;
    }
    return false;
}

// تسجيل الخروج
function logout() {
    session_destroy();
    header('Location: login.php');
    exit();
}

// التحقق من انتهاء الجلسة (بعد 24 ساعة)
if (isLoggedIn()) {
    $session_duration = 24 * 60 * 60; // 24 ساعة
    if ((time() - $_SESSION['login_time']) > $session_duration) {
        logout();
    }
}

// حماية الصفحة
function requireAuth() {
    if (!isLoggedIn()) {
        header('Location: login.php');
        exit();
    }
}
