-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 12 Des 2026 pada 13.19
-- Versi server: 8.0.30
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `rapor-sekolah`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_siswa`
--

CREATE TABLE `data_siswa` (
  `nisn` varchar(10) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `kelas` int NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `password` varchar(10) DEFAULT NULL,
  `level` int NOT NULL,
  `status_akun` enum('Waiting','Approved','Rejected') DEFAULT 'Waiting'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `data_siswa`
--

INSERT INTO `data_siswa` (`nisn`, `nama`, `email`, `kelas`, `alamat`, `password`, `level`, `status_akun`) VALUES
('009346572', 'ARDIAN HINDARMAN', 'ardian@gmail.com', 9, 'Babakan Irigasi No. 79', 'ARDIANSAJA', 1, 'Approved'),
('0104354420', 'TRENNA AURELIA', 'trenna@gmail.com', 9, '', 'trenna1', 1, 'Approved'),
('0104861940', 'EVRILLY BELENA NUGRAHA CITRO', 'evrilly@gmail.com', 9, '', 'evrilly1', 1, 'Approved'),
('0107738488', 'RHEISYA DAHLIA PUTERI.', 'rheisya@gmail.com', 9, '', 'rheisya1', 1, 'Approved'),
('0109995610', 'LIONEL YANESKEY', 'lionel@gmail.com', 9, '', 'lionel1', 1, 'Approved'),
('011231602', 'DENIS ABRAHAM', 'denis@gmail.com', 9, 'Jl. Tekuk Buyung Kaler No.11', 'denisaja', 1, 'Approved'),
('0118472230', 'NOUBISSI JUNIOR', 'noubissi@gmail.com', 9, '', 'noubissi1', 1, 'Approved'),
('0118638370', 'YOEL FEBRIAN NATHANAEL', 'yoel@gmail.com', 9, '', 'yoel1', 1, 'Approved'),
('011922885', 'ALEYA NESYA SUWITO', 'aleya@gmail.com', 9, 'Pawon V No. 9', 'aleyanesya', 1, 'Approved'),
('013870858', 'DHEFINA AULYA ADHANI', 'dhefina12@smp.belajar.id', 9, 'Cibadak No.221', 'dhefinaaja', 1, 'Approved'),
('1000000001', 'admin', 'superadmin@gracia.com', 99, 'superadmin', 'superadmin', 2, 'Approved'),
('12121212', 'syeren maria', 'kinoysyeren@smp.belajar.id', 12, 'bandung', 'eren12', 1, 'Waiting'),
('3000000001', 'MARVIN', 'marvin@guru.com', 99, 'marvin', '123123', 3, 'Approved'),
('3000000002', 'STEFANIE', 'stefani@guru.com', 99, 'Bandung', '123123', 3, 'Approved'),
('3000000003', 'PRAS', 'pras@guru.com', 99, '', '111222', 3, 'Waiting'),
('3000000004', 'NINING', 'nining@guru.com', 99, 'Bandung', '332211', 3, 'Approved'),
('3000000005', 'TETTI', 'tetti@guru.com', 99, 'Bandung', '321321', 3, 'Waiting'),
('3000000006', 'RISMA', 'risma@guru.com', 99, 'Bandung', '123456', 3, 'Waiting'),
('3000000007', 'FRANSISKUS', 'frans@guru.com', 99, 'Bandung', '321123', 3, 'Waiting'),
('3000000008', 'EDWIN', 'edwin@guru.com', 99, 'Bandung', '001122', 3, 'Waiting'),
('3000000009', 'MARIA', 'maria@guru.com', 99, 'Bandung', '135135', 3, 'Approved');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kehadiran`
--

