-- Membuat database db_ukk
CREATE DATABASE IF NOT EXISTS db_ukk;
USE db_ukk;

-- Tabel admin
CREATE TABLE admin (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(255) NOT NULL
);

-- Tabel siswa
CREATE TABLE siswa (
    nis VARCHAR(20) PRIMARY KEY,
    kelas VARCHAR(10) NOT NULL
);

-- Tabel kategori
CREATE TABLE kategori (
    id_kategori INT PRIMARY KEY AUTO_INCREMENT,
    ket_kategori VARCHAR(100) NOT NULL
);

-- Tabel input_aspirasi
CREATE TABLE input_aspirasi (
    id_pelaporan INT PRIMARY KEY AUTO_INCREMENT,
    nis VARCHAR(20) NOT NULL,
    id_kategori INT NOT NULL,
    lokasi VARCHAR(100) NOT NULL,
    ket TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (nis) REFERENCES siswa(nis),
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
);

-- Tabel aspirasi
CREATE TABLE aspirasi (
    id_pelaporan INT PRIMARY KEY,
    id_kategori INT NOT NULL,
    status ENUM('Menunggu', 'Proses', 'Selesai') DEFAULT 'Menunggu',
    feedback TEXT,
    progress INT DEFAULT 0,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pelaporan) REFERENCES input_aspirasi(id_pelaporan),
    FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
);

-- Tabel histori_status
CREATE TABLE histori_status (
    id_histori INT PRIMARY KEY AUTO_INCREMENT,
    id_pelaporan INT NOT NULL,
    status ENUM('Menunggu', 'Proses', 'Selesai') NOT NULL,
    feedback TEXT,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pelaporan) REFERENCES input_aspirasi(id_pelaporan)
);

-- Insert data dummy untuk admin
INSERT INTO admin (username, password) VALUES ('admin', 'admin123');

-- Insert data dummy untuk kategori
INSERT INTO kategori (ket_kategori) VALUES
('Sarana Prasarana'),
('Kebersihan'),
('Keamanan'),
('Akademik'),
('Lainnya');