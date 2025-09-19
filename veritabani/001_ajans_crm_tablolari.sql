-- Ajans CRM veritabanı şeması kurulumu
-- Tüm tanımlar ve açıklamalar Türkçe olarak hazırlanmıştır

CREATE DATABASE IF NOT EXISTS `yazilimustasi_crm`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_turkish_ci;

CREATE USER IF NOT EXISTS 'yazilimustasi_crm'@'%' IDENTIFIED BY 'Precadmedya345';
GRANT ALL PRIVILEGES ON `yazilimustasi_crm`.* TO 'yazilimustasi_crm'@'%';
FLUSH PRIVILEGES;

USE `yazilimustasi_crm`;

CREATE TABLE IF NOT EXISTS `ajanslar` (
    `ajans_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Ajansın benzersiz kimliği',
    `ajans_adi` VARCHAR(150) NOT NULL COMMENT 'Ajansın resmi adı',
    `iletisim` VARCHAR(255) DEFAULT NULL COMMENT 'Ajansın telefon, e-posta vb. iletişim bilgileri',
    `adres` TEXT DEFAULT NULL COMMENT 'Ajansın açık adres bilgisi',
    `vergi_no` VARCHAR(50) DEFAULT NULL COMMENT 'Ajansın vergi kimlik numarası',
    `kayit_tarihi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Ajansın sisteme kayıt tarihi',
    PRIMARY KEY (`ajans_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajans kayıtlarının tutulduğu ana tablo';

CREATE TABLE IF NOT EXISTS `musteriler` (
    `musteri_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Müşterinin benzersiz kimliği',
    `ajans_id` INT UNSIGNED NOT NULL COMMENT 'Müşterinin bağlı olduğu ajans kimliği',
    `musteri_adi` VARCHAR(150) NOT NULL COMMENT 'Müşterinin ticari veya bireysel adı',
    `iletisim` VARCHAR(255) DEFAULT NULL COMMENT 'Müşterinin telefon, e-posta vb. iletişim bilgileri',
    `adres` TEXT DEFAULT NULL COMMENT 'Müşterinin iletişim veya fatura adresi',
    `kayit_tarihi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Müşterinin sisteme kayıt tarihi',
    PRIMARY KEY (`musteri_id`),
    KEY `idx_musteriler_ajans_id` (`ajans_id`),
    CONSTRAINT `fk_musteriler_ajanslar` FOREIGN KEY (`ajans_id`) REFERENCES `ajanslar` (`ajans_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajanslara bağlı müşteri kayıtları';

CREATE TABLE IF NOT EXISTS `hizmetler` (
    `hizmet_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Hizmetin benzersiz kimliği',
    `hizmet_adi` VARCHAR(150) NOT NULL COMMENT 'Sunulan hizmetin adı',
    `aciklama` TEXT DEFAULT NULL COMMENT 'Hizmet hakkında detaylı açıklama',
    `fiyat` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Hizmetin standart fiyatı',
    `para_birimi` VARCHAR(3) NOT NULL DEFAULT 'TRY' COMMENT 'Hizmet için kullanılan para birimi',
    `aktif` TINYINT(1) NOT NULL DEFAULT 1 COMMENT 'Hizmetin aktiflik durumu (1=Aktif, 0=Pasif)',
    PRIMARY KEY (`hizmet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajans tarafından sunulan hizmet kayıtları';

CREATE TABLE IF NOT EXISTS `odemeler` (
    `odeme_id` INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Ödemenin benzersiz kimliği',
    `ajans_id` INT UNSIGNED NOT NULL COMMENT 'Ödemeyi alan ajans kimliği',
    `hizmet_id` INT UNSIGNED NOT NULL COMMENT 'Ödeme ile ilişkili hizmet kimliği',
    `tutar` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Ödemenin tutarı',
    `para_birimi` VARCHAR(3) NOT NULL DEFAULT 'TRY' COMMENT 'Ödemenin para birimi',
    `odeme_tarihi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Ödemenin gerçekleştirildiği tarih',
    `durum` ENUM('Beklemede','Ödendi','Gecikmiş') NOT NULL DEFAULT 'Beklemede' COMMENT 'Ödemenin güncel durumu',
    PRIMARY KEY (`odeme_id`),
    KEY `idx_odemeler_ajans_id` (`ajans_id`),
    KEY `idx_odemeler_hizmet_id` (`hizmet_id`),
    CONSTRAINT `fk_odemeler_ajanslar` FOREIGN KEY (`ajans_id`) REFERENCES `ajanslar` (`ajans_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT `fk_odemeler_hizmetler` FOREIGN KEY (`hizmet_id`) REFERENCES `hizmetler` (`hizmet_id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci COMMENT='Ajans hizmetlerine ait ödeme kayıtları';