CREATE TABLE `kehadiran` (
  `id_kehadiran` int NOT NULL,
  `nisn` varchar(10) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `status` enum('Hadir','Izin','Sakit','Alpha') DEFAULT 'Hadir',
  `semester` enum('Ganjil','Genap') DEFAULT 'Ganjil'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `kehadiran`
--

INSERT INTO `kehadiran` (`id_kehadiran`, `nisn`, `tanggal`, `status`, `semester`) VALUES
(1, '011922885', '2026-05-24', 'Hadir', 'Ganjil'),
(2, '011922885', '2026-05-23', 'Sakit', 'Ganjil'),
(3, '011922885', '2026-05-22', 'Alpha', 'Ganjil'),
(4, '011922885', '2026-05-25', 'Hadir', 'Ganjil'),
(5, '011922885', '2026-05-26', 'Hadir', 'Ganjil'),
(6, '013870858', '2026-05-26', 'Hadir', 'Ganjil'),
(7, '013870858', '2026-05-05', 'Hadir', 'Ganjil'),
(8, '013870858', '2026-05-28', 'Hadir', 'Ganjil'),
(9, '013870858', '2026-05-29', 'Hadir', 'Ganjil'),
(10, '013870858', '2026-05-31', 'Hadir', 'Ganjil');

-- --------------------------------------------------------

--
-- Struktur dari tabel `komentar_guru`
--

CREATE TABLE `komentar_guru` (
  `id_komentar` int NOT NULL,
  `nisn` varchar(10) DEFAULT NULL,
  `judul_komentar` varchar(100) DEFAULT NULL,
  `isi_komentar` text,
  `tanggal_input` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `komentar_guru`
--

INSERT INTO `komentar_guru` (`id_komentar`, `nisn`, `judul_komentar`, `isi_komentar`, `tanggal_input`) VALUES
(2, '011922885', 'Bahasa Inggris', 'Pelajari lebih banyak kosa kata', '2026-05-25'),
(3, '0118638370', 'MAtematika', 'pelajari bilangan bulat', '2026-05-26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_pelajaran`
--

CREATE TABLE `mata_pelajaran` (
  `id_matapelajaran` varchar(2) NOT NULL,
  `matapelajaran` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `mata_pelajaran`
--

INSERT INTO `mata_pelajaran` (`id_matapelajaran`, `matapelajaran`) VALUES
('1a', 'Pendidikan Agama '),
('1b', 'Pendidikan Pancasila'),
('1c', 'Bahasa Indonesia'),
('1d', 'Bahasa Inggris'),
('1e', 'Matematika'),
('1f', 'IPA'),
('1g', 'IPS'),
('1h', 'PJOK'),
('1i', 'TIK'),
('1j', 'SB'),
('1k', 'Bahasa Sunda');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mengajar_guru`
--

CREATE TABLE `mengajar_guru` (
  `id_mengajar` int NOT NULL,
  `nisn_guru` varchar(20) NOT NULL,
  `id_matapelajaran` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `mengajar_guru`
--

INSERT INTO `mengajar_guru` (`id_mengajar`, `nisn_guru`, `id_matapelajaran`) VALUES
(1, '3000000001', '1e'),
(2, '3000000001', '1i'),
(3, '3000000002', '1c'),
(4, '3000000002', '1a'),
(5, '3000000002', '1j'),
(7, '3000000009', '1f');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggaran`
--

CREATE TABLE `pelanggaran` (
  `id_pelanggaran` int NOT NULL,
  `nisn` varchar(10) DEFAULT NULL,
  `jenis_pelanggaran` varchar(100) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `kategori` enum('Ringan','Sedang','Berat') DEFAULT 'Ringan'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `pelanggaran`
--

INSERT INTO `pelanggaran` (`id_pelanggaran`, `nisn`, `jenis_pelanggaran`, `tanggal`, `kategori`) VALUES
(3, '011922885', 'Terlambat', '2026-05-25', 'Ringan'),
(4, '013870858', 'Tidak bawa topi', '2026-05-26', 'Ringan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_nilai`
--

CREATE TABLE `tabel_nilai` (
  `id_nilai` int NOT NULL,
  `nisn` varchar(10) DEFAULT NULL,
  `id_matapelajaran` varchar(2) DEFAULT NULL,
  `pe1` int DEFAULT '0',
  `pe2` int DEFAULT '0',
  `pe3` int DEFAULT '0',
  `pe4` int DEFAULT '0',
  `pe5` int DEFAULT '0',
  `pe6` int DEFAULT '0',
  `pts` int DEFAULT '0',
  `asaj` int DEFAULT '0',
  `semester` enum('Ganjil','Genap') DEFAULT 'Ganjil'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `tabel_nilai`
--

INSERT INTO `tabel_nilai` (`id_nilai`, `nisn`, `id_matapelajaran`, `pe1`, `pe2`, `pe3`, `pe4`, `pe5`, `pe6`, `pts`, `asaj`, `semester`) VALUES
(1, '009346572', '1a', 0, 0, 0, 0, 0, 0, 0, 0, 'Ganjil'),
(2, '009346572', '1b', 50, 55, 45, 70, 67, 100, 90, 80, 'Ganjil'),
(3, '009346572', '1c', 50, 60, 55, 70, 66, 45, 0, 0, 'Ganjil'),
(4, '013870858', '1a', 80, 40, 66, 80, 88, 90, 80, 90, 'Ganjil'),
(5, '013870858', '1b', 70, 80, 78, 70, 88, 77, 89, 88, 'Ganjil'),
(6, '0104861940', '1h', 90, 80, 0, 0, 0, 0, 0, 0, 'Ganjil'),
(7, '011922885', '1a', 100, 10, 70, 80, 90, 100, 100, 90, 'Ganjil'),
(8, '009346572', '1a', 80, 90, 88, 89, 90, 91, 98, 88, 'Ganjil'),
(9, '009346572', '1c', 90, 90, 90, 0, 0, 0, 80, 70, 'Ganjil'),
(10, '013870858', '1a', 90, 88, 89, 99, 87, 88, 80, 87, 'Ganjil'),
(11, '013870858', '1b', 89, 87, 77, 78, 70, 79, 80, 88, 'Ganjil'),
(12, '013870858', '1c', 88, 78, 76, 79, 77, 80, 88, 87, 'Ganjil'),
(13, '013870858', '1d', 90, 89, 88, 87, 80, 88, 88, 90, 'Ganjil'),
(14, '013870858', '1e', 90, 88, 80, 78, 79, 77, 4, 81, 'Ganjil'),
(15, '013870858', '1f', 88, 89, 82, 85, 95, 89, 89, 85, 'Ganjil'),
(16, '013870858', '1g', 90, 88, 78, 80, 88, 78, 80, 88, 'Ganjil'),
(17, '013870858', '1h', 90, 88, 78, 65, 78, 88, 80, 87, 'Ganjil'),
(18, '013870858', '1j', 88, 78, 89, 88, 98, 80, 88, 78, 'Ganjil'),
(19, '013870858', '1k', 80, 77, 76, 77, 88, 90, 91, 90, 'Ganjil'),
(20, '013870858', '1i', 90, 88, 78, 90, 78, 89, 89, 95, 'Ganjil'),
(21, '011922885', '1e', 100, 100, 51, 0, 0, 0, 4, 0, 'Ganjil'),
(22, '011922885', '1e', 90, 0, 0, 0, 0, 0, 0, 0, 'Genap'),
(23, '0109995610', '1k', 75, 0, 0, 0, 0, 0, 0, 0, 'Genap'),
(24, '011922885', '1c', 66, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(25, '009346572', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(26, '011231602', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(27, '013870858', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(28, '0104861940', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(29, '0109995610', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(30, '0118472230', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(31, '0107738488', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(32, '0104354420', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(33, '0118638370', '1c', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(34, '011922885', '1i', 0, 0, 0, 0, 0, 0, 4, 0, 'Genap'),
(35, '009346572', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(36, '011231602', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(37, '013870858', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(38, '0104861940', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(39, '0109995610', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(40, '0118472230', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(41, '0107738488', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(42, '0104354420', '1i', 0, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(43, '0118638370', '1i', 88, 0, 0, 0, 0, 0, 3, 0, 'Genap'),
(44, '009346572', '1e', 70, 85, 66, 0, 0, 0, 4, 0, 'Ganjil'),
(45, '011231602', '1e', 0, 0, 0, 0, 0, 0, 4, 0, 'Ganjil'),
(46, '0104861940', '1e', 0, 0, 0, 0, 0, 0, 4, 0, 'Ganjil'),
(47, '0109995610', '1e', 67, 23, 0, 0, 0, 0, 3, 0, 'Ganjil'),
(48, '0118472230', '1e', 0, 20, 0, 0, 0, 0, 3, 0, 'Ganjil'),
(49, '0107738488', '1e', 25, 0, 0, 0, 0, 0, 3, 0, 'Ganjil'),
(50, '0104354420', '1e', 32, 23, 0, 0, 0, 0, 4, 0, 'Ganjil'),
(51, '0118638370', '1e', 0, 0, 0, 0, 0, 0, 4, 0, 'Ganjil');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `data_siswa`
--
ALTER TABLE `data_siswa`
  ADD PRIMARY KEY (`nisn`);

--
-- Indeks untuk tabel `kehadiran`
--
ALTER TABLE `kehadiran`
  ADD PRIMARY KEY (`id_kehadiran`),
  ADD KEY `nisn` (`nisn`);

--
-- Indeks untuk tabel `komentar_guru`
--
ALTER TABLE `komentar_guru`
  ADD PRIMARY KEY (`id_komentar`),
  ADD KEY `fk_komentar_siswa` (`nisn`);

--
-- Indeks untuk tabel `mata_pelajaran`
--
ALTER TABLE `mata_pelajaran`
  ADD PRIMARY KEY (`id_matapelajaran`);

--
-- Indeks untuk tabel `mengajar_guru`
--
ALTER TABLE `mengajar_guru`
  ADD PRIMARY KEY (`id_mengajar`),
  ADD KEY `nisn_guru` (`nisn_guru`),
  ADD KEY `id_matapelajaran` (`id_matapelajaran`);

--
-- Indeks untuk tabel `pelanggaran`
--
ALTER TABLE `pelanggaran`
  ADD PRIMARY KEY (`id_pelanggaran`),
  ADD KEY `fk_pelanggaran_siswa` (`nisn`);

--
-- Indeks untuk tabel `tabel_nilai`
--
ALTER TABLE `tabel_nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `fk_siswa` (`nisn`),
  ADD KEY `fk_mapel` (`id_matapelajaran`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `kehadiran`
--
ALTER TABLE `kehadiran`
  MODIFY `id_kehadiran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `komentar_guru`
--
ALTER TABLE `komentar_guru`
  MODIFY `id_komentar` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `mengajar_guru`
--
ALTER TABLE `mengajar_guru`
  MODIFY `id_mengajar` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `pelanggaran`
--
ALTER TABLE `pelanggaran`
  MODIFY `id_pelanggaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tabel_nilai`
--
ALTER TABLE `tabel_nilai`
  MODIFY `id_nilai` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kehadiran`
--
ALTER TABLE `kehadiran`
  ADD CONSTRAINT `kehadiran_ibfk_1` FOREIGN KEY (`nisn`) REFERENCES `data_siswa` (`nisn`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `komentar_guru`
--
ALTER TABLE `komentar_guru`
  ADD CONSTRAINT `fk_komentar_siswa` FOREIGN KEY (`nisn`) REFERENCES `data_siswa` (`nisn`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mengajar_guru`
--
ALTER TABLE `mengajar_guru`
  ADD CONSTRAINT `mengajar_guru_ibfk_1` FOREIGN KEY (`nisn_guru`) REFERENCES `data_siswa` (`nisn`) ON DELETE CASCADE,
  ADD CONSTRAINT `mengajar_guru_ibfk_2` FOREIGN KEY (`id_matapelajaran`) REFERENCES `mata_pelajaran` (`id_matapelajaran`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pelanggaran`
--
ALTER TABLE `pelanggaran`
  ADD CONSTRAINT `fk_pelanggaran_siswa` FOREIGN KEY (`nisn`) REFERENCES `data_siswa` (`nisn`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tabel_nilai`
--
ALTER TABLE `tabel_nilai`
  ADD CONSTRAINT `fk_mapel` FOREIGN KEY (`id_matapelajaran`) REFERENCES `mata_pelajaran` (`id_matapelajaran`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_siswa` FOREIGN KEY (`nisn`) REFERENCES `data_siswa` (`nisn`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
