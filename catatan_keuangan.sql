-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 16 Nov 2025 pada 18.47
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `catatan_keuangan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `anggaran`
--

CREATE TABLE `anggaran` (
  `id` int(11) UNSIGNED NOT NULL,
  `bulan` int(2) NOT NULL,
  `tahun` int(4) NOT NULL,
  `minggu_ke` int(1) NOT NULL COMMENT 'Minggu ke- (1-5)',
  `kategori_id` int(5) UNSIGNED NOT NULL,
  `jumlah_direncanakan` decimal(15,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `anggaran`
--

INSERT INTO `anggaran` (`id`, `bulan`, `tahun`, `minggu_ke`, `kategori_id`, `jumlah_direncanakan`) VALUES
(8, 11, 2025, 3, 1, 200000.00),
(9, 11, 2025, 3, 8, 17000.00),
(10, 11, 2025, 3, 10, 21000.00),
(11, 11, 2025, 3, 2, 50000.00),
(12, 11, 2025, 3, 4, 25000.00),
(13, 11, 2025, 3, 9, 31000.00),
(14, 11, 2025, 3, 3, 30000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id` int(5) UNSIGNED NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `tipe` enum('pendapatan','pengeluaran') NOT NULL DEFAULT 'pengeluaran',
  `grup` varchar(50) DEFAULT NULL COMMENT 'Contoh: Wajib, Opsional, Tabungan'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`, `tipe`, `grup`) VALUES
(1, 'Uang Saku', 'pendapatan', 'Pendapatan'),
(2, 'Makan', 'pengeluaran', 'Wajib'),
(3, 'Transportasi', 'pengeluaran', 'Wajib'),
(4, 'Pulsa/Internet', 'pengeluaran', 'Wajib'),
(5, 'Kebutuhan Kampus', 'pengeluaran', 'Wajib'),
(6, 'Hiburan', 'pengeluaran', 'Opsional'),
(7, 'Jajan', 'pengeluaran', 'Opsional'),
(8, 'Belanja Lainnya', 'pengeluaran', 'Opsional'),
(9, 'Tabungan Rutin', 'pengeluaran', 'Tabungan'),
(10, 'Dana Darurat', 'pengeluaran', 'Tabungan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int(11) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `kategori_id` int(5) UNSIGNED NOT NULL,
  `rincian` varchar(255) DEFAULT NULL,
  `jumlah` decimal(15,2) NOT NULL COMMENT 'Positif untuk pendapatan, negatif untuk pengeluaran',
  `catatan` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id`, `tanggal`, `kategori_id`, `rincian`, `jumlah`, `catatan`, `created_at`) VALUES
(2, '2025-11-16', 1, 'pemasukan mingguan', 200000.00, '', '2025-11-16 15:48:26'),
(5, '2025-11-16', 8, 'bayar easycash', -17000.00, 'bayar utang easycash', '2025-11-16 15:51:13'),
(6, '2025-11-16', 10, 'dana darurat perminggu', -21000.00, 'termasuk biaya admin', '2025-11-16 15:52:18'),
(7, '2025-11-16', 2, 'ngopi di cafee', -15000.00, '', '2025-11-16 16:31:53'),
(8, '2025-11-16', 9, 'investasi', -31000.00, '', '2025-11-16 16:35:58');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `created_at`) VALUES
(1, 'nehemia', 'nehemiadm17@gmail.com', '$2y$10$GlXblcHFaXH5YD3IIKM/C.878xlpIhck98Jd7EM5ytcBh1QkLtHLW', '2025-11-16 16:11:52');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `anggaran`
--
ALTER TABLE `anggaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `anggaran_kategori_id_foreign` (`kategori_id`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaksi_kategori_id_foreign` (`kategori_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `anggaran`
--
ALTER TABLE `anggaran`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `anggaran`
--
ALTER TABLE `anggaran`
  ADD CONSTRAINT `anggaran_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
