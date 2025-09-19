-- Ajans CRM veritabanı temel tablo tanımları
-- Tüm metinler ve tanımlamalar Türkçe olarak hazırlanmıştır

CREATE TABLE IF NOT EXISTS `ajanslar` (
    `ajans_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Ajans için benzersiz kimlik',
    `ajans_adı` VARCHAR(150) NOT NULL COMMENT 'Ajansın resmi adı',
    `iletişim_bilgileri` VARCHAR(255) NULL DEFAULT NULL COMMENT 'Ajansın telefon, e-posta vb. iletişim bilgileri',
    `adres` VARCHAR(255) NULL DEFAULT NULL COMMENT 'Ajansın tam adres bilgisi',
    `vergi_no` VARCHAR(50) NULL DEFAULT NULL COMMENT 'Ajansın vergi numarası',
    `kayıt_tarihi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Ajans kayıt tarihi',
    PRIMARY KEY (`ajans_id`),
    UNIQUE KEY `uniq_ajans_vergi_no` (`vergi_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajans bilgilerini saklayan ana tablo';

CREATE TABLE IF NOT EXISTS `müşteriler` (
    `musteri_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Müşteri için benzersiz kimlik',
    `ajans_id` INT UNSIGNED NOT NULL COMMENT 'Müşterinin bağlı olduğu ajans kimliği',
    `musteri_adı` VARCHAR(150) NOT NULL COMMENT 'Müşterinin ticari veya bireysel adı',
    `iletişim_bilgileri` VARCHAR(255) NULL DEFAULT NULL COMMENT 'Müşterinin telefon, e-posta vb. iletişim bilgileri',
    `adres` VARCHAR(255) NULL DEFAULT NULL COMMENT 'Müşterinin fatura veya iletişim adresi',
    `kayıt_tarihi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Müşteri kayıt tarihi',
    PRIMARY KEY (`musteri_id`),
    KEY `idx_musteri_ajans` (`ajans_id`),
    CONSTRAINT `fk_musteri_ajans` FOREIGN KEY (`ajans_id`) REFERENCES `ajanslar` (`ajans_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajanslara bağlı müşteri kayıtlarını saklayan tablo';

CREATE TABLE IF NOT EXISTS `hizmetler` (
    `hizmet_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Hizmet için benzersiz kimlik',
    `hizmet_adı` VARCHAR(150) NOT NULL COMMENT 'Hizmetin adı',
    `açıklama` TEXT NULL DEFAULT NULL COMMENT 'Hizmet hakkında açıklayıcı bilgiler',
    `fiyat` DECIMAL(12,2) NOT NULL DEFAULT 0.00 COMMENT 'Hizmetin birim fiyatı',
    `para_birimi` CHAR(3) NOT NULL DEFAULT 'TRY' COMMENT 'Hizmet için fiyatın para birimi',
    `aktiflik_durumu` TINYINT(1) NOT NULL DEFAULT 1 COMMENT 'Hizmetin aktif olup olmadığı (1=Aktif, 0=Pasif)',
    PRIMARY KEY (`hizmet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajans tarafından sunulan hizmetlerin kayıtları';

CREATE TABLE IF NOT EXISTS `ödemeler` (
    `odeme_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Ödeme için benzersiz kimlik',
    `ajans_id` INT UNSIGNED NOT NULL COMMENT 'Ödemeyi alan ajans kimliği',
    `hizmet_id` INT UNSIGNED NOT NULL COMMENT 'Ödeme ile ilişkili hizmet kimliği',
    `tutar` DECIMAL(12,2) NOT NULL DEFAULT 0.00 COMMENT 'Ödeme tutarı',
    `para_birimi` CHAR(3) NOT NULL DEFAULT 'TRY' COMMENT 'Ödemenin yapıldığı para birimi',
    `odeme_tarihi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Ödeme tarihi',
    `durum` ENUM('beklemede','tamamlandı','iptal') NOT NULL DEFAULT 'beklemede' COMMENT 'Ödemenin mevcut durumu',
    PRIMARY KEY (`odeme_id`),
    KEY `idx_odeme_ajans` (`ajans_id`),
    KEY `idx_odeme_hizmet` (`hizmet_id`),
    CONSTRAINT `fk_odeme_ajans` FOREIGN KEY (`ajans_id`) REFERENCES `ajanslar` (`ajans_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT `fk_odeme_hizmet` FOREIGN KEY (`hizmet_id`) REFERENCES `hizmetler` (`hizmet_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajanslara ait hizmet ödemelerini saklayan tablo';
