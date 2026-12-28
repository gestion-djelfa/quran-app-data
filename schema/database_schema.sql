-- 1. جدول الروايات المعتمدة للكتابة (ورش وحفص فقط)
CREATE TABLE writing_riwayat (
    id VARCHAR(20) PRIMARY KEY, -- 'warsh' أو 'hafs'
    name_ar VARCHAR(50) NOT NULL,
    total_pages INT NOT NULL DEFAULT 604, -- قد يختلف حسب طبعة المصحف
    total_hizb INT NOT NULL DEFAULT 60
);

-- 2. جدول السور
CREATE TABLE surahs (
    id INT PRIMARY KEY, -- 1 إلى 114
    name_ar VARCHAR(50) NOT NULL,
    revelation_type VARCHAR(10) CHECK (revelation_type IN ('meccan', 'medinan')),
    ayah_count_hafs INT NOT NULL,
    ayah_count_warsh INT NOT NULL
);

-- 3. جدول الآيات (مرتبط برواية الكتابة)
CREATE TABLE ayahs (
    id SERIAL PRIMARY KEY,
    riwayah_id VARCHAR(20) REFERENCES writing_riwayat(id),
    surah_id INT REFERENCES surahs(id),
    ayah_number INT NOT NULL,
    text_uthmani TEXT NOT NULL,
    text_plain TEXT NOT NULL, -- للبحث السريع بدون تشكيل
    page_number INT NOT NULL,
    juz_number INT NOT NULL,
    hizb_number INT NOT NULL,
    UNIQUE (riwayah_id, surah_id, ayah_number)
);

-- 4. جدول القراء (مفتوح لجميع الروايات)
CREATE TABLE reciters (
    id VARCHAR(50) PRIMARY KEY,
    name_ar VARCHAR(100) NOT NULL,
    riwayah VARCHAR(30) NOT NULL, -- 'warsh', 'hafs', 'qaloon', etc.
    country VARCHAR(50),
    audio_base_url TEXT NOT NULL,
    is_featured BOOLEAN DEFAULT FALSE
);

-- 5. جدول الأذكار
CREATE TABLE adhkar_categories (
    id VARCHAR(50) PRIMARY KEY, -- 'morning', 'evening', 'after_prayer', 'ramadan'
    title_ar VARCHAR(100) NOT NULL,
    sort_order INT DEFAULT 0
);

CREATE TABLE adhkar_items (
    id SERIAL PRIMARY KEY,
    category_id VARCHAR(50) REFERENCES adhkar_categories(id),
    text_ar TEXT NOT NULL,
    repeat_count INT NOT NULL DEFAULT 1,
    reference TEXT,
    fadl_note TEXT -- فضل الذكر إن وجد
);

-- 6. جدول المدن والولايات (لمواقيت الصلاة)
CREATE TABLE cities (
    id VARCHAR(50) PRIMARY KEY,
    country_code VARCHAR(5) NOT NULL, -- 'DZ' للجزائر
    wilaya_code VARCHAR(5),           -- '17' للجلفة مثلاً
    name_ar VARCHAR(100) NOT NULL,
    latitude DECIMAL(9, 6) NOT NULL,
    longitude DECIMAL(9, 6) NOT NULL,
    timezone VARCHAR(50) NOT NULL DEFAULT 'Africa/Algiers'
);

-- 7. جدول الختمات وحساباتها
CREATE TABLE khatmah_plans (
    id UUID PRIMARY KEY,
    title VARCHAR(100) NOT NULL,      -- مثلاً: "ختمة رمضان 1"
    riwayah_id VARCHAR(20) REFERENCES writing_riwayat(id),
    target_khatmahs INT NOT NULL DEFAULT 1,
    total_days INT NOT NULL DEFAULT 30,
    start_date DATE NOT NULL,
    current_page INT NOT NULL DEFAULT 1,
    daily_target_pages INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'completed', 'paused'))
);
