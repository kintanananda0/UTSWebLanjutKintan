-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Des 2025 pada 07.11
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_psb`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `level` enum('admin','user') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`id`, `nama`, `email`, `password`, `level`) VALUES
(1, 'admin', 'admin@gmail.com', '21232f297a57a5a743894a0e4a801fc3', 'admin'),
(2, 'admin', 'admin@gmail.com', '21232f297a57a5a743894a0e4a801fc3', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_berkas`
--

CREATE TABLE `tabel_berkas` (
  `berkas_id` int(11) NOT NULL,
  `siswa_id` int(11) DEFAULT NULL,
  `akte_kelahiran` varchar(255) DEFAULT NULL,
  `kk` varchar(255) DEFAULT NULL,
  `ijazah` varchar(255) DEFAULT NULL,
  `pas_foto` varchar(255) DEFAULT NULL,
  `tanggal_upload` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tabel_berkas`
--

INSERT INTO `tabel_berkas` (`berkas_id`, `siswa_id`, `akte_kelahiran`, `kk`, `ijazah`, `pas_foto`, `tanggal_upload`) VALUES
(5, 12, '1763832422_1763825990_gambar1.jpg', '1763832422_1763825990_gambar2.jpg', '1763832422_1763825990_gambar3.jpg', '1763832422_1763825990_gambar4.jpg', '2025-11-22 17:27:02'),
(6, 13, '1763834502_1763825990_gambar1.jpg', '1763834502_1763825990_gambar2.jpg', '1763834502_1763825990_gambar3.jpg', '1763834502_1763825990_gambar4.jpg', '2025-11-22 18:01:42'),
(7, 14, '1764059259_1763825990_gambar1.jpg', '1764059259_1763825990_gambar2.jpg', '1764059259_1763825990_gambar3.jpg', '1764059259_1763825990_gambar4.jpg', '2025-11-25 08:27:39'),
(8, 15, '1764064372_1763825990_gambar1.jpg', '1764064372_1763825990_gambar3.jpg', '1764064372_1763825990_gambar2.jpg', '1764064372_1763825990_gambar4.jpg', '2025-11-25 09:52:52'),
(9, 16, '1764065254_1763825990_gambar1.jpg', '1764065254_1763825990_gambar3.jpg', '1764065254_1763825990_gambar2.jpg', '1764065254_1763825990_gambar4.jpg', '2025-11-25 10:07:34'),
(11, 18, '1764225815_1763825990_gambar1.jpg', '1764225815_1763825990_gambar3.jpg', '1764225815_1763825990_gambar2.jpg', '1764225815_1763825990_gambar4.jpg', '2025-11-27 06:43:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_daftar`
--

CREATE TABLE `tabel_daftar` (
  `daftar_id` int(11) NOT NULL,
  `siswa_id` int(11) DEFAULT NULL,
  `jalur_pendaftaran` enum('Reguler','Prestasi','Afirmasi') DEFAULT NULL,
  `tanggal_daftar` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('Menunggu','Diterima','Ditolak') DEFAULT 'Menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tabel_daftar`
--

INSERT INTO `tabel_daftar` (`daftar_id`, `siswa_id`, `jalur_pendaftaran`, `tanggal_daftar`, `status`) VALUES
(4, 12, 'Prestasi', '2025-11-22 17:27:02', 'Menunggu'),
(5, 13, 'Prestasi', '2025-11-22 18:01:42', 'Menunggu'),
(6, 14, 'Prestasi', '2025-11-25 08:27:39', 'Ditolak'),
(8, 18, 'Prestasi', '2025-11-27 06:43:35', 'Menunggu');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_ortu`
--

CREATE TABLE `tabel_ortu` (
  `ortu_id` int(11) NOT NULL,
  `siswa_id` int(11) DEFAULT NULL,
  `nama_ayah` varchar(100) DEFAULT NULL,
  `pekerjaan_ayah` varchar(100) DEFAULT NULL,
  `nama_ibu` varchar(100) DEFAULT NULL,
  `pekerjaan_ibu` varchar(100) DEFAULT NULL,
  `no_hp_ortu` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tabel_ortu`
--

INSERT INTO `tabel_ortu` (`ortu_id`, `siswa_id`, `nama_ayah`, `pekerjaan_ayah`, `nama_ibu`, `pekerjaan_ibu`, `no_hp_ortu`) VALUES
(5, 12, 'arifin', 'petani', 'lupa nanya', 'irt', '088456120525'),
(6, 13, 'rudianto', 'petani', 'heni', 'pegawai', '082376886021'),
(7, 14, 'Rusdiyanto', 'petani', 'heni', 'pegawai', '082376886021'),
(8, 15, 'Rusdiyanto', 'petani', 'heni', 'pegawai', '082376886021'),
(9, 16, 'Rusdiyanto', 'petani', 'heni', 'pegawai', '082376886021'),
(11, 18, 'arifin', 'petani', 'lupa nanya', 'pegawai', '8965412086521');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_siswa`
--

CREATE TABLE `tabel_siswa` (
  `siswa_id` int(11) NOT NULL,
  `nisn` varchar(20) DEFAULT NULL,
  `nama_lengkap` varchar(100) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tabel_siswa`
--

INSERT INTO `tabel_siswa` (`siswa_id`, `nisn`, `nama_lengkap`, `jenis_kelamin`, `tgl_lahir`, `alamat`, `no_hp`) VALUES
(12, '123456789000', 'fadlan', 'L', '2005-02-14', 'tarusan kamang', '083113102414'),
(13, '0987654321', 'fadlan kintan', 'L', '2024-10-16', 'padang', '083811628612'),
(14, '123456789123', 'kintan', 'P', '2005-02-13', 'sijunjung', '083811628612'),
(15, '1234567890', 'fahim', 'L', '2009-06-05', 'koto baru', '014785236901'),
(16, '1478523690', 'aku', 'P', '2024-10-16', 'padang', '123456789012'),
(18, '0987654321', 'dia', 'L', '2005-02-14', 'tarusan kamang', '082376886019');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tabel_berkas`
--
ALTER TABLE `tabel_berkas`
  ADD PRIMARY KEY (`berkas_id`),
  ADD KEY `fk_berkas_siswa` (`siswa_id`);

--
-- Indeks untuk tabel `tabel_daftar`
--
ALTER TABLE `tabel_daftar`
  ADD PRIMARY KEY (`daftar_id`),
  ADD KEY `siswa_id` (`siswa_id`);

--
-- Indeks untuk tabel `tabel_ortu`
--
ALTER TABLE `tabel_ortu`
  ADD PRIMARY KEY (`ortu_id`),
  ADD KEY `fk_ortu_siswa` (`siswa_id`);

--
-- Indeks untuk tabel `tabel_siswa`
--
ALTER TABLE `tabel_siswa`
  ADD PRIMARY KEY (`siswa_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tabel_berkas`
--
ALTER TABLE `tabel_berkas`
  MODIFY `berkas_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `tabel_daftar`
--
ALTER TABLE `tabel_daftar`
  MODIFY `daftar_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `tabel_ortu`
--
ALTER TABLE `tabel_ortu`
  MODIFY `ortu_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `tabel_siswa`
--
ALTER TABLE `tabel_siswa`
  MODIFY `siswa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `tabel_berkas`
--
ALTER TABLE `tabel_berkas`
  ADD CONSTRAINT `fk_berkas_siswa` FOREIGN KEY (`siswa_id`) REFERENCES `tabel_siswa` (`siswa_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tabel_berkas_ibfk_1` FOREIGN KEY (`siswa_id`) REFERENCES `tabel_siswa` (`siswa_id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tabel_daftar`
--
ALTER TABLE `tabel_daftar`
  ADD CONSTRAINT `tabel_daftar_ibfk_1` FOREIGN KEY (`siswa_id`) REFERENCES `tabel_siswa` (`siswa_id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tabel_ortu`
--
ALTER TABLE `tabel_ortu`
  ADD CONSTRAINT `fk_ortu_siswa` FOREIGN KEY (`siswa_id`) REFERENCES `tabel_siswa` (`siswa_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tabel_ortu_ibfk_1` FOREIGN KEY (`siswa_id`) REFERENCES `tabel_siswa` (`siswa_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
