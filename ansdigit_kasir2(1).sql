CREATE TABLE `tb_kategori` (
  `id` int NOT NULL,
  `nama_kategori` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_kategori`
--

INSERT INTO `tb_kategori` (`id`, `nama_kategori`, `created_at`, `updated_at`) VALUES
(21, 'Mie Nyinyir Best Seller', '2024-06-04 23:16:26', '2024-06-04 23:16:26'),
(24, 'Topping', '2024-06-04 23:17:19', '2024-06-04 23:17:19'),
(25, 'Makanan', '2024-06-04 23:18:06', '2024-06-04 23:18:06'),
(26, 'Snack', '2024-06-04 23:18:34', '2024-06-04 23:18:34'),
(27, 'Minuman', '2024-06-04 23:19:26', '2024-06-04 23:19:26');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pembayaran`
--

CREATE TABLE `tb_pembayaran` (
  `id` int NOT NULL,
  `dibayar` int DEFAULT NULL,
  `kembalian` int DEFAULT NULL,
  `total` int DEFAULT NULL,
  `id_transaksi` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_pembayaran`
--

INSERT INTO `tb_pembayaran` (`id`, `dibayar`, `kembalian`, `total`, `id_transaksi`, `updated_at`, `created_at`) VALUES
(1, 20000, 0, 20000, 1, '2024-07-15 15:30:57', '2024-07-15 15:30:57'),
(2, 30000, 15000, 15000, 2, '2024-07-16 19:20:39', '2024-07-16 19:20:39');

-- --------------------------------------------------------

--
-- Table structure for table `tb_penerimaan`
--

CREATE TABLE `tb_penerimaan` (
  `id` int NOT NULL,
  `nilai` int DEFAULT NULL,
  `keterangan` varchar(500) DEFAULT NULL,
  `kode` varchar(20) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_penerimaan`
--

INSERT INTO `tb_penerimaan` (`id`, `nilai`, `keterangan`, `kode`, `status`, `created_at`, `updated_at`) VALUES
(1, 400000, 'Uang Kaget', '1', NULL, '2024-05-11 11:33:39', '2024-05-11 12:08:15'),
(2, 50000, 'telor', '1', NULL, '2024-06-10 14:31:22', '2024-06-10 14:31:22'),
(3, 10000, 'telur', '1', NULL, '2024-07-19 14:49:55', '2024-07-19 14:49:55');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pengeluaran`
--

CREATE TABLE `tb_pengeluaran` (
  `id` int NOT NULL,
  `nilai` int DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `kode` varchar(20) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_pengeluaran`
--

INSERT INTO `tb_pengeluaran` (`id`, `nilai`, `keterangan`, `kode`, `status`, `created_at`, `updated_at`) VALUES
(1, 50000, 'Beli gelas', '2', NULL, '2024-05-11 11:35:04', '2024-05-11 11:35:04');

-- --------------------------------------------------------

--
-- Table structure for table `tb_produk`
--

CREATE TABLE `tb_produk` (
  `id` int NOT NULL,
  `kode` varchar(20) DEFAULT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `id_kategori` int DEFAULT NULL,
  `harga_jual` bigint DEFAULT NULL,
  `harga_grosir` int DEFAULT NULL,
  `harga_beli` int DEFAULT NULL,
  `harga_shopee_food` int DEFAULT NULL,
  `harga_go_food` int DEFAULT NULL,
  `stok` int DEFAULT NULL,
  `satuan` varchar(20) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `gambar_mobile` varchar(200) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_produk`
--

INSERT INTO `tb_produk` (`id`, `kode`, `nama_barang`, `id_kategori`, `harga_jual`, `harga_grosir`, `harga_beli`, `harga_shopee_food`, `harga_go_food`, `stok`, `satuan`, `gambar`, `gambar_mobile`, `created_at`) VALUES
(11, '00054', 'Manja', 21, 12000, NULL, 6000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 07:58:00'),
(12, '00057', 'Sinis Level 1-5', 21, 12000, NULL, 6000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 08:00:00'),
(15, '000117', 'Sosis', 24, 3000, NULL, 2000, 0, 0, 993, NULL, NULL, NULL, '2024-06-08 08:10:00'),
(16, '000118', 'Scallop', 24, 3000, NULL, 2000, 0, 0, 999, NULL, NULL, NULL, '2024-06-08 08:10:00'),
(17, '000119', 'Telor', 24, 5000, NULL, 2500, 0, 0, 995, NULL, NULL, NULL, '2024-06-08 08:11:00'),
(18, '000120', 'Roti Canai', 26, 12000, NULL, 6000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 18:14:00'),
(19, '000121', 'PaoPao', 26, 12000, NULL, 5000, 0, 0, 993, NULL, NULL, NULL, '2024-06-08 08:14:00'),
(20, '000122', 'Sosis Goreng', 26, 13000, NULL, 6000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:36:00'),
(21, '000123', 'Samosa Ayam', 26, 13000, NULL, 10000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:38:00'),
(22, '000124', 'Ikan Gulung', 26, 13000, NULL, 7000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:42:00'),
(23, '000125', 'Chicke Burger', 26, 15000, NULL, 8000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:43:00'),
(25, '000127', 'Dimsum mix', 26, 15000, NULL, 7000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:46:00'),
(26, '000128', 'Dumpling Keju', 26, 15000, NULL, 7000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:47:00'),
(27, '000129', 'Nugget Ayam', 26, 10000, NULL, 5000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:49:00'),
(28, '000130', 'Kentang Goreng', 26, 10000, NULL, 6000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:52:00'),
(29, '000131', 'Banana Roll', 26, 10000, NULL, 5000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 13:53:00'),
(30, '000132', 'Geprek Mantan', 25, 25000, NULL, 15000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 18:09:00'),
(31, '000133', 'Chicken Katsu', 25, 25000, NULL, 15000, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 18:09:00'),
(32, '000134', 'Nasi Goreng Judes', 25, 17000, NULL, 7500, 0, 0, 1000, NULL, NULL, NULL, '2024-06-08 18:12:00'),
(37, '00085', 'Es Teh', 27, 5000, NULL, 2500, 0, 0, 1000, NULL, NULL, NULL, '2024-06-10 00:39:00'),
(38, '00091', 'Es Jeruk', 27, 5000, NULL, 2500, 0, 0, 998, NULL, NULL, NULL, '2024-06-10 00:39:00'),
(39, '00092', 'Es Milo', 27, 8000, NULL, 4000, 0, 0, 999, NULL, NULL, NULL, '2024-06-10 00:41:00'),
(40, '00093', 'Es Susu Vanila', 27, 8000, NULL, 4000, 0, 0, 999, NULL, NULL, NULL, '2024-06-10 00:42:00'),
(41, '00094', 'Es Good Day', 27, 8000, NULL, 4000, 0, 0, 996, NULL, NULL, NULL, '2024-06-10 00:42:00'),
(42, '00095', 'ExtraJoss Susu', 27, 7000, NULL, 3500, 0, 0, 999, NULL, NULL, NULL, '2024-06-10 00:43:00'),
(43, '00096', 'Pink Milk', 27, 10000, NULL, 5000, 0, 0, 999, NULL, NULL, NULL, '2024-06-10 00:46:00'),
(44, '00097', 'Choco King', 27, 10000, NULL, 5000, 0, 0, 999, NULL, NULL, NULL, '2024-06-10 00:47:00'),
(45, '00098', 'Taro King', 27, 10000, NULL, 5000, 0, 0, 996, NULL, 'http://adminkasir2.ansdigitalcorp.com/public/images/profile_pengguna_eJwGV.scaled_20240713_183649.jpg', NULL, '2024-07-14 18:46:00'),
(46, '00099', 'Grape King', 27, 10000, NULL, 5000, 0, 0, 997, NULL, 'http://adminkasir2.ansdigitalcorp.com/public/images/profile_pengguna_k4xTf.scaled_20240713_183649.jpg', NULL, '2024-07-14 18:37:00'),
(47, '00100', 'HappyMilk Chocolate', 27, 15000, NULL, 7000, 0, 0, 992, NULL, 'http://adminkasir2.ansdigitalcorp.com/public/images/profile_pengguna_c8QxU.scaled_IMG-20220710-WA0001.jpg', NULL, '2024-07-13 18:32:00'),
(48, '00101', 'HappyMilk Taro', 27, 15000, NULL, 7000, 0, 0, 998, NULL, 'http://adminkasir2.ansdigitalcorp.com/public/images/profile_pengguna_bedyN.scaled_20240713_183649.jpg', NULL, '2024-07-13 18:55:00'),
(49, '00102', 'HappyMilk Greentea', 27, 15000, NULL, 7000, 0, 0, 986, NULL, 'http://adminkasir2.ansdigitalcorp.com/public/images/profile_pengguna_m2NMb.scaled_20240713_183649.jpg', NULL, '2024-07-14 18:46:00');

-- --------------------------------------------------------

--
-- Table structure for table `tb_sub_detail_transaksi_pembelian`
--

CREATE TABLE `tb_sub_detail_transaksi_pembelian` (
  `id` int NOT NULL,
  `id_transaksi` int DEFAULT NULL,
  `id_sub_transaksi` int DEFAULT NULL,
  `id_barang` varchar(10) DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `diskon` int DEFAULT NULL,
  `status` int DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `id_transaksi_mobile` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_sub_detail_transaksi_pembelian`
--

INSERT INTO `tb_sub_detail_transaksi_pembelian` (`id`, `id_transaksi`, `id_sub_transaksi`, `id_barang`, `harga`, `diskon`, `status`, `qty`, `id_transaksi_mobile`, `created_at`, `updated_at`) VALUES
(1, 1, 4242421, '00098', 10000, NULL, 2, 1, 1, '2024-07-14 17:57:43', NULL),
(2, 1, 4747476, '00098', 10000, NULL, 2, 1, 1, '2024-07-14 18:41:54', NULL),
(3, 1, 4747476, '00107', 5000, NULL, 2, 1, 1, '2024-07-14 18:41:54', NULL),
(4, 1, 3333, '00098', 10000, NULL, 2, 1, 1, '2024-07-14 18:48:10', NULL),
(5, 1, 4848482, '00102', 15000, NULL, 2, 1, 1, '2024-07-15 15:16:49', NULL),
(6, 1, 4848482, '00098', 10000, NULL, 2, 1, 1, '2024-07-15 15:16:49', NULL),
(11, 1, 3737371, '00099', 10000, NULL, 2, 1, 1, '2024-07-15 15:30:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_sync`
--

CREATE TABLE `tb_sync` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_sync`
--

INSERT INTO `tb_sync` (`id`, `user_id`, `name`, `email`, `gender`, `created_at`, `updated_at`) VALUES
(7, 1, 'fitra@mbc.com', 'fitra@gmail.com', 'male', '2023-04-03 02:34:49', '2023-04-03 02:34:49'),
(8, 1, 'yoga', 'yoga@gmail.com', 'male', '2023-04-03 02:34:49', '2023-04-03 02:34:49');

-- --------------------------------------------------------

--
-- Table structure for table `tb_transaksi`
--

CREATE TABLE `tb_transaksi` (
  `id` int NOT NULL,
  `tgl_trans` datetime DEFAULT NULL,
  `kode` varchar(30) DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `debet` int DEFAULT NULL,
  `kredit` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `saldo` int DEFAULT NULL,
  `isLock` int DEFAULT NULL,
  `isClosing` int DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `bidang_id` int DEFAULT NULL,
  `status_bayar` int DEFAULT NULL,
  `id_penerimaan` int DEFAULT NULL,
  `id_pengeluaran` int DEFAULT NULL
) ;

--
-- Dumping data for table `tb_transaksi`
--

INSERT INTO `tb_transaksi` (`id`, `tgl_trans`, `kode`, `keterangan`, `jumlah`, `debet`, `kredit`, `user_id`, `saldo`, `isLock`, `isClosing`, `qty`, `created_at`, `updated_at`, `bidang_id`, `status_bayar`, `id_penerimaan`, `id_pengeluaran`) VALUES
(1, '2024-07-19 14:49:55', 'penerimaan', 'telur', 10000, 10000, 0, 1, 0, 0, 0, 0, '2024-07-19 14:49:55', '2024-07-19 14:49:55', NULL, 1, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tb_transaksi_pembelian`
--

CREATE TABLE `tb_transaksi_pembelian` (
  `id` int NOT NULL,
  `keterangan` varchar(100) DEFAULT NULL,
  `total` int DEFAULT NULL,
  `id_pembeli` int DEFAULT NULL,
  `status_bayar` int DEFAULT NULL COMMENT '1:tunai, 2: e-wallet',
  `updated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `tb_transaksi_pembelian`
--

INSERT INTO `tb_transaksi_pembelian` (`id`, `keterangan`, `total`, `id_pembeli`, `status_bayar`, `updated_at`, `created_at`) VALUES
(1, NULL, 20000, 1, 1, NULL, '2024-07-15 15:30:50'),
(2, NULL, 15000, 1, 1, NULL, '2024-07-16 19:20:28');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level` int DEFAULT NULL COMMENT '1=admin,2=kasir',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `level`, `created_at`, `updated_at`) VALUES
(1, 'Fitra', 'fitra@mbc.com', '2022-08-12 23:52:17', '$2y$10$pHiQNRL6ZGglwtIPSeU8qen.fejCvr/ysYLZLeK/hSpow/HY1uIZa', NULL, 1, '2022-08-12 23:52:17', '2022-08-12 23:52:17'),
(2, 'abi', 'abi@gmail.com', NULL, '$2y$10$nFyTi1uchREKkmooONosFOhx0t5kBaTVWu2Ot5yOzE3V8PMCbHVKK', NULL, 1, '2023-09-23 18:08:56', '2023-09-23 18:08:56'),
(3, 'kasir 1', 'kasir1@gmail.com', NULL, '$2y$10$K1PfCymirWFNP.KeDxGgvubYxgew8Y6kqZmmPJ8Nu/x.1n7hTKwIy', NULL, 2, '2023-09-23 20:58:33', '2023-09-23 20:58:33'),
(4, 'kasir 3', 'kasir2@gmail.com', NULL, '$2y$10$K1PfCymirWFNP.KeDxGgvubYxgew8Y6kqZmmPJ8Nu/x.1n7hTKwIy', NULL, 2, '2023-09-23 20:58:33', '2023-09-23 20:58:33');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_produk`
-- (See below for the actual view)
--
CREATE TABLE `v_produk` (
`id` int
,`kode` varchar(20)
,`nama_barang` varchar(100)
,`id_kategori` int
,`harga_jual` bigint
,`harga_grosir` int
,`harga_beli` int
,`stok` int
,`satuan` varchar(20)
,`created_at` datetime
,`nama_kategori` varchar(50)
,`gambar` varchar(255)
,`gambar_mobile` varchar(200)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_produk2`
-- (See below for the actual view)
--
CREATE TABLE `v_produk2` (
`id` int
,`kode` varchar(20)
,`nama_barang` varchar(100)
,`id_kategori` int
,`harga_jual` bigint
,`harga_grosir` int
,`harga_beli` int
,`stok` int
,`satuan` varchar(20)
,`created_at` datetime
,`nama_kategori` varchar(50)
,`gambar` varchar(255)
,`gambar_mobile` varchar(200)
,`harga_shopee_food` int
,`harga_go_food` int
);

-- --------------------------------------------------------

--
-- Structure for view `v_produk`
--
DROP TABLE IF EXISTS `v_produk`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_produk`  AS SELECT `tb_produk`.`id` AS `id`, `tb_produk`.`kode` AS `kode`, `tb_produk`.`nama_barang` AS `nama_barang`, `tb_produk`.`id_kategori` AS `id_kategori`, `tb_produk`.`harga_jual` AS `harga_jual`, `tb_produk`.`harga_grosir` AS `harga_grosir`, `tb_produk`.`harga_beli` AS `harga_beli`, `tb_produk`.`stok` AS `stok`, `tb_produk`.`satuan` AS `satuan`, `tb_produk`.`created_at` AS `created_at`, `tb_kategori`.`nama_kategori` AS `nama_kategori`, `tb_produk`.`gambar` AS `gambar`, `tb_produk`.`gambar_mobile` AS `gambar_mobile` FROM (`tb_produk` left join `tb_kategori` on((`tb_produk`.`id_kategori` = `tb_kategori`.`id`))) ;

-- --------------------------------------------------------

--
-- Structure for view `v_produk2`
--
DROP TABLE IF EXISTS `v_produk2`;

CREATE ALGORITHM=UNDEFINED DEFINER=`ansdigit`@`localhost` SQL SECURITY DEFINER VIEW `v_produk2`  AS SELECT `tb_produk`.`id` AS `id`, `tb_produk`.`kode` AS `kode`, `tb_produk`.`nama_barang` AS `nama_barang`, `tb_produk`.`id_kategori` AS `id_kategori`, `tb_produk`.`harga_jual` AS `harga_jual`, `tb_produk`.`harga_grosir` AS `harga_grosir`, `tb_produk`.`harga_beli` AS `harga_beli`, `tb_produk`.`stok` AS `stok`, `tb_produk`.`satuan` AS `satuan`, `tb_produk`.`created_at` AS `created_at`, `tb_kategori`.`nama_kategori` AS `nama_kategori`, `tb_produk`.`gambar` AS `gambar`, `tb_produk`.`gambar_mobile` AS `gambar_mobile`, `tb_produk`.`harga_shopee_food` AS `harga_shopee_food`, `tb_produk`.`harga_go_food` AS `harga_go_food` FROM (`tb_produk` left join `tb_kategori` on((`tb_produk`.`id_kategori` = `tb_kategori`.`id`))) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `tb_delivery`
--
ALTER TABLE `tb_delivery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_detail_transaksi_pembelian`
--
ALTER TABLE `tb_detail_transaksi_pembelian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_jam_kerja`
--
ALTER TABLE `tb_jam_kerja`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_jurnal`
--
ALTER TABLE `tb_jurnal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_kategori`
--
ALTER TABLE `tb_kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_pembayaran`
--
ALTER TABLE `tb_pembayaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_penerimaan`
--
ALTER TABLE `tb_penerimaan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_pengeluaran`
--
ALTER TABLE `tb_pengeluaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_produk`
--
ALTER TABLE `tb_produk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_kategori_fk` (`id_kategori`);

--
-- Indexes for table `tb_sub_detail_transaksi_pembelian`
--
ALTER TABLE `tb_sub_detail_transaksi_pembelian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_sync`
--
ALTER TABLE `tb_sync`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_transaksi`
--
ALTER TABLE `tb_transaksi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_transaksi_pembelian`
--
ALTER TABLE `tb_transaksi_pembelian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log`
--
ALTER TABLE `log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=320;

--
-- AUTO_INCREMENT for table `tb_delivery`
--
ALTER TABLE `tb_delivery`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tb_detail_transaksi_pembelian`
--
ALTER TABLE `tb_detail_transaksi_pembelian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tb_jam_kerja`
--
ALTER TABLE `tb_jam_kerja`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_jurnal`
--
ALTER TABLE `tb_jurnal`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1445;

--
-- AUTO_INCREMENT for table `tb_kategori`
--
ALTER TABLE `tb_kategori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tb_pembayaran`
--
ALTER TABLE `tb_pembayaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tb_penerimaan`
--
ALTER TABLE `tb_penerimaan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tb_pengeluaran`
--
ALTER TABLE `tb_pengeluaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_produk`
--
ALTER TABLE `tb_produk`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `tb_sub_detail_transaksi_pembelian`
--
ALTER TABLE `tb_sub_detail_transaksi_pembelian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tb_transaksi`
--
ALTER TABLE `tb_transaksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_transaksi_pembelian`
--
ALTER TABLE `tb_transaksi_pembelian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
