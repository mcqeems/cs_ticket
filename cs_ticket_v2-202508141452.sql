-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: cs_ticket_v2
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Dukungan Teknis Jaringan','2025-08-14 04:26:07','2025-08-14 04:26:07'),(2,'Billing dan Keuangan','2025-08-14 04:26:07','2025-08-14 04:26:07'),(3,'Layanan Pelanggan Umum','2025-08-14 04:26:07','2025-08-14 04:26:07'),(4,'Aktivasi Produk','2025-08-14 04:26:07','2025-08-14 04:26:07'),(5,'Penjualan dan Pemasaran','2025-08-14 04:26:07','2025-08-14 04:26:07'),(6,'Instalasi dan Perawatan Lapangan','2025-08-14 04:26:07','2025-08-14 04:26:07'),(7,'Pengembangan Produk','2025-08-14 04:26:07','2025-08-14 04:26:07'),(8,'Penjaminan Kualitas (QA)','2025-08-14 04:26:07','2025-08-14 04:26:07'),(9,'Sumber Daya Manusia (HR)','2025-08-14 04:26:07','2025-08-14 04:26:07'),(10,'Hukum dan Kepatuhan','2025-08-14 04:26:07','2025-08-14 04:26:07');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `help_topics`
--

DROP TABLE IF EXISTS `help_topics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help_topics` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `topic_name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `topic_name` (`topic_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `help_topics`
--

