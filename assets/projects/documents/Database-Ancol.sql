-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 29, 2025 at 03:40 AM
-- Server version: 10.1.38-MariaDB
-- PHP Version: 5.6.40

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `apk_ancol`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `HitungTotalPendapatanAncol` ()  BEGIN
    SELECT 
        SUM(pembelian.total_harga) AS total_pendapatan_keseluruhan
    FROM 
        pembelian;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `LihatDetailPembelian` (IN `id_pembeli` INT(11))  BEGIN
    SELECT pembelian.id_pembeli, tiket.nama_tiket, pembelian.jumlah_tiket, pembelian.total_harga
    FROM pembelian
    INNER JOIN tiket ON pembelian.id_tiket = tiket.id_tiket
    WHERE pembelian.id_pembeli = id_pembeli;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `atraksi`
--

CREATE TABLE `atraksi` (
  `id_atraksi` int(11) NOT NULL,
  `nama_atraksi` varchar(50) DEFAULT NULL,
  `deskripsi_singkat` varchar(100) DEFAULT NULL,
  `jenis_atraksi` varchar(50) DEFAULT NULL,
  `lokasi` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `atraksi`
--

INSERT INTO `atraksi` (`id_atraksi`, `nama_atraksi`, `deskripsi_singkat`, `jenis_atraksi`, `lokasi`) VALUES
(1, 'Dunia Fantasi (Dufan)', 'Berbagai wahana seru dan menantang untuk segala usia.', 'Wahana Permainan', 'Ancol Taman Impian'),
(2, 'Sea World Ancol', 'Akuarium raksasa dengan koleksi biota laut yang beragam.', 'Akuarium', 'Ancol Taman Impian'),
(3, 'Atlantis Water Adventures', 'Taman rekreasi air dengan berbagai jenis seluncuran dan kolam.', 'Taman Air', 'Ancol Taman Impian'),
(4, 'Ocean Dream Samudra', 'Pertunjukan lumba-lumba, singa laut, dan berbagai satwa lainnya.', 'Pertunjukan Satwa', 'Ancol Taman Impian'),
(5, 'Pantai Lagoon Ancol', 'Pantai buatan dengan pasir putih dan air yang tenang.', 'Pantai', 'Ancol Taman Impian'),
(6, 'Gondola Ancol', 'Kereta gantung yang menawarkan pemandangan indah Teluk Jakarta dan Ancol.', 'Atraksi Lain', 'Ancol Taman Impian'),
(7, 'Faunaland Ancol', 'Kebun binatang dengan berbagai jenis hewan dari seluruh dunia.', 'Kebun Binatang', 'Ancol Taman Impian'),
(8, 'Artmarket Ancol', 'Pusat perbelanjaan seni dan kerajinan tangan.', 'Area Perbelanjaan', 'Ancol Taman Impian'),
(9, 'Alive Museum Ancol', 'Museum interaktif dengan ilusi optik dan seni 3D.', 'Museum', 'Ancol Taman Impian'),
(10, 'Jakarta Bird Land', 'Taman burung dengan berbagai jenis burung eksotis.', 'Taman Burung', 'Ancol Taman Impian');

-- --------------------------------------------------------

--
-- Table structure for table `event`
--

CREATE TABLE `event` (
  `id_event` int(11) NOT NULL,
  `nama_event` varchar(50) DEFAULT NULL,
  `deskripsi` text,
  `tanggal_waktu_mulai` date DEFAULT NULL,
  `tanggal_waktu_berakhir` date DEFAULT NULL,
  `lokasi` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `event`
--

INSERT INTO `event` (`id_event`, `nama_event`, `deskripsi`, `tanggal_waktu_mulai`, `tanggal_waktu_berakhir`, `lokasi`) VALUES
(1, 'Festival Layang-Layang Internasional Ancol', 'Menampilkan berbagai layang-layang unik dari berbagai negara.', '2025-07-26', '2025-07-28', 'Pantai Lagoon Ancol'),
(2, 'Konser Musik Spesial Liburan Sekolah', 'Menghadirkan artis dan band populer untuk memeriahkan libur sekolah.', '2025-06-28', '2025-06-28', 'Panggung Carnaval Ancol'),
(3, 'Pertunjukan Lumba-Lumba Spesial Akhir Pekan', 'Sesi pertunjukan lumba-lumba dengan atraksi yang lebih menarik.', '2025-05-24', '2025-05-25', 'Ocean Dream Samudra'),
(4, 'Night at the Aquarium: Jelajah Malam Sea World', 'Pengalaman unik menjelajahi kehidupan laut di malam hari.', '2025-08-16', '2025-08-16', 'Sea World Ancol'),
(5, 'Pawai Seni dan Budaya Ancol', 'Parade kostum unik, tarian tradisional, dan pertunjukan seni lainnya.', '2025-09-14', '2025-09-14', 'Area Boulevard Ancol'),
(6, 'Festival Jajanan Kekinian Ancol', 'Menawarkan berbagai macam makanan dan minuman hits.', '2025-10-04', '2025-10-06', 'Pantai Carnaval Ancol'),
(7, 'Halloween Spooktacular di Dufan', 'Acara Halloween dengan wahana dan dekorasi bertema horor.', '2025-10-31', '2025-10-31', 'Dunia Fantasi (Dufan)'),
(8, 'Lomba Mewarnai Anak Tingkat Nasional', 'Kompetisi mewarnai untuk anak-anak usia sekolah dasar.', '2025-11-10', '2025-11-10', 'Indoor Stage Ancol'),
(9, 'New Year\'s Eve Fireworks Spectacular', 'Pesta kembang api meriah untuk menyambut Tahun Baru.', '2025-12-31', '2026-01-01', 'Pusat Area Ancol'),
(10, 'Workshop Kreatif Daur Ulang Sampah Pantai', 'Mengajarkan cara membuat kerajinan dari sampah yang ditemukan di pantai.', '2026-01-18', '2026-01-18', 'Eco Park Ancol');

-- --------------------------------------------------------

--
-- Table structure for table `history`
--

CREATE TABLE `history` (
  `id_history` int(11) NOT NULL,
  `nama_table` varchar(50) DEFAULT NULL,
  `aksi` enum('INSERT','UPDATE','DELETE') DEFAULT NULL,
  `data_lama` text,
  `data_baru` text,
  `waktu_aksi` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `pengguna` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `history`
--

INSERT INTO `history` (`id_history`, `nama_table`, `aksi`, `data_lama`, `data_baru`, `waktu_aksi`, `pengguna`) VALUES
(1, 'pembelian', 'UPDATE', 'id_pembeli:4004, id_pengguna:1005, id_tiket:5006, tanggal_pembelian:2025-05-28 15:43:18, jumlah_tiket:3, total_harga:450000, kode_unik_tiket:TERUSANDUFAN-5006-004', 'id_pembeli:4004, id_pengguna:1005, id_tiket:5006, tanggal_pembelian:2025-05-28 15:43:18, jumlah_tiket:3, total_harga:450000, kode_unik_tiket:TERUSANDUFAN-5006-004', '2025-05-29 01:12:40', 'SYSTEM'),
(2, 'pembelian', 'DELETE', 'id_pembeli:4005, id_pengguna:1006, id_tiket:5003, jumlah_tiket:4, total_harga:880000, kode_unik_tiket:ATLANTIS-5003-005', NULL, '2025-05-29 01:26:29', 'SYSTEM'),
(3, 'pembelian', 'INSERT', NULL, 'id_pembeli:4011, id_pengguna:1001, id_tiket:5002, jumlah_tiket:2, total_harga:390000, kode_unik_tiket:SWORLD-5002-001', '2025-05-29 01:29:45', 'SYSTEM');

-- --------------------------------------------------------

--
-- Table structure for table `pembelian`
--

CREATE TABLE `pembelian` (
  `id_pembeli` int(11) NOT NULL,
  `id_pengguna` int(11) DEFAULT NULL,
  `id_tiket` int(11) DEFAULT NULL,
  `jumlah_tiket` int(11) DEFAULT NULL,
  `tanggal_pembelian` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_harga` decimal(10,0) DEFAULT NULL,
  `kode_unik_tiket` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pembelian`
--

INSERT INTO `pembelian` (`id_pembeli`, `id_pengguna`, `id_tiket`, `jumlah_tiket`, `tanggal_pembelian`, `total_harga`, `kode_unik_tiket`) VALUES
(4001, 1001, 5002, 2, '2025-05-28 08:43:18', '390000', 'SWORLD-5002-001'),
(4002, 1003, 5004, 1, '2025-05-28 08:43:18', '150000', 'KONSER-5004-002'),
(4003, 1002, 5001, 3, '2025-05-28 08:43:18', '825000', 'REGDUFAN-5001-003'),
(4004, 1005, 5006, 3, '2025-05-28 08:43:18', '450000', 'TERUSANDUFAN-5006-004'),
(4006, 1009, 5005, 2, '2025-05-28 08:43:18', '500000', 'NIGHTAQUARIUM-5005-006'),
(4007, 1010, 5007, 2, '2025-05-28 08:43:18', '300000', 'FAUNA-5007-007'),
(4008, 1004, 5009, 1, '2025-05-28 08:43:18', '120000', 'LUMBA-5009-008'),
(4009, 1007, 5008, 6, '2025-05-28 08:43:18', '300000', 'LAYANG-5008-009'),
(4010, 1008, 5010, 2, '2025-05-28 08:43:18', '2000000', 'ANNUAL-5010-010'),
(4011, 1001, 5002, 2, '2025-05-29 01:29:45', '390000', 'SWORLD-5002-001');

--
-- Triggers `pembelian`
--
DELIMITER $$
CREATE TRIGGER `after_update_pembelian` AFTER UPDATE ON `pembelian` FOR EACH ROW BEGIN
    INSERT INTO history (
        nama_table,
        aksi,
        data_lama,
        data_baru,
        waktu_aksi,
        pengguna
    ) VALUES (
        'pembelian',
        'UPDATE',
        CONCAT(
            'id_pembeli:', OLD.id_pembeli, ', ',
            'id_pengguna:', OLD.id_pengguna, ', ',
            'id_tiket:', OLD.id_tiket, ', ',
            'tanggal_pembelian:', OLD.tanggal_pembelian, ', ',
            'jumlah_tiket:', OLD.jumlah_tiket, ', ',
            'total_harga:', OLD.total_harga, ', ',
            'kode_unik_tiket:', OLD.kode_unik_tiket
        ),
        CONCAT(
            'id_pembeli:', NEW.id_pembeli, ', ',
            'id_pengguna:', NEW.id_pengguna, ', ',
            'id_tiket:', NEW.id_tiket, ', ',
            'tanggal_pembelian:', NEW.tanggal_pembelian, ', ',
            'jumlah_tiket:', NEW.jumlah_tiket, ', ',
            'total_harga:', NEW.total_harga, ', ',
            'kode_unik_tiket:', NEW.kode_unik_tiket
        ),
        NOW(),
        'SYSTEM'
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `history_delete_pembelian` AFTER DELETE ON `pembelian` FOR EACH ROW BEGIN
    INSERT INTO history (
        nama_table,
        aksi,
        data_lama,
        data_baru,
        waktu_aksi,
        pengguna
    )
    VALUES (
        'pembelian',
        'DELETE',
        CONCAT(
            'id_pembeli:', OLD.id_pembeli, ', ',
            'id_pengguna:', OLD.id_pengguna, ', ',
            'id_tiket:', OLD.id_tiket, ', ',
            'jumlah_tiket:', OLD.jumlah_tiket, ', ',
            'total_harga:', OLD.total_harga, ', ',
            'kode_unik_tiket:', OLD.kode_unik_tiket
        ),
        NULL,  -- Tidak ada data baru saat delete
        NOW(),
        'SYSTEM'
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `history_insert_pembelian` AFTER INSERT ON `pembelian` FOR EACH ROW BEGIN
    INSERT INTO history (
        nama_table,
        aksi,
        data_lama,
        data_baru,
        waktu_aksi,
        pengguna
    )
    VALUES (
        'pembelian',
        'INSERT',
        NULL,  -- Tidak ada data lama saat insert
        CONCAT(
            'id_pembeli:', NEW.id_pembeli, ', ',
            'id_pengguna:', NEW.id_pengguna, ', ',
            'id_tiket:', NEW.id_tiket, ', ',
            'jumlah_tiket:', NEW.jumlah_tiket, ', ',
            'total_harga:', NEW.total_harga, ', ',
            'kode_unik_tiket:', NEW.kode_unik_tiket
        ),
        NOW(),
        'SYSTEM'
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `nama_lengkap` varchar(50) DEFAULT NULL,
  `email` varchar(20) DEFAULT NULL,
  `nomor_telepon` varchar(13) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `nama_lengkap`, `email`, `nomor_telepon`) VALUES
(1001, 'ahmad faisal', 'faisal@gmail.com', '081234567890'),
(1002, 'rhicy ija', 'rhicy@gmail.com', '085612345678'),
(1003, 'najwa', 'najwa@gmail.com', '087890123456'),
(1004, 'tria salsabilah', 'bila@gmail.com', '081345678901'),
(1005, 'faradilla rizki', 'fara@gmail.com', '085723456789'),
(1006, 'nadia shifa', 'nadia@gmail.com', '081987654321'),
(1007, 'hanin luhur', 'hanin@gmail.com', '087765432109'),
(1008, 'saripah', 'saripah@gmail.com', '085212345678'),
(1009, 'muhammad rizwan', 'rizwan@gmail.com', '081122334455'),
(1010, 'dimas nendi', 'dimas@gmail.com', '085899001122');

-- --------------------------------------------------------

--
-- Table structure for table `tiket`
--

CREATE TABLE `tiket` (
  `id_tiket` int(11) NOT NULL,
  `nama_tiket` varchar(50) DEFAULT NULL,
  `deskripsi` text,
  `harga` decimal(10,0) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL,
  `tanggal_berlaku` datetime DEFAULT CURRENT_TIMESTAMP,
  `tanggal_berakhir` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_atraksi` int(11) DEFAULT NULL,
  `id_event` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tiket`
--

INSERT INTO `tiket` (`id_tiket`, `nama_tiket`, `deskripsi`, `harga`, `stok`, `tanggal_berlaku`, `tanggal_berakhir`, `id_atraksi`, `id_event`) VALUES
(5001, 'Tiket Reguler Dufan', 'Akses ke semua wahana di Dunia Fantasi.', '275000', 100, '2025-05-20 00:00:00', '2025-12-31 00:00:00', 1, 2),
(5002, 'Tiket Sea World', 'Akses masuk ke Sea World Ancol.', '195000', 100, '2025-05-20 00:00:00', '2025-12-31 00:00:00', 2, 2),
(5003, 'Tiket Atlantis Water Adventures', 'Akses bermain di semua wahana air Atlantis.', '220000', 60, '2025-05-20 00:00:00', '2025-12-31 00:00:00', 3, 2),
(5004, 'Tiket Konser Musik Spesial', 'Tiket masuk untuk konser musik tanggal 28 Juni 2025.', '150000', 50, '2025-06-28 00:00:00', '2025-06-28 00:00:00', 1, 2),
(5005, 'Tiket Night at the Aquarium', 'Tiket acara khusus jelajah malam di Sea World.', '250000', 50, '2025-08-16 00:00:00', '2025-08-16 00:00:00', 2, 4),
(5006, 'Tiket Terusan Dufan + Sea World', 'Paket hemat masuk Dufan dan Sea World.', '450000', 80, '2025-05-20 00:00:00', '2025-12-31 00:00:00', 1, 2),
(5007, 'Tiket Faunaland Ancol', 'Akses masuk ke kebun binatang Faunaland.', '150000', 80, '2025-05-20 00:00:00', '2025-12-31 00:00:00', 7, 2),
(5008, 'Tiket Festival Layang-Layang (Harian)', 'Tiket masuk harian ke area Festival Layang-Layang.', '50000', 200, '2025-07-26 00:00:00', '2025-07-26 00:00:00', 5, 1),
(5009, 'Tiket Pertunjukan Lumba-Lumba VIP', 'Tempat duduk VIP untuk pertunjukan lumba-lumba.', '120000', 25, '2025-05-24 00:00:00', '2025-05-25 00:00:00', 2, 3),
(5010, 'Tiket Annual Pass Ancol', 'Akses tahunan ke sebagian besar atraksi di Ancol.', '1000000', 100, '2025-05-20 00:00:00', '2026-05-20 00:00:00', 1, 2);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_detail_pembelian`
-- (See below for the actual view)
--
CREATE TABLE `view_detail_pembelian` (
`id_pembeli` int(11)
,`nama_lengkap` varchar(50)
,`email` varchar(20)
,`nomor_telepon` varchar(13)
,`nama_tiket` varchar(50)
,`harga_tiket` decimal(10,0)
,`nama_atraksi` varchar(50)
,`jumlah_tiket` int(11)
,`total_harga` decimal(10,0)
,`tanggal_pembelian` timestamp
,`kode_unik_tiket` varchar(25)
);

-- --------------------------------------------------------

--
-- Structure for view `view_detail_pembelian`
--
DROP TABLE IF EXISTS `view_detail_pembelian`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_detail_pembelian`  AS  (select `pembelian`.`id_pembeli` AS `id_pembeli`,`pengguna`.`nama_lengkap` AS `nama_lengkap`,`pengguna`.`email` AS `email`,`pengguna`.`nomor_telepon` AS `nomor_telepon`,`tiket`.`nama_tiket` AS `nama_tiket`,`tiket`.`harga` AS `harga_tiket`,`atraksi`.`nama_atraksi` AS `nama_atraksi`,`pembelian`.`jumlah_tiket` AS `jumlah_tiket`,`pembelian`.`total_harga` AS `total_harga`,`pembelian`.`tanggal_pembelian` AS `tanggal_pembelian`,`pembelian`.`kode_unik_tiket` AS `kode_unik_tiket` from (((`pembelian` join `pengguna` on((`pembelian`.`id_pengguna` = `pengguna`.`id_pengguna`))) join `tiket` on((`pembelian`.`id_tiket` = `tiket`.`id_tiket`))) join `atraksi` on((`tiket`.`id_atraksi` = `atraksi`.`id_atraksi`)))) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `atraksi`
--
ALTER TABLE `atraksi`
  ADD PRIMARY KEY (`id_atraksi`);

--
-- Indexes for table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`id_event`);

--
-- Indexes for table `history`
--
ALTER TABLE `history`
  ADD PRIMARY KEY (`id_history`);

--
-- Indexes for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`id_pembeli`),
  ADD KEY `id_pengguna` (`id_pengguna`),
  ADD KEY `id_tiket` (`id_tiket`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`);

--
-- Indexes for table `tiket`
--
ALTER TABLE `tiket`
  ADD PRIMARY KEY (`id_tiket`),
  ADD KEY `id_atraksi` (`id_atraksi`),
  ADD KEY `id_event` (`id_event`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `atraksi`
--
ALTER TABLE `atraksi`
  MODIFY `id_atraksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `event`
--
ALTER TABLE `event`
  MODIFY `id_event` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `history`
--
ALTER TABLE `history`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pembelian`
--
ALTER TABLE `pembelian`
  MODIFY `id_pembeli` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4012;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1011;

--
-- AUTO_INCREMENT for table `tiket`
--
ALTER TABLE `tiket`
  MODIFY `id_tiket` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5011;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`),
  ADD CONSTRAINT `pembelian_ibfk_2` FOREIGN KEY (`id_tiket`) REFERENCES `tiket` (`id_tiket`);

--
-- Constraints for table `tiket`
--
ALTER TABLE `tiket`
  ADD CONSTRAINT `tiket_ibfk_1` FOREIGN KEY (`id_atraksi`) REFERENCES `atraksi` (`id_atraksi`),
  ADD CONSTRAINT `tiket_ibfk_2` FOREIGN KEY (`id_event`) REFERENCES `event` (`id_event`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
