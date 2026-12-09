-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Des 2026 pada 19.02
-- Versi server: 8.0.40-0ubuntu0.22.04.1
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `eventpartner`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `action` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint UNSIGNED DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `subject_type`, `subject_id`, `description`, `metadata`, `ip_address`, `created_at`, `updated_at`) VALUES
(1, 7, 'auth.login', NULL, NULL, 'Demo Sponsor (sponsor) masuk ke sistem.', '[]', '127.0.0.1', '2026-12-06 10:58:45', '2026-12-06 10:58:45'),
(2, 7, 'auth.logout', NULL, NULL, 'Demo Sponsor keluar dari sistem.', '[]', '127.0.0.1', '2026-12-06 10:59:16', '2026-12-06 10:59:16'),
(3, 6, 'auth.login', NULL, NULL, 'Demo Organizer (organizer) masuk ke sistem.', '[]', '127.0.0.1', '2026-12-06 11:00:10', '2026-12-06 11:00:10'),
(4, 6, 'auth.logout', NULL, NULL, 'Demo Organizer keluar dari sistem.', '[]', '127.0.0.1', '2026-12-06 11:01:34', '2026-12-06 11:01:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `agreements`
--

CREATE TABLE `agreements` (
  `id` bigint UNSIGNED NOT NULL,
  `agreement_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `submission_id` bigint UNSIGNED NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `package_id` bigint UNSIGNED NOT NULL,
  `organizer_id` bigint UNSIGNED NOT NULL,
  `sponsor_id` bigint UNSIGNED NOT NULL,
  `agreed_amount` decimal(15,2) NOT NULL,
  `agreement_date` date NOT NULL,
  `deliverables` json DEFAULT NULL,
  `payment_terms` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `cancellation_terms` text COLLATE utf8mb4_unicode_ci,
  `additional_notes` text COLLATE utf8mb4_unicode_ci,
  `status` enum('draft','sent_to_sponsor','revision_requested','signed','active','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `organizer_signatory_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organizer_signatory_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organizer_signature_data` longtext COLLATE utf8mb4_unicode_ci,
  `organizer_signed_at` timestamp NULL DEFAULT NULL,
  `sponsor_signatory_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sponsor_signatory_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sponsor_signature_data` longtext COLLATE utf8mb4_unicode_ci,
  `sponsor_signed_at` timestamp NULL DEFAULT NULL,
  `revision_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `agreements`
--

INSERT INTO `agreements` (`id`, `agreement_number`, `submission_id`, `event_id`, `package_id`, `organizer_id`, `sponsor_id`, `agreed_amount`, `agreement_date`, `deliverables`, `payment_terms`, `cancellation_terms`, `additional_notes`, `status`, `organizer_signatory_name`, `organizer_signatory_title`, `organizer_signature_data`, `organizer_signed_at`, `sponsor_signatory_name`, `sponsor_signatory_title`, `sponsor_signature_data`, `sponsor_signed_at`, `revision_notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'MOU-TC24-GTC-001', 1, 1, 1, 2, 4, 150000000.00, '2026-12-06', '[\"Mencantumkan logo PIHAK KEDUA pada seluruh materi promosi (Digital & Cetak) dengan ukuran Platinum.\", \"Menyediakan booth ukuran 6x6 meter di area utama pameran.\", \"Memberikan slot 30 menit presentasi pada main stage di hari kedua.\", \"Menyebutkan nama PIHAK KEDUA (Adlibs) oleh MC sebanyak 5 kali per hari.\"]', 'Tahap 1 (Down Payment 50%): Rp 75.000.000 selambatnya 3 hari kerja setelah MoU ditandatangani.\nTahap 2 (Pelunasan 50%): Rp 75.000.000 selambatnya 14 hari sebelum acara.', 'Apabila terjadi pembatalan oleh sepihak, maka pihak yang membatalkan dikenakan penalti sesuai ketentuan yang berlaku.', NULL, 'sent_to_sponsor', 'Andi Pratama', 'Partnership Manager', NULL, '2026-12-06 09:22:07', NULL, NULL, NULL, NULL, NULL, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(2, 'MOU-DEMO-2026-001', 2, 6, 9, 6, 7, 85000000.00, '2026-12-06', '[\"Booth pameran ukuran 4x4m di area lobby utama\", \"Logo pada seluruh materi promosi digital dan cetak\", \"Slot presentasi 15 menit di main stage\"]', 'DP 50% setelah MoU ditandatangani, pelunasan 50% H-14 sebelum acara.', 'Pembatalan sepihak dikenakan penalti sesuai ketentuan MoU.', NULL, 'sent_to_sponsor', 'Demo Organizer', 'Event Director', NULL, '2026-12-06 08:41:29', NULL, NULL, NULL, NULL, NULL, '2026-12-06 10:41:29', '2026-12-06 10:41:29', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `agreement_documents`
--

CREATE TABLE `agreement_documents` (
  `id` bigint UNSIGNED NOT NULL,
  `agreement_id` bigint UNSIGNED NOT NULL,
  `uploaded_by` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('eventpartner-cache-rganizer@eventpartner.test|127.0.0.1', 'i:1;', 1796580042),
('eventpartner-cache-rganizer@eventpartner.test|127.0.0.1:timer', 'i:1796580042;', 1796580042);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `events`
--

CREATE TABLE `events` (
  `id` bigint UNSIGNED NOT NULL,
  `organizer_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `time_range` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expected_audience` int UNSIGNED NOT NULL DEFAULT '0',
  `audience_stats` json DEFAULT NULL,
  `objectives` json DEFAULT NULL,
  `schedule` json DEFAULT NULL,
  `poster` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proposal_deck` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('draft','pending_review','published','closed','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `sponsorship_open` tinyint(1) NOT NULL DEFAULT '1',
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `views_count` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `events`
--

INSERT INTO `events` (`id`, `organizer_id`, `category_id`, `title`, `slug`, `short_description`, `description`, `start_date`, `end_date`, `time_range`, `location`, `city`, `expected_audience`, `audience_stats`, `objectives`, `schedule`, `poster`, `proposal_deck`, `status`, `sponsorship_open`, `is_featured`, `views_count`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 1, 'TechCon Indonesia 2024', 'techcon-indonesia-2024', 'Konferensi teknologi terbesar di Indonesia mengumpulkan 5000+ developer, founders, dan tech enthusiast.', 'TechCon Indonesia 2024 adalah konferensi teknologi tahunan terbesar di Asia Tenggara yang mengumpulkan ribuan pengembang, pendiri startup, investor, dan penggemar teknologi. Mengusung tema \"Masa Depan AI dan Keberlanjutan\", acara ini akan mengeksplorasi bagaimana teknologi mutakhir dapat memecahkan tantangan dunia nyata.\n\nSelama tiga hari, peserta akan disuguhkan dengan keynote session dari pemimpin industri global, workshop teknikal mendalam, pameran inovasi produk, dan kesempatan networking eksklusif.', '2027-01-10', '2027-01-12', '09:00 - 18:00 WIB', 'JCC, Jakarta Pusat', 'Jakarta', 5000, '[{\"color\": \"primary\", \"label\": \"Peserta Hadir\", \"value\": \"5000+\"}, {\"color\": \"secondary\", \"label\": \"Pembicara Ahli\", \"value\": \"50+\"}, {\"color\": \"tertiary\", \"label\": \"Startup Eksebisi\", \"value\": \"150+\"}, {\"color\": \"success\", \"label\": \"Profesional IT\", \"value\": \"80%\"}]', '[{\"title\": \"Networking Industri\", \"description\": \"Membangun ekosistem teknologi yang kuat dengan menghubungkan para pelaku industri.\"}, {\"title\": \"Transfer Pengetahuan\", \"description\": \"Membagikan insight terbaru seputar AI, Web3, dan keamanan siber.\"}]', '[{\"day\": \"Hari 1\", \"title\": \"Pembukaan & Keynote AI\", \"description\": \"Sesi pembukaan dan paparan tren AI global.\"}, {\"day\": \"Hari 2\", \"title\": \"Developer Workshop & Startup Pitch\", \"description\": \"Lebih dari 20 kelas teknikal paralel dan sesi pitching startup inovatif.\"}, {\"day\": \"Hari 3\", \"title\": \"Career Fair & Awarding Night\", \"description\": \"Pameran bursa kerja teknologi dan malam penganugerahan TechCon Awards.\"}]', 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=1200&q=80', NULL, 'published', 1, 1, 1, '2026-12-06 10:22:07', '2026-12-06 10:34:39', NULL),
(2, 3, 2, 'Digital Marketing Summit', 'digital-marketing-summit', 'Wadah bertemunya para digital marketer, agency, dan brand untuk membahas tren pemasaran 2025.', 'Digital Marketing Summit mempertemukan lebih dari 2.000 praktisi pemasaran digital, brand manager, dan agensi kreatif untuk membahas strategi pertumbuhan bisnis, AI dalam marketing, dan omnichannel engagement.', '2027-01-20', '2027-01-20', '08:30 - 17:00 WIB', 'Grand City Convention, Surabaya', 'Surabaya', 2000, '[{\"color\": \"primary\", \"label\": \"Marketer\", \"value\": \"2000+\"}, {\"color\": \"secondary\", \"label\": \"Pembicara\", \"value\": \"25+\"}, {\"color\": \"tertiary\", \"label\": \"Brand Partner\", \"value\": \"80+\"}, {\"color\": \"success\", \"label\": \"Decision Maker\", \"value\": \"75%\"}]', '[{\"title\": \"Brand Awareness\", \"description\": \"Meningkatkan eksposur brand di kalangan decision maker pemasaran.\"}, {\"title\": \"Lead Generation\", \"description\": \"Membuka peluang B2B partnership langsung di area summit.\"}]', '[{\"day\": \"Sesi Pagi\", \"title\": \"Future of Digital Growth\", \"description\": \"Keynote panel bersama CMO perusahaan nasional.\"}, {\"day\": \"Sesi Siang\", \"title\": \"Performance & Creative Lab\", \"description\": \"Diskusi mendalam mengenai AI content & conversion optimization.\"}]', 'https://images.unsplash.com/photo-1551818255-e6e10975bc17?auto=format&fit=crop&w=1200&q=80', NULL, 'published', 1, 1, 0, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(3, 2, 3, 'Startup Fest Asia', 'startup-fest-asia', 'Festival startup tahunan yang menghubungkan 500+ startup dengan VCs dan angel investors dari seluruh Asia.', 'Startup Fest Asia adalah perayaan ekosistem inovasi di Bali yang mempertemukan ratusan founder, venture capital, inkubator, dan korporasi untuk berkolaborasi dan berinvestasi.', '2027-02-04', '2027-02-06', '10:00 - 20:00 WITA', 'BICC, Nusa Dua, Bali', 'Bali', 3500, '[{\"color\": \"primary\", \"label\": \"Peserta\", \"value\": \"3500+\"}, {\"color\": \"secondary\", \"label\": \"Investor & VC\", \"value\": \"100+\"}, {\"color\": \"tertiary\", \"label\": \"Startup\", \"value\": \"500+\"}, {\"color\": \"success\", \"label\": \"Negara\", \"value\": \"15+\"}]', '[{\"title\": \"Ecosystem Connect\", \"description\": \"Menghubungkan korporasi sponsor dengan startup potensial.\"}, {\"title\": \"Global Exposure\", \"description\": \"Liputan media teknologi tingkat Asia Tenggara.\"}]', '[{\"day\": \"Hari 1\", \"title\": \"Opening & Investor Speed Dating\", \"description\": \"Sesi matchmaking startup dan investor.\"}, {\"day\": \"Hari 2\", \"title\": \"Pitch Battle Finals\", \"description\": \"Kompetisi pitching memperebutkan pendanaan awal.\"}]', 'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=1200&q=80', NULL, 'published', 1, 1, 0, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(4, 3, 4, 'National Hackathon 2025', 'national-hackathon-2025', 'Ajang kompetisi pemrograman 48 jam bagi talenta digital terbaik Indonesia.', 'Kompetisi inovasi teknologi 48 jam nonstop yang diikuti oleh 300 tim developer dan desainer produk dari berbagai universitas dan komunitas teknologi.', '2027-02-19', '2027-02-21', '08:00 - 21:00 WIB', 'Sabuga ITB, Bandung', 'Bandung', 1500, NULL, NULL, NULL, 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1200&q=80', NULL, 'published', 1, 0, 0, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(5, 2, 5, 'UI/UX & Product Design Bootcamp', 'ui-ux-product-design-bootcamp', 'Workshop intensif desain produk digital bersama praktisi senior startup unicorn.', 'Pelatihan intensif 2 hari mengenai design system, user research, dan prototyping interaktif untuk desainer produk dan product manager.', '2026-12-31', '2027-01-01', '09:00 - 16:30 WIB', 'Jogja Expo Center, Yogyakarta', 'Yogyakarta', 600, NULL, NULL, NULL, 'https://images.unsplash.com/photo-1531403009284-440f080d1e12?auto=format&fit=crop&w=1200&q=80', NULL, 'published', 1, 0, 0, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(6, 6, 1, 'Nusantara Innovation Summit 2026', 'nusantara-innovation-summit-2026', 'Forum kolaborasi teknologi dan bisnis yang mempertemukan 3000+ pemimpin industri.', 'Nusantara Innovation Summit 2026 menghadirkan sesi keynote, pameran produk digital, dan ruang networking B2B bagi sponsor dan pelaku industri.', '2027-01-15', '2027-01-16', '09:00 - 17:30 WIB', 'Balai Kartini, Jakarta Selatan', 'Jakarta', 3000, NULL, NULL, NULL, 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=1200&q=80', NULL, 'published', 1, 1, 0, '2026-12-06 10:41:29', '2026-12-06 10:41:29', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `event_categories`
--

CREATE TABLE `event_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'primary',
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `event_categories`
--

INSERT INTO `event_categories` (`id`, `name`, `slug`, `icon`, `color`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Konferensi', 'konferensi', 'solar:microphone-3-bold-duotone', 'primary', NULL, 1, '2026-12-06 10:22:06', '2026-12-06 10:22:06'),
(2, 'Seminar', 'seminar', 'solar:presentation-graph-bold-duotone', 'tertiary', NULL, 1, '2026-12-06 10:22:06', '2026-12-06 10:22:06'),
(3, 'Festival', 'festival', 'solar:confetti-bold-duotone', 'secondary', NULL, 1, '2026-12-06 10:22:06', '2026-12-06 10:22:06'),
(4, 'Kompetisi', 'kompetisi', 'solar:cup-star-bold-duotone', 'warning', NULL, 1, '2026-12-06 10:22:06', '2026-12-06 10:22:06'),
(5, 'Workshop', 'workshop', 'solar:laptop-minimalistic-bold-duotone', 'success', NULL, 1, '2026-12-06 10:22:06', '2026-12-06 10:22:06'),
(6, 'Pameran', 'pameran', 'solar:shop-2-bold-duotone', 'primary', NULL, 1, '2026-12-06 10:22:06', '2026-12-06 10:22:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_07_000001_create_profiles_tables', 1),
(5, '2026_12_07_000002_create_events_and_packages_tables', 1),
(6, '2026_12_07_000003_create_submissions_and_negotiations_tables', 1),
(7, '2026_12_07_000004_create_agreements_and_realizations_tables', 1),
(8, '2026_12_07_000005_create_notifications_and_logs_tables', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `negotiations`
--

CREATE TABLE `negotiations` (
  `id` bigint UNSIGNED NOT NULL,
  `submission_id` bigint UNSIGNED NOT NULL,
  `status` enum('open','deal_reached','closed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `current_offer_amount` decimal(15,2) DEFAULT NULL,
  `agreed_terms_summary` text COLLATE utf8mb4_unicode_ci,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `negotiations`
--

INSERT INTO `negotiations` (`id`, `submission_id`, `status`, `current_offer_amount`, `agreed_terms_summary`, `last_message_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'deal_reached', 150000000.00, 'Paket Platinum dengan eksklusivitas kategori Software Development dan 1 slot speaking session tambahan.', '2026-12-06 08:22:07', '2026-12-06 10:22:07', '2026-12-06 10:22:07'),
(2, 2, 'open', 85000000.00, NULL, '2026-12-06 09:41:29', '2026-12-06 10:41:29', '2026-12-06 10:41:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `negotiation_messages`
--

CREATE TABLE `negotiation_messages` (
  `id` bigint UNSIGNED NOT NULL,
  `negotiation_id` bigint UNSIGNED NOT NULL,
  `sender_id` bigint UNSIGNED DEFAULT NULL,
  `message_type` enum('text','offer','system') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `offer_amount` decimal(15,2) DEFAULT NULL,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_size` bigint UNSIGNED DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `negotiation_messages`
--

INSERT INTO `negotiation_messages` (`id`, `negotiation_id`, `sender_id`, `message_type`, `body`, `offer_amount`, `attachment_path`, `attachment_name`, `attachment_size`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 1, 4, 'text', 'Halo Tim TechAsia, kami dari PT GoTech Solutions sangat tertarik dengan paket Platinum Sponsor untuk TechCon 2024.', NULL, NULL, NULL, NULL, 1, '2026-12-04 10:22:07', '2026-12-06 10:22:07'),
(2, 1, 2, 'text', 'Halo Ibu Anita, terima kasih atas ketertarikannya! Kami telah mereview proposal dari GoTech. Untuk paket Platinum, kami menawarkan booth 6x6m di area utama.', NULL, NULL, NULL, NULL, 1, '2026-12-05 10:22:07', '2026-12-06 10:22:07'),
(3, 1, 4, 'text', 'Apakah kami bisa mendapatkan eksklusivitas untuk kategori Software Development?', NULL, NULL, NULL, NULL, 1, '2026-12-06 05:22:07', '2026-12-06 10:22:07'),
(4, 1, 2, 'offer', 'Tentu, kami mengunci kategori Software Development untuk GoTech pada nilai Rp 150.000.000 dengan tambahan 1 slot speaking session.', 150000000.00, NULL, NULL, NULL, 1, '2026-12-06 07:22:07', '2026-12-06 10:22:07'),
(5, 1, NULL, 'system', 'Kesepakatan awal telah dicapai. Draft MoU telah disiapkan untuk ditinjau dan ditandatangani.', NULL, NULL, NULL, NULL, 1, '2026-12-06 08:22:07', '2026-12-06 10:22:07'),
(6, 2, 7, 'text', 'Halo tim EventPartner Demo Organizer, kami tertarik berpartisipasi sebagai Gold Partner.', NULL, NULL, NULL, NULL, 1, '2026-12-06 10:41:29', '2026-12-06 10:41:29'),
(7, 2, 6, 'offer', 'Terima kasih! Slot Gold Partner masih tersedia pada nilai Rp 85.000.000 dengan lokasi booth di lobby utama.', 85000000.00, NULL, NULL, NULL, 0, '2026-12-06 10:41:29', '2026-12-06 10:41:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `organizer_profiles`
--

CREATE TABLE `organizer_profiles` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `organization_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `organization_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pic_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pic_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `description` text COLLATE utf8mb4_unicode_ci,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `organizer_profiles`
--

INSERT INTO `organizer_profiles` (`id`, `user_id`, `organization_name`, `organization_type`, `pic_name`, `pic_title`, `phone`, `website`, `city`, `address`, `description`, `logo`, `is_verified`, `created_at`, `updated_at`) VALUES
(1, 2, 'TechAsia Organizer', 'Event Organizer', 'Andi Pratama', 'Partnership Manager', '+62 812 8899 1122', 'https://techasia.id', 'Jakarta', 'Menara Sudirman Lt. 12, Jakarta Pusat', 'Penyelenggara konferensi dan eksebisi teknologi terkemuka di Asia Tenggara sejak 2018.', NULL, 1, '2026-12-06 10:22:06', '2026-12-06 10:22:06'),
(2, 3, 'Marketeers ID', 'Media & Event', 'Siti Rahmawati', 'Event Director', '+62 813 7766 5544', 'https://marketeers.id', 'Surabaya', 'Jl. Basuki Rahmat No. 88, Surabaya', 'Komunitas dan penyelenggara forum pemasaran digital terbesar di Indonesia.', NULL, 1, '2026-12-06 10:22:07', '2026-12-06 10:22:07'),
(3, 6, 'EventPartner Demo Organizer', 'Event Organizer', 'Demo Organizer', 'Event Director', '+62 812 2000 0002', 'https://eventpartner.test', 'Jakarta', 'Jl. Jend. Sudirman Kav. 52, Jakarta Selatan', 'Akun demo penyelenggara event untuk menguji alur manajemen event, paket sponsorship, negosiasi, MoU, dan realisasi.', NULL, 1, '2026-12-06 10:41:29', '2026-12-06 10:41:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `realization_documents`
--

CREATE TABLE `realization_documents` (
  `id` bigint UNSIGNED NOT NULL,
  `realization_id` bigint UNSIGNED NOT NULL,
  `uploaded_by` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('g63GEjMvgNK8TZwsD418ajKFJRxALIurEFjPsZEM', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIyS29KbDVsUk1MYTAxTkZ2MlZMOG1CMEhrVHJ4akpnOXVEbzM4b3c0IiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAiLCJyb3V0ZSI6ImhvbWUifX0=', 1796580094);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sponsorship_packages`
--

CREATE TABLE `sponsorship_packages` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `badge_label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tier_color` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'primary',
  `description` text COLLATE utf8mb4_unicode_ci,
  `amount` decimal(15,2) NOT NULL,
  `benefits` json NOT NULL,
  `quota` int UNSIGNED NOT NULL DEFAULT '1',
  `slots_filled` int UNSIGNED NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sponsorship_packages`
--

INSERT INTO `sponsorship_packages` (`id`, `event_id`, `name`, `badge_label`, `tier_color`, `description`, `amount`, `benefits`, `quota`, `slots_filled`, `is_active`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Platinum', 'Eksklusif Utama', 'primary', 'Visibilitas maksimal dan eksklusivitas branding sepanjang acara.', 150000000.00, '[\"Penyebutan nama brand sebagai \\\"Title Sponsor\\\"\", \"Booth ukuran 6x6 meter di area utama pameran\", \"Slot 30 menit presentasi pada main stage\", \"Logo pada seluruh materi promosi digital & cetak\", \"Adlibs oleh MC sebanyak 5 kali per hari\"]', 2, 1, 1, 1, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(2, 1, 'Gold', 'Populer', 'warning', 'Eksposur premium di area pameran dan materi publikasi.', 75000000.00, '[\"Booth ukuran 4x4 meter di area strategis\", \"Logo pada backdrop panggung & media sosial\", \"Slot 15 menit product demo di stage kedua\", \"Akses 10 tiket VIP untuk tim perusahaan\"]', 4, 1, 1, 2, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(3, 1, 'Silver', 'Standar', 'tertiary', 'Paket kolaborasi efisien untuk menjangkau audiens tech.', 35000000.00, '[\"Booth ukuran 2x2 meter di area eksebisi\", \"Logo pada website resmi & materi digital\", \"Akses 5 tiket VIP peserta\"]', 6, 2, 1, 3, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(4, 2, 'Main Partner', 'Utama', 'primary', 'Dominasi branding dan sesi panel eksklusif.', 90000000.00, '[\"Co-branding pada seluruh materi acara\", \"Booth 4x4m di lobby utama\", \"1 slot panelis di main stage\"]', 2, 0, 1, 1, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(5, 2, 'Supporting Partner', 'Hemat', 'secondary', 'Eksposur logo dan booth pameran.', 40000000.00, '[\"Booth 2x3m di area networking\", \"Logo pada LED panggung & media sosial\"]', 5, 1, 1, 2, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(6, 3, 'Platinum Partner', 'Hampir Penuh', 'primary', 'Title sponsor untuk panggung utama & investor lounge.', 200000000.00, '[\"Branding eksklusif di Investor Lounge\", \"Booth 6x6m di area utama\", \"Keynote speech 20 menit\"]', 2, 1, 1, 1, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(7, 4, 'Challenge Sponsor', 'Khusus Industri', 'secondary', 'Sponsor kategori tantangan khusus sesuai kebutuhan produk Anda.', 55000000.00, '[\"Menentukan topik/challenge kategori khusus\", \"Akses database CV talenta terbaik\", \"Booth rekrutmen selama 3 hari\"]', 3, 0, 1, 1, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(8, 5, 'Tools & Community Partner', 'Rekomendasi', 'tertiary', 'Cocok untuk brand SaaS, perangkat keras, dan platform edukasi.', 25000000.00, '[\"Demo produk 15 menit di sesi workshop\", \"Penempatan merchandise kit untuk seluruh peserta\"]', 4, 1, 1, 1, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(9, 6, 'Gold Partner', 'Populer', 'warning', 'Paket sponsorship strategis dengan booth utama dan eksposur panggung.', 85000000.00, '[\"Booth pameran ukuran 4x4m di area lobby utama\", \"Logo pada seluruh materi promosi digital dan cetak\", \"Slot presentasi 15 menit di main stage\"]', 3, 1, 1, 1, '2026-12-06 10:41:29', '2026-12-06 10:41:29', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sponsorship_realizations`
--

CREATE TABLE `sponsorship_realizations` (
  `id` bigint UNSIGNED NOT NULL,
  `agreement_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `progress_percentage` tinyint UNSIGNED NOT NULL DEFAULT '0',
  `status` enum('pending','in_progress','submitted_for_verification','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `due_date` date DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sponsorship_realizations`
--

INSERT INTO `sponsorship_realizations` (`id`, `agreement_id`, `title`, `description`, `progress_percentage`, `status`, `due_date`, `completed_at`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Penempatan Logo pada Media Digital & Website', 'Pemasangan logo GoTech Solutions sebagai Title Sponsor di website resmi dan media sosial.', 100, 'completed', '2026-12-16', '2026-12-06 10:22:07', 2, '2026-12-06 10:22:07', '2026-12-06 10:22:07'),
(2, 1, 'Persiapan Booth 6x6m Area Utama', 'Koordinasi desain booth dan kelistrikan di JCC Jakarta Pusat.', 45, 'in_progress', '2027-01-05', NULL, 2, '2026-12-06 10:22:07', '2026-12-06 10:22:07'),
(3, 2, 'Pemasangan Logo di Website & Materi Promosi', 'Logo PT Demo Mitra Nusantara ditampilkan pada website resmi acara.', 60, 'in_progress', '2026-12-21', NULL, 6, '2026-12-06 10:41:29', '2026-12-06 10:41:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sponsorship_submissions`
--

CREATE TABLE `sponsorship_submissions` (
  `id` bigint UNSIGNED NOT NULL,
  `reference_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `package_id` bigint UNSIGNED NOT NULL,
  `sponsor_id` bigint UNSIGNED NOT NULL,
  `company_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `industry` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pic_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pic_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pic_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pic_phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proposed_amount` decimal(15,2) DEFAULT NULL,
  `cooperation_goals` text COLLATE utf8mb4_unicode_ci,
  `special_requests` text COLLATE utf8mb4_unicode_ci,
  `status` enum('submitted','under_review','negotiating','accepted','rejected','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `review_notes` text COLLATE utf8mb4_unicode_ci,
  `reviewed_by` bigint UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sponsorship_submissions`
--

INSERT INTO `sponsorship_submissions` (`id`, `reference_code`, `event_id`, `package_id`, `sponsor_id`, `company_name`, `industry`, `pic_name`, `pic_title`, `pic_email`, `pic_phone`, `proposed_amount`, `cooperation_goals`, `special_requests`, `status`, `review_notes`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'SUB-TC24-001', 1, 1, 4, 'PT GoTech Solutions', 'Teknologi & Software Development', 'Anita Wijaya', 'Marketing Director', 'sponsor@gotech.id', '+62 811 9988 7766', 150000000.00, 'Meningkatkan brand awareness GoTech Cloud di komunitas developer Indonesia dan membuka rekrutmen talenta IT.', 'Eksklusivitas kategori Software Development pada tier Platinum.', 'negotiating', NULL, 2, '2026-12-04 10:22:07', '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(2, 'SUB-DEMO-001', 6, 9, 7, 'PT Demo Mitra Nusantara', 'Teknologi & Inovasi Digital', 'Demo Sponsor', 'Brand Partnership Lead', 'sponsor@eventpartner.test', '+62 813 3000 0003', 85000000.00, 'Memperkenalkan solusi digital perusahaan kepada pelaku industri nasional.', NULL, 'negotiating', NULL, 6, '2026-12-05 10:41:29', '2026-12-06 10:41:29', '2026-12-06 10:41:29', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sponsor_profiles`
--

CREATE TABLE `sponsor_profiles` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `company_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `industry` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pic_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pic_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `description` text COLLATE utf8mb4_unicode_ci,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `annual_budget_min` decimal(15,2) DEFAULT NULL,
  `annual_budget_max` decimal(15,2) DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sponsor_profiles`
--

INSERT INTO `sponsor_profiles` (`id`, `user_id`, `company_name`, `industry`, `pic_name`, `pic_title`, `phone`, `website`, `city`, `address`, `description`, `logo`, `annual_budget_min`, `annual_budget_max`, `is_verified`, `created_at`, `updated_at`) VALUES
(1, 4, 'PT GoTech Solutions', 'Teknologi & Software Development', 'Anita Wijaya', 'Marketing Director', '+62 811 9988 7766', 'https://gotech.id', 'Jakarta', 'SCBD Lot 14, Jakarta Selatan', 'Perusahaan teknologi penyedia solusi cloud enterprise dan pengembangan perangkat lunak.', NULL, 100000000.00, 750000000.00, 1, '2026-12-06 10:22:07', '2026-12-06 10:22:07'),
(2, 7, 'PT Demo Mitra Nusantara', 'Teknologi & Inovasi Digital', 'Demo Sponsor', 'Brand Partnership Lead', '+62 813 3000 0003', 'https://mitranusantara.test', 'Jakarta', 'Menara Karya Lt. 10, Jakarta Selatan', 'Akun demo perusahaan sponsor untuk menguji eksplorasi event, pengajuan proposal, negosiasi, dan MoU.', NULL, 50000000.00, 500000000.00, 1, '2026-12-06 10:41:29', '2026-12-06 10:41:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `submission_documents`
--

CREATE TABLE `submission_documents` (
  `id` bigint UNSIGNED NOT NULL,
  `submission_id` bigint UNSIGNED NOT NULL,
  `uploaded_by` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'proposal',
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `system_settings`
--

CREATE TABLE `system_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `system_settings`
--

INSERT INTO `system_settings` (`id`, `key`, `value`, `group`, `created_at`, `updated_at`) VALUES
(1, 'platform_name', 'EVENTPARTNER', 'general', '2026-12-06 10:22:05', '2026-12-06 10:22:05'),
(2, 'contact_email', 'halo@eventpartner.id', 'contact', '2026-12-06 10:22:05', '2026-12-06 10:22:05'),
(3, 'contact_phone', '+62 811 2345 6789', 'contact', '2026-12-06 10:22:05', '2026-12-06 10:22:05'),
(4, 'contact_address', 'Jl. Teknologi No. 123, Jakarta Selatan, 12345, Indonesia', 'contact', '2026-12-06 10:22:05', '2026-12-06 10:22:05'),
(5, 'require_event_approval', '0', 'workflow', '2026-12-06 10:22:05', '2026-12-06 10:22:05');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','organizer','sponsor') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sponsor',
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `phone`, `avatar`, `is_active`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Administrator EVENTPARTNER', 'admin@eventpartner.id', 'admin', '+62 811 2345 6789', NULL, 1, '2026-12-06 10:22:05', '$2y$12$fGHSMsSABXv24QeognHTp.CLvOCO6ok52A.StNJJtxZQckVwOu5se', NULL, '2026-12-06 10:22:06', '2026-12-06 10:22:06', NULL),
(2, 'Andi Pratama', 'organizer@techasia.id', 'organizer', '+62 812 8899 1122', NULL, 1, '2026-12-06 10:22:06', '$2y$12$e3yGTkPsn4W6ONHDTu94wOol8oBRh4VpGe6PSG9KScTlAkVKCA1Jy', NULL, '2026-12-06 10:22:06', '2026-12-06 10:22:06', NULL),
(3, 'Siti Rahmawati', 'organizer@marketeers.id', 'organizer', '+62 813 7766 5544', NULL, 1, '2026-12-06 10:22:06', '$2y$12$RmX.f9sgYTsO9hTBXawLgOxLJ5rXaZvwXHRHgAd7BLhPL0DsKujTi', NULL, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(4, 'Anita Wijaya', 'sponsor@gotech.id', 'sponsor', '+62 811 9988 7766', NULL, 1, '2026-12-06 10:22:07', '$2y$12$SPwgSomWFvxKd7roQH/YG.BSpN3Erx./c4JVnS44cxNQsKXCpblFa', NULL, '2026-12-06 10:22:07', '2026-12-06 10:22:07', NULL),
(5, 'Demo Admin EVENTPARTNER', 'admin@eventpartner.test', 'admin', '+62 811 1000 0001', NULL, 1, '2026-12-06 10:41:28', '$2y$12$Y4R30fJbHlQ7/.35uU.h9.xoXNQLDEhVdkBZRxvdim62pOz6920Hi', NULL, '2026-12-06 10:41:28', '2026-12-06 10:41:28', NULL),
(6, 'Demo Organizer', 'organizer@eventpartner.test', 'organizer', '+62 812 2000 0002', NULL, 1, '2026-12-06 10:41:28', '$2y$12$1POu0hC19u9tjWLjNERze.p6Cah7m7yLa6KWY5dGEO5088bX2.Xc6', NULL, '2026-12-06 10:41:29', '2026-12-06 10:41:29', NULL),
(7, 'Demo Sponsor', 'sponsor@eventpartner.test', 'sponsor', '+62 813 3000 0003', NULL, 1, '2026-12-06 10:41:29', '$2y$12$pAIx6R6yAfhEOe8toValnuGZDeAzPJjqkeUpABFG1uBFfsCDciEF6', NULL, '2026-12-06 10:41:29', '2026-12-06 10:41:29', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`),
  ADD KEY `activity_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`),
  ADD KEY `activity_logs_action_index` (`action`);

--
-- Indeks untuk tabel `agreements`
--
ALTER TABLE `agreements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `agreements_agreement_number_unique` (`agreement_number`),
  ADD UNIQUE KEY `agreements_submission_id_unique` (`submission_id`),
  ADD KEY `agreements_event_id_foreign` (`event_id`),
  ADD KEY `agreements_package_id_foreign` (`package_id`),
  ADD KEY `agreements_organizer_id_status_index` (`organizer_id`,`status`),
  ADD KEY `agreements_sponsor_id_status_index` (`sponsor_id`,`status`),
  ADD KEY `agreements_status_index` (`status`);

--
-- Indeks untuk tabel `agreement_documents`
--
ALTER TABLE `agreement_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agreement_documents_agreement_id_foreign` (`agreement_id`),
  ADD KEY `agreement_documents_uploaded_by_foreign` (`uploaded_by`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `events_slug_unique` (`slug`),
  ADD KEY `events_organizer_id_foreign` (`organizer_id`),
  ADD KEY `events_category_id_foreign` (`category_id`),
  ADD KEY `events_start_date_index` (`start_date`),
  ADD KEY `events_city_index` (`city`),
  ADD KEY `events_status_index` (`status`),
  ADD KEY `events_sponsorship_open_index` (`sponsorship_open`),
  ADD KEY `events_is_featured_index` (`is_featured`);

--
-- Indeks untuk tabel `event_categories`
--
ALTER TABLE `event_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_categories_slug_unique` (`slug`),
  ADD KEY `event_categories_is_active_index` (`is_active`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `negotiations`
--
ALTER TABLE `negotiations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `negotiations_submission_id_unique` (`submission_id`),
  ADD KEY `negotiations_status_index` (`status`),
  ADD KEY `negotiations_last_message_at_index` (`last_message_at`);

--
-- Indeks untuk tabel `negotiation_messages`
--
ALTER TABLE `negotiation_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `negotiation_messages_sender_id_foreign` (`sender_id`),
  ADD KEY `negotiation_messages_negotiation_id_created_at_index` (`negotiation_id`,`created_at`),
  ADD KEY `negotiation_messages_is_read_index` (`is_read`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indeks untuk tabel `organizer_profiles`
--
ALTER TABLE `organizer_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `organizer_profiles_user_id_unique` (`user_id`),
  ADD KEY `organizer_profiles_is_verified_index` (`is_verified`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `realization_documents`
--
ALTER TABLE `realization_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `realization_documents_realization_id_foreign` (`realization_id`),
  ADD KEY `realization_documents_uploaded_by_foreign` (`uploaded_by`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `sponsorship_packages`
--
ALTER TABLE `sponsorship_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sponsorship_packages_event_id_foreign` (`event_id`),
  ADD KEY `sponsorship_packages_is_active_index` (`is_active`);

--
-- Indeks untuk tabel `sponsorship_realizations`
--
ALTER TABLE `sponsorship_realizations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sponsorship_realizations_agreement_id_foreign` (`agreement_id`),
  ADD KEY `sponsorship_realizations_updated_by_foreign` (`updated_by`),
  ADD KEY `sponsorship_realizations_status_index` (`status`);

--
-- Indeks untuk tabel `sponsorship_submissions`
--
ALTER TABLE `sponsorship_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sponsorship_submissions_reference_code_unique` (`reference_code`),
  ADD KEY `sponsorship_submissions_package_id_foreign` (`package_id`),
  ADD KEY `sponsorship_submissions_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `sponsorship_submissions_event_id_status_index` (`event_id`,`status`),
  ADD KEY `sponsorship_submissions_sponsor_id_status_index` (`sponsor_id`,`status`),
  ADD KEY `sponsorship_submissions_status_index` (`status`);

--
-- Indeks untuk tabel `sponsor_profiles`
--
ALTER TABLE `sponsor_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sponsor_profiles_user_id_unique` (`user_id`),
  ADD KEY `sponsor_profiles_is_verified_index` (`is_verified`);

--
-- Indeks untuk tabel `submission_documents`
--
ALTER TABLE `submission_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `submission_documents_submission_id_foreign` (`submission_id`),
  ADD KEY `submission_documents_uploaded_by_foreign` (`uploaded_by`);

--
-- Indeks untuk tabel `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `system_settings_key_unique` (`key`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_index` (`role`),
  ADD KEY `users_is_active_index` (`is_active`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `agreements`
--
ALTER TABLE `agreements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `agreement_documents`
--
ALTER TABLE `agreement_documents`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `event_categories`
--
ALTER TABLE `event_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `negotiations`
--
ALTER TABLE `negotiations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `negotiation_messages`
--
ALTER TABLE `negotiation_messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `organizer_profiles`
--
ALTER TABLE `organizer_profiles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `realization_documents`
--
ALTER TABLE `realization_documents`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `sponsorship_packages`
--
ALTER TABLE `sponsorship_packages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `sponsorship_realizations`
--
ALTER TABLE `sponsorship_realizations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `sponsorship_submissions`
--
ALTER TABLE `sponsorship_submissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `sponsor_profiles`
--
ALTER TABLE `sponsor_profiles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `submission_documents`
--
ALTER TABLE `submission_documents`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `agreements`
--
ALTER TABLE `agreements`
  ADD CONSTRAINT `agreements_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agreements_organizer_id_foreign` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agreements_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `sponsorship_packages` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `agreements_sponsor_id_foreign` FOREIGN KEY (`sponsor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agreements_submission_id_foreign` FOREIGN KEY (`submission_id`) REFERENCES `sponsorship_submissions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `agreement_documents`
--
ALTER TABLE `agreement_documents`
  ADD CONSTRAINT `agreement_documents_agreement_id_foreign` FOREIGN KEY (`agreement_id`) REFERENCES `agreements` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `agreement_documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `event_categories` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `events_organizer_id_foreign` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `negotiations`
--
ALTER TABLE `negotiations`
  ADD CONSTRAINT `negotiations_submission_id_foreign` FOREIGN KEY (`submission_id`) REFERENCES `sponsorship_submissions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `negotiation_messages`
--
ALTER TABLE `negotiation_messages`
  ADD CONSTRAINT `negotiation_messages_negotiation_id_foreign` FOREIGN KEY (`negotiation_id`) REFERENCES `negotiations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `negotiation_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `organizer_profiles`
--
ALTER TABLE `organizer_profiles`
  ADD CONSTRAINT `organizer_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `realization_documents`
--
ALTER TABLE `realization_documents`
  ADD CONSTRAINT `realization_documents_realization_id_foreign` FOREIGN KEY (`realization_id`) REFERENCES `sponsorship_realizations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `realization_documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `sponsorship_packages`
--
ALTER TABLE `sponsorship_packages`
  ADD CONSTRAINT `sponsorship_packages_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `sponsorship_realizations`
--
ALTER TABLE `sponsorship_realizations`
  ADD CONSTRAINT `sponsorship_realizations_agreement_id_foreign` FOREIGN KEY (`agreement_id`) REFERENCES `agreements` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sponsorship_realizations_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `sponsorship_submissions`
--
ALTER TABLE `sponsorship_submissions`
  ADD CONSTRAINT `sponsorship_submissions_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sponsorship_submissions_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `sponsorship_packages` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `sponsorship_submissions_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sponsorship_submissions_sponsor_id_foreign` FOREIGN KEY (`sponsor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `sponsor_profiles`
--
ALTER TABLE `sponsor_profiles`
  ADD CONSTRAINT `sponsor_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `submission_documents`
--
ALTER TABLE `submission_documents`
  ADD CONSTRAINT `submission_documents_submission_id_foreign` FOREIGN KEY (`submission_id`) REFERENCES `sponsorship_submissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `submission_documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