LOCK TABLES `help_topics` WRITE;
/*!40000 ALTER TABLE `help_topics` DISABLE KEYS */;
INSERT INTO `help_topics` VALUES (1,'Koneksi Internet Lambat atau Terputus','2025-08-14 04:26:07','2025-08-14 04:26:07'),(2,'Masalah TV Kabel','2025-08-14 04:26:07','2025-08-14 04:26:07'),(3,'Pertanyaan Seputar Tagihan','2025-08-14 04:26:07','2025-08-14 04:26:07'),(4,'Konfirmasi Pembayaran','2025-08-14 04:26:07','2025-08-14 04:26:07'),(5,'Permintaan Upgrade Layanan','2025-08-14 04:26:07','2025-08-14 04:26:07'),(6,'Permintaan Downgrade Layanan','2025-08-14 04:26:07','2025-08-14 04:26:07'),(7,'Keluhan Layanan','2025-08-14 04:26:07','2025-08-14 04:26:07'),(8,'Cara Penggunaan Produk','2025-08-14 04:26:07','2025-08-14 04:26:07'),(9,'Laporan Gangguan Massal','2025-08-14 04:26:07','2025-08-14 04:26:07'),(10,'Lain-lain','2025-08-14 04:26:07','2025-08-14 04:26:07');
/*!40000 ALTER TABLE `help_topics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_base_articles`
--

DROP TABLE IF EXISTS `knowledge_base_articles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knowledge_base_articles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` enum('support','maintenance','faq') NOT NULL DEFAULT 'support',
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `author_id` bigint NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `author_id` (`author_id`),
  CONSTRAINT `knowledge_base_articles_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_base_articles`
--

LOCK TABLES `knowledge_base_articles` WRITE;
/*!40000 ALTER TABLE `knowledge_base_articles` DISABLE KEYS */;
INSERT INTO `knowledge_base_articles` VALUES (1,'faq','Cara Restart Modem dengan Benar','Langkah-langkah: 1. Cabut kabel power. 2. Tunggu 30 detik. 3. Colokkan kembali. 4. Tunggu hingga lampu indikator stabil.',4,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(2,'support','Mengatasi Masalah \"No Signal\" pada TV Kabel','Pastikan semua kabel terpasang dengan kencang. Jika masih bermasalah, coba lakukan scan ulang channel dari menu pengaturan TV Anda.',5,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(3,'faq','Bagaimana Cara Mengecek Kuota Internet Saya?','Anda dapat mengecek sisa kuota melalui aplikasi mobile kami di menu \"Status Layanan\" atau dengan menghubungi *123#.',6,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(4,'maintenance','Informasi Perbaikan Jaringan Area Ponorogo','Akan dilakukan perbaikan jaringan terjadwal pada tanggal 16 Agustus 2025 pukul 01:00 - 04:00 WIB. Mohon maaf atas ketidaknyamanannya.',2,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(5,'faq','Di Mana Saya Bisa Melihat Rincian Tagihan?','Rincian tagihan dikirimkan setiap tanggal 5 ke email terdaftar. Anda juga bisa melihatnya di aplikasi mobile kami.',7,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(6,'support','Lupa Password Akun','Gunakan fitur \"Lupa Password\" di halaman login. Tautan untuk reset password akan dikirimkan ke email Anda.',4,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(7,'faq','Metode Pembayaran yang Diterima','Kami menerima pembayaran melalui transfer bank, kartu kredit, dan gerai retail yang bekerja sama.',3,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(8,'support','Cara Mengajukan Permintaan Upgrade Paket','Permintaan upgrade dapat dilakukan melalui menu \"Upgrade Paket\" di aplikasi mobile atau dengan menghubungi customer service kami.',5,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(9,'maintenance','Pemberitahuan Gangguan Umum','Saat ini sedang terjadi gangguan umum pada layanan internet di beberapa wilayah. Tim kami sedang bekerja untuk menanganinya secepat mungkin.',2,'2025-08-14 04:26:07','2025-08-14 04:26:07'),(10,'faq','Jam Operasional Layanan Pelanggan','Layanan pelanggan kami siap melayani Anda 24 jam setiap hari melalui telepon dan live chat.',6,'2025-08-14 04:26:07','2025-08-14 04:26:07');
/*!40000 ALTER TABLE `knowledge_base_articles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_messages`
--

DROP TABLE IF EXISTS `ticket_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_messages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL,
  `sender_id` bigint NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `sender_id` (`sender_id`),
  CONSTRAINT `ticket_messages_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ticket_messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_messages`
--

LOCK TABLES `ticket_messages` WRITE;
/*!40000 ALTER TABLE `ticket_messages` DISABLE KEYS */;
INSERT INTO `ticket_messages` VALUES (1,1,8,'Halo, saya sudah bayar tagihan untuk bulan ini. Mohon dicek.','2025-08-10 04:20:00'),(2,1,4,'Baik Bapak Ahmad, kami cek sebentar.','2025-08-10 04:22:00'),(3,1,4,'Sudah kami verifikasi, pembayaran berhasil. Terima kasih.','2025-08-10 04:34:00'),(4,2,9,'Koneksi saya lambat sekali, padahal paket saya yang paling tinggi.','2025-08-13 08:00:00'),(5,2,5,'Selamat sore Ibu Bella. Mohon maaf atas kendalanya. Boleh informasikan nomor pelanggan Anda?','2025-08-13 08:02:00'),(6,2,9,'Nomor pelanggan saya 123456789.','2025-08-13 08:05:00'),(7,2,5,'Terima kasih. Kami sedang melakukan pengecekan dari sistem kami. Mohon ditunggu.','2025-08-13 08:10:00'),(8,3,10,'Pagi, channel HBO dan beberapa channel film lainnya hilang. Hanya layar hitam.','2025-08-14 01:30:00'),(9,4,11,'Bagaimana cara upgrade paket internet saya ke yang lebih cepat?','2025-08-11 02:00:00'),(10,4,6,'Bapak bisa melakukannya melalui aplikasi mobile kami di menu \"Upgrade Paket\". Prosesnya instan dan akan langsung aktif.','2025-08-11 02:05:00'),(11,4,11,'Oh begitu, baik. Terima kasih infonya.','2025-08-11 02:14:00'),(12,5,12,'Halo, kenapa tagihan saya bulan ini lebih mahal dari biasanya ya? Padahal saya tidak ada penambahan layanan.','2025-08-14 03:05:00'),(13,6,13,'Saya mau komplain, kemarin teknisi yang datang ke rumah saya kurang ramah.','2025-08-14 02:45:00'),(14,6,7,'Baik Bapak Fajar, terima kasih atas masukannya dan mohon maaf atas pengalaman yang kurang menyenangkan. Akan kami tindak lanjuti ke tim terkait.','2025-08-14 02:50:00'),(15,7,14,'Tolong, internet saya mati total. Lampu modem merah terus.','2025-08-09 13:15:00'),(16,7,4,'Baik Ibu Gita. Setelah kami cek, ada gangguan di area Ibu. Tim kami sudah di lokasi untuk perbaikan. Estimasi selesai dalam 1 jam.','2025-08-09 13:20:00'),(17,7,14,'Oke, saya tunggu.','2025-08-09 13:21:00'),(18,7,4,'Ibu Gita, perbaikan sudah selesai. Silakan dicoba kembali koneksinya.','2025-08-09 13:58:00'),(19,7,14,'Sudah bisa sekarang. Terima kasih banyak!','2025-08-09 13:59:00'),(20,8,15,'Saya ingin menurunkan paket internet saya ke yang lebih rendah mulai bulan depan. Bagaimana caranya?','2025-08-14 04:00:00'),(21,9,16,'Apakah ada promo untuk pelanggan lama?','2025-08-13 06:10:00'),(22,9,5,'Untuk saat ini belum ada Ibu Indah. Nanti jika ada promo baru, akan kami informasikan melalui email dan SMS.','2025-08-13 06:14:00'),(23,10,17,'Saya tidak bisa login ke aplikasi mobile, katanya password salah padahal sudah benar.','2025-08-14 02:00:00'),(24,10,6,'Baik Bapak Joko. Coba gunakan fitur \"Lupa Password\" untuk mereset kata sandi Anda. Tautan akan dikirim ke email.','2025-08-14 02:05:00'),(25,11,18,'Sepertinya saya tidak sengaja membayar tagihan dua kali bulan ini. Bagaimana solusinya?','2025-08-05 09:00:00'),(26,11,7,'Baik Ibu Kartika, kami cek datanya. Benar, ada pembayaran ganda. Kelebihan pembayaran akan kami masukkan sebagai deposit untuk tagihan bulan depan secara otomatis ya.','2025-08-05 09:18:00'),(27,11,18,'Oke, baik. Terima kasih.','2025-08-05 09:19:00'),(29,13,20,'Saya baru pasang layanan tadi siang, mohon segera diaktivasi.','2025-08-12 11:00:00'),(30,13,4,'Baik Bapak Muhammad, layanan Anda sudah kami aktifkan. Silakan restart modemnya. Selamat menikmati layanan kami.','2025-08-12 11:09:00'),(31,14,21,'Gambar di TV saya banyak semutnya, tidak jernih.','2025-08-14 01:40:00'),(32,14,5,'Baik Ibu Nina, coba pastikan kabel antena terpasang dengan baik. Jika masih sama, akan kami jadwalkan kunjungan teknisi besok pagi. Apakah Ibu bersedia?','2025-08-14 01:45:00'),(33,15,22,'Apakah saya bisa memindahkan perangkat ke alamat lain?','2025-08-14 04:05:00');
/*!40000 ALTER TABLE `ticket_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `subject` varchar(255) NOT NULL,
  `status` enum('open','in_progress','closed') NOT NULL DEFAULT 'open',
  `department_id` bigint NOT NULL,
  `client_id` bigint NOT NULL,
  `agent_id` bigint DEFAULT NULL,
  `topic_id` bigint NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `closed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `department_id` (`department_id`),
  KEY `client_id` (`client_id`),
  KEY `agent_id` (`agent_id`),
  KEY `topic_id` (`topic_id`),
  CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tickets_ibfk_3` FOREIGN KEY (`agent_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `tickets_ibfk_4` FOREIGN KEY (`topic_id`) REFERENCES `help_topics` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES (1,'Konfirmasi pembayaran tagihan','closed',2,8,4,4,'2025-08-10 04:20:00','2025-08-10 04:35:00','2025-08-10 04:35:00'),(2,'Internet sangat lambat','in_progress',1,9,5,1,'2025-08-13 08:00:00','2025-08-13 08:10:00',NULL),(3,'Channel HBO tidak ada gambarnya','open',1,10,NULL,2,'2025-08-14 01:30:00','2025-08-14 04:26:07',NULL),(4,'Mau tanya cara upgrade layanan','closed',4,11,6,5,'2025-08-11 02:00:00','2025-08-11 02:15:00','2025-08-11 02:15:00'),(5,'Tagihan bulan ini sepertinya salah','open',2,12,NULL,3,'2025-08-14 03:05:00','2025-08-14 04:26:07',NULL),(6,'Keluhan mengenai teknisi','in_progress',3,13,7,7,'2025-08-14 02:45:00','2025-08-14 02:50:00',NULL),(7,'Internet mati total','closed',1,14,4,1,'2025-08-09 13:15:00','2025-08-09 14:00:00','2025-08-09 14:00:00'),(8,'Akun tidak bisa masuk ke siakad','open',4,15,NULL,6,'2025-08-14 04:00:00','2025-08-14 04:26:07',NULL),(9,'Akun email not found','closed',3,16,5,10,'2025-08-13 06:10:00','2025-08-13 06:15:00','2025-08-13 06:15:00'),(10,'Tidak bisa login ke aplikasi','in_progress',1,17,6,8,'2025-08-14 02:00:00','2025-08-14 02:05:00',NULL),(11,'Pembayaran Ganda','closed',2,18,7,4,'2025-08-05 09:00:00','2025-08-05 09:20:00','2025-08-05 09:20:00'),(13,'Request Aktivasi','closed',4,20,4,5,'2025-08-12 11:00:00','2025-08-12 11:10:00','2025-08-12 11:10:00'),(14,'TV tidak jernih','in_progress',1,21,5,2,'2025-08-14 01:40:00','2025-08-14 01:45:00',NULL),(15,'Pertanyaan','open',3,22,NULL,10,'2025-08-14 04:05:00','2025-08-14 04:26:50',NULL);
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `role` enum('client','support','admin','super_admin') NOT NULL DEFAULT 'client',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `gender` enum('male','female') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin Utama','superadmin@sistem.com','$2y$10$...','08110000001','super_admin','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(2,'Manajer IT','manager.it@sistem.com','$2y$10$...','08110000002','admin','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(3,'Manajer Keuangan','manager.finance@sistem.com','$2y$10$...','08110000003','admin','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(4,'Budi Santoso','budi.support@sistem.com','$2y$10$...','08121000001','support','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(5,'Dewi Anggraini','dewi.support@sistem.com','$2y$10$...','08121000002','support','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(6,'Eko Prasetyo','eko.support@sistem.com','$2y$10$...','08121000003','support','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(7,'Fitriani','fitri.support@sistem.com','$2y$10$...','08121000004','support','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(8,'Ahmad Zulkifli','ahmad.z@email.com','$2y$10$...','08561111001','client','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(9,'Bella Permata','bella.p@email.com','$2y$10$...','08561111002','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(10,'Citra Lestari','citra.l@email.com','$2y$10$...','08561111003','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(11,'Doni Firmansyah','doni.f@email.com','$2y$10$...','08561111004','client','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(12,'Elisa Putri','elisa.p@email.com','$2y$10$...','08561111005','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(13,'Fajar Nugroho','fajar.n@email.com','$2y$10$...','08561111006','client','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(14,'Gita Savitri','gita.s@email.com','$2y$10$...','08561111007','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(15,'Hendra Wijaya','hendra.w@email.com','$2y$10$...','08561111008','client','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(16,'Indah Sari','indah.s@email.com','$2y$10$...','08561111009','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(17,'Joko Susilo','joko.s@email.com','$2y$10$...','08561111010','client','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(18,'Kartika Dewi','kartika.d@email.com','$2y$10$...','08561111011','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(19,'Lina Marlina','lina.m@email.com','$2y$10$...','08561111012','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(20,'Muhammad Rizky','rizky.m@email.com','$2y$10$...','08561111013','client','2025-08-14 04:26:07','2025-08-14 04:26:07','male'),(21,'Nina Wati','nina.w@email.com','$2y$10$...','08561111014','client','2025-08-14 04:26:07','2025-08-14 04:26:07','female'),(22,'Oscar Mahendra','oscar.m@email.com','$2y$10$...','08561111015','client','2025-08-14 04:26:07','2025-08-14 04:26:07','male');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'cs_ticket_v2'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-14 14:52:40
