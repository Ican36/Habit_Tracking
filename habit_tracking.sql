-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307:3307
-- Waktu pembuatan: 13 Nov 2025 pada 09.51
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
-- Database: `habit_tracking`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `habits`
--

CREATE TABLE `habits` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `habit_name` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `habits`
--

INSERT INTO `habits` (`id`, `user_id`, `habit_name`, `created_at`) VALUES
(1, 1, 'lari pagi dan sore', '2025-11-13 07:46:08'),
(2, 1, 'yoga sore', '2025-11-13 07:56:49'),
(4, 2, 'MAKAN PAGI', '2025-11-13 07:58:29'),
(5, 2, 'MAKAN SIANG', '2025-11-13 07:58:34'),
(6, 2, 'GURL DINNER', '2025-11-13 07:58:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `habit_logs`
--

CREATE TABLE `habit_logs` (
  `id` int(11) NOT NULL,
  `habit_id` int(11) NOT NULL,
  `log_date` date NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `habit_logs`
--

INSERT INTO `habit_logs` (`id`, `habit_id`, `log_date`, `status`, `created_at`) VALUES
(2, 6, '2025-11-13', 1, '2025-11-13 07:58:40'),
(4, 6, '2025-11-12', 1, '2025-11-13 08:15:52'),
(5, 6, '2025-11-11', 1, '2025-11-13 08:15:54'),
(6, 6, '2025-11-10', 1, '2025-11-13 08:15:54'),
(7, 6, '2025-11-09', 1, '2025-11-13 08:15:55'),
(8, 6, '2025-11-08', 1, '2025-11-13 08:15:56'),
(9, 6, '2025-11-07', 1, '2025-11-13 08:15:57'),
(16, 4, '2025-11-13', 1, '2025-11-13 08:17:46'),
(22, 4, '2025-11-07', 1, '2025-11-13 08:17:50'),
(23, 5, '2025-11-09', 1, '2025-11-13 08:47:15'),
(24, 5, '2025-11-10', 1, '2025-11-13 08:47:16'),
(25, 4, '2025-11-08', 1, '2025-11-13 08:47:32'),
(26, 4, '2025-11-09', 1, '2025-11-13 08:47:33'),
(27, 4, '2025-11-10', 1, '2025-11-13 08:47:34'),
(28, 4, '2025-11-11', 1, '2025-11-13 08:47:34'),
(29, 4, '2025-11-12', 1, '2025-11-13 08:47:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `habit_reminders`
--

CREATE TABLE `habit_reminders` (
  `id` int(11) NOT NULL,
  `habit_id` int(11) NOT NULL,
  `remind_time` time NOT NULL,
  `repeat_days` varchar(50) DEFAULT 'Mon,Tue,Wed,Thu,Fri,Sat,Sun',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `habit_reminders`
--

INSERT INTO `habit_reminders` (`id`, `habit_id`, `remind_time`, `repeat_days`, `created_at`) VALUES
(1, 4, '07:00:00', 'Mon,Tue,Wed,Thu,Fri,Sat,Sun', '2025-11-13 08:43:52');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'nanan', '$2y$10$Hrmc3D/WmZ1bUEw.cHqsMO/6GWC5Y6cQaKylUgVgtEm/WctDXV/LW', '2025-11-13 07:45:46'),
(2, 'LALA', '$2y$10$CcfaAqw5Q6BoN8YeYIs7Ju39V2BYZbxwCF.dQOcDnuBY13pt3KAn.', '2025-11-13 07:57:23');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `habits`
--
ALTER TABLE `habits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_habits_user` (`user_id`);

--
-- Indeks untuk tabel `habit_logs`
--
ALTER TABLE `habit_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_habit_date` (`habit_id`,`log_date`);

--
-- Indeks untuk tabel `habit_reminders`
--
ALTER TABLE `habit_reminders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `habit_id` (`habit_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `habits`
--
ALTER TABLE `habits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `habit_logs`
--
ALTER TABLE `habit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT untuk tabel `habit_reminders`
--
ALTER TABLE `habit_reminders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `habits`
--
ALTER TABLE `habits`
  ADD CONSTRAINT `fk_habits_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `habit_logs`
--
ALTER TABLE `habit_logs`
  ADD CONSTRAINT `fk_logs_habit` FOREIGN KEY (`habit_id`) REFERENCES `habits` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `habit_reminders`
--
ALTER TABLE `habit_reminders`
  ADD CONSTRAINT `habit_reminders_ibfk_1` FOREIGN KEY (`habit_id`) REFERENCES `habits` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
