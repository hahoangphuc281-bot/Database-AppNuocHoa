-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 21, 2026 at 10:04 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nuochoa`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `addresses_id` int(11) NOT NULL,
  `users_id` int(11) NOT NULL,
  `delivery_address` varchar(255) NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `status` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brand`
--

CREATE TABLE `brand` (
  `id` int(255) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Logo` varchar(255) NOT NULL,
  `Xuất xứ` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_vietnamese_ci;

--
-- Dumping data for table `brand`
--

INSERT INTO `brand` (`id`, `Name`, `Logo`, `Xuất xứ`) VALUES
(1, 'Chanel', 'https://upload.wikimedia.org/wikipedia/en/7/70/Chanel_logo-no_words.svg', 'Pháp'),
(2, 'Dior', 'https://upload.wikimedia.org/wikipedia/commons/a/a8/Dior_Logo.svg', 'Pháp'),
(3, 'Gucci', 'https://mondialbrand.com/wp-content/uploads/2024/03/gucci-logo_brandlogos.net_3dblq.png', 'Ý'),
(4, 'Versace', 'https://cdn.worldvectorlogo.com/logos/versace-medusa.svg', 'Ý'),
(5, 'Giorgio Armani', 'https://logolook.net/wp-content/uploads/2023/10/Giorgio-Armani-Logo.png', 'Ý');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` int(11) NOT NULL,
  `User_id` int(11) NOT NULL,
  `Product_id` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_vietnamese_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_vietnamese_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `Name`) VALUES
(1, 'Nam'),
(2, 'Nữ'),
(3, 'Cả Nam\\Nữ');

-- --------------------------------------------------------

--
-- Table structure for table `email_otps`
--

CREATE TABLE `email_otps` (
  `email` varchar(255) NOT NULL,
  `otp_code` varchar(6) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'Pending',
  `total_amount` decimal(15,0) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `vouchers_id` int(11) DEFAULT NULL,
  `address_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price_at_purchase` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `otp` varchar(10) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Description` text NOT NULL,
  `Original_Price` decimal(10,2) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Image` varchar(255) NOT NULL,
  `Brand_id` int(11) NOT NULL,
  `Category_id` int(11) NOT NULL,
  `Discount_percent` int(11) NOT NULL,
  `Active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_vietnamese_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `Name`, `Description`, `Original_Price`, `Quantity`, `Image`, `Brand_id`, `Category_id`, `Discount_percent`, `Active`) VALUES
(1, 'Nước Hoa Chanel Nam Bleu De', '- Nước hoa Chanel Bleu được ra mắt vào năm 2010 dưới bàn tay tài hoa của nhà điều chế Jacques Polge đã sáng tạo mùi thơm danh tiếng nhất của dòng nước hoa Chanel nam.\r\n\r\n- Chanel Bleu khởi đầu với hương thơm đầy đam mê của cam Bergamot và bưởi, hòa quyện cùng với hương tươi mát của lá bạc hà, mang đến sự mát lạnh đầy sảng khoái. Khi lớp hương đầu phai dần, nước hoa sẽ càng thêm cuốn hút hơn với mùi hương gợi cảm, ấm áp của hạt đấu khấu và gừng. Hồ tiêu quyện với hương thơm nhẹ nhàng của cỏ hương bài và hương hoa càng làm mùi hương trở nên ấm áp, dễ chịu. Mặc dù cũng gợi lên hương vị của biến và các hoạt động thể thao, nhưng Bleu de Chanel là sự kết hợp hoàn hảo từ những hương vị tốt nhất, phù hợp nhất, đẳng cấp hơn so với các dòng nước hoa thể thao trung bình trên thị trường hiện nay', 3000000.00, 93, 'https://product.hstatic.net/1000025647/product/bleu_de_chanel_edt_150ml_aa05e910eece486299be921d45ffed57_grande.png', 1, 1, 10, 1),
(2, 'Nước Hoa Gucci Bloom', '- Gucci Bloom là dòng nước hoa mới nhất của hang. Đây cũng là sản phẩm đầu tiên ra đời dưới tay giám đốc sáng tạo mới của Gucci, Alessandro Michele. Mùi hương nước hoa mới dự báo sẽ trở thành tượng đài tiếp theo của hãng thời trang này và cùng với những dòng sản phẩm chính như Guilty, nước hoa Gucci Bamboo, nước hoa Gucci Flora và Gucci by Gucci.\r\n\r\n- Với dòng nước hoa Gucci Bloom này, chúng ta có thể mong đợi để thưởng thức một mùi hương hoa khác biệt đầy biến hóa dưới bàn tay tài hoa của nhà thiết kế nước hoa Alberto Morrillas. Những loại hoa trắng như hoa nhài sambac tự nhiên và hoa huệ trắng được kết hợp với hương gỗ của rễ cây irit thơm và nốt hương mới của hoa kim ngân xứ Trung Hoa hoặc cây Rangoon creeper (sử quân tử) (Combretum indicum), một loại cây có hoa màu đỏ nguồn gốc từ Ấn Độ và có hương thơm độc đáo.', 1000000.00, 89, 'https://product.hstatic.net/1000025647/product/gucci-bloom-edp-30ml_1747893a03604084be84346e4bbe7785_1024x1024.png', 3, 2, 10, 1),
(3, 'Nước Hoa Dior Homme Intense', '- Nước Hoa Dior Homme Intense - cái tên đầy mê hoặc, ẩn chứa bản giao hưởng hương thơm dành riêng cho những quý ông lịch lãm và tinh tế. Làn hương này không chỉ là một mùi hương, mà còn là tuyên ngôn về phong cách, sự tự tin và đẳng cấp của phái mạnh.\r\n\r\nHương vị say đắm, khơi gợi mọi giác quan:\r\n\r\nMở đầu với nốt hương thanh mát của hoa oải hương và cây vông vang, Dior Homme Intense đánh thức mọi giác quan, khơi gợi sự tươi mới và đầy sức sống.\r\nNốt hương chủ đạo của hoa diên vĩ và quả lê mang đến sự ngọt ngào tinh tế, pha chút ấm áp, như một bản tình ca lãng mạn len lỏi vào trái tim người đàn ông.\r\nCuối cùng, cỏ vetiver và gỗ tuyết tùng Virginia tạo nên tầng hương sâu lắng, mạnh mẽ và đầy nam tính, như khẳng định bản lĩnh và sự tự tin của phái mạnh hiện đại.', 2000000.00, 98, 'https://product.hstatic.net/1000025647/product/dior_homme_intense_c5bcb2eb84da474dbb2a4774b82e449e_grande.png', 2, 3, 10, 1),
(4, 'Nước Hoa Nam Versace Eros', '- Nước hoa Versace Eros EDP bản nâng cấp của versace eros EDT cũ và phải nói em này rất thơm luôn, nếu ai đã thử EDT rồi thì ko nên bỏ qua bản EDP nhé. Với thiết kế màu xanh ngọc đầy ấn tượng, chai nước hoa mang đến sự tươi mát và gợi cảm. Hình dáng của chai nước hoa như một mê cung, như muốn nhấn mạnh lên sự bí ấn của nó.\r\n\r\n- Nước Hoa Versace Eros lấy nguồn cảm hứng từ vị thần tình yêu trong thần thoại Hy Lạp, Eros là vị thần Hy Lạp của tình yêu, là trung tâm của các hương thơm, là sự kết hợp và thể hiện của niềm đam mê vô tận và ham muốn mãnh liệt.', 2000000.00, 94, 'https://product.hstatic.net/1000025647/product/versace-eros-edp_3700ce360aed4c698663a8f95321447e_1024x1024.jpg', 4, 2, 20, 1),
(5, 'Giorgio Armani Acqua di Gio Profondo Parfum', 'Phiên Bản Parfum - Hương Thơm Được Nâng Tầm Đỉnh Cao\r\nRa mắt vào năm 2024, Profondo Parfum là đỉnh cao của sự tinh chế, nâng tầm dòng Profondo (Xanh Đậm) lên một cấp độ hoàn toàn mới với nồng độ Parfum cao cấp nhất. Nếu bạn yêu thích sự tươi mát của Acqua di Gio cổ điển nhưng khao khát một phiên bản mạnh mẽ - sâu sắc - quyến rũ hơn, đây chính là \"chiếc chìa khóa\" bạn đang tìm kiếm!\r\n\r\nKhám Phá Ba Tầng Hương \"Biển Sâu\" Độc Đáo\r\nHương Đầu - Hương Biển , Quýt Xanh: Cú chạm đầu tiên sảng khoái, bùng nổ, như làn sóng đại dương mát lạnh và vị quýt xanh tươi tỉnh\r\nHương Giữa - Hoa Mimosa: Sự xuất hiện bất ngờ của Mimosa tạo nên sự mềm mại, tinh tế và một chút ngọt ngào độc đáo, cân bằng độ mặn của biển cả.\r\nHương Cuối Sâu Lắng - Hoắc Hương - Nhựa Labdanum: Lớp nền ấm áp, nam tính và đầy bí ẩn. Hoắc hương và Labdanum tạo ra chiều sâu mãnh liệt, giúp hương thơm lưu lại lâu hơn và tỏa ra sự lịch lãm trưởng thành.', 2000000.00, 10, 'https://cdn.hstatic.net/products/1000025647/n__c_hoa_giorgio_armani_acqua_di_gio_profondo_parfum_100_2417a5b282894682bec7b98293b1c83c.jpg', 5, 3, 20, 0),
(6, 'Nước Hoa Chanel Coco Mademoiselle', 'Coco Mademoiselle là hiện thân của một người phụ nữ mạnh mẽ, cuốn hút với hương thơm phương Đông hiện đại, tươi mát và gợi cảm. Hương đầu của cam bergamot, quả bưởi và cam, hương giữa của hoa nhài, hoa hồng, quả vải và hương cuối của cỏ vetiver, xạ hương, hoắc hương, hương vani.', 3500000.00, 98, 'https://product.hstatic.net/1000340570/product/chanel-coco-mademoiselle-eau-de-parfum-100ml_d2c6a6c0c51e4ec5ba1243bee4b1191c_master.jpg', 1, 3, 5, 1),
(7, 'Nước Hoa Dior Sauvage EDT', 'Dior Sauvage mang hương thơm nam tính, mạnh mẽ và hoang dã. Lấy cảm hứng từ không gian mở tự nhiên, bầu trời xanh, những ngọn núi đá và ánh nắng sa mạc. Hương cam Bergamot tươi mát hòa quyện với hương tiêu nồng nàn tạo nên sức hút khó cưỡng.', 2800000.00, 199, 'https://authentic-shoes.com/wp-content/uploads/2023/05/Nuoc-Hoa-Dior-Sauvage-Eau-De-Toilette-600x600.png', 2, 1, 15, 1),
(8, 'Nước Hoa Versace Bright Crystal', 'Lấy cảm hứng từ sự yêu thích của Donatella Versace dành cho các loại hoa, Bright Crystal mang đến một mùi hương tươi mát và sảng khoái với sự kết hợp hài hòa của các loại hoa yêu thích. Đây là dòng nước hoa nữ được yêu thích nhất của Versace.', 1800000.00, 149, 'https://ttperfume.vn/wp-content/uploads/2024/04/nuoc-hoa-nu-versace-bright-crystal-absolu-r22DtELytdIj6U7Q.jpg.webp', 4, 2, 20, 1),
(9, 'Nước Hoa Gucci Guilty Pour Homme', 'Gucci Guilty Pour Homme được thiết kế dành cho những người đàn ông biết mình muốn gì và làm thế nào để đạt được điều đó. Một hương thơm quyến rũ, khiêu khích với hương chanh Ý, hoa oải hương và hoắc hương nồng nàn.', 2200000.00, 80, 'https://product.hstatic.net/1000340570/product/gucic-guilty-pour-homme-edt-90ml_85fd0ad33d60419aaba4621bbf867483_master.jpg', 3, 1, 10, 1),
(10, 'Nước Hoa Giorgio Armani Code', 'Armani Code là dòng nước hoa hương phương Đông cay nồng dành cho nam giới. Một mùi hương bí ẩn, gợi cảm và tinh tế, phù hợp cho những buổi tiệc đêm sang trọng hoặc những buổi hẹn hò lãng mạn.', 2600000.00, 59, 'https://product.hstatic.net/1000340570/product/giorgio-armani-armani-code-edt-ban-moi_527537a31f664f85998ac44a26348f43_master.jpg', 5, 1, 10, 1),
(11, 'Nước Hoa Chanel No.5 EDP', 'Chanel No.5 - huyền thoại của các huyền thoại nước hoa. Mùi hương của sự sang trọng, quý phái và đẳng cấp vượt thời gian. Sự pha trộn hoàn hảo của ngọc lan tây, hoa hồng, hoa nhài và gỗ đàn hương.', 4200000.00, 40, 'https://cdn.vuahanghieu.com/unsafe/0x500/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/product/2020/05/nuoc-hoa-chanel-no-5-l-eau-edt-100ml-5ecb2afe908e1-25052020091838.jpg', 1, 2, 0, 1),
(12, 'Nước Hoa Miss Dior Blooming Bouquet', 'Miss Dior Blooming Bouquet là một bó hoa rực rỡ mang đến sự thanh lịch và mềm mại. Mùi hương tôn vinh tình yêu của Christian Dior dành cho các loài hoa với hương mẫu đơn, hoa hồng Damascus và xạ hương trắng.', 3100000.00, 90, 'https://orchard.vn/wp-content/uploads/2024/07/dior-miss-dior-blooming-bouquet_3-600x600.jpg', 2, 3, 5, 1),
(13, 'Nước Hoa Versace Dylan Blue Nam', 'Versace Dylan Blue là hương thơm của chàng trai hiện đại: mạnh mẽ, sành điệu và đầy cá tính. Mùi hương mang hơi thở của biển Địa Trung Hải với hương nước, cam Bergamot, lá sung và hương nhang trầm ấm.', 1950000.00, 119, 'https://product.hstatic.net/1000340570/product/versace-dylan-blue-pour-homme-1_c193cb8878014c1ca4e02eec70d923b2_master.jpg', 4, 1, 25, 1),
(14, 'Nước Hoa Gucci Flora Gorgeous Gardenia', 'Một mùi hương hoa ngọt ngào, vui tươi được xây dựng xung quanh hoa Dành Dành. Gucci Flora Gorgeous Gardenia là liều thuốc tinh thần vui vẻ, lạc quan dành cho những cô nàng tự do và đầy năng lượng.', 2700000.00, 69, 'https://cdn.vuahanghieu.com/unsafe/0x900/left/top/smart/filters:quality(90)/https://admin.vuahanghieu.com/upload/product/2022/07/nuoc-hoa-nu-gucci-flora-gorgeous-gardenia-edp-100ml-62c4fb2a98dbd-06072022100202.jpg', 3, 2, 10, 1),
(15, 'Nước Hoa Acqua Di Gio (Giò Trắng)', 'Huyền thoại \"Giò Trắng\" - Acqua Di Gio Pour Homme. Mùi hương kinh điển lấy cảm hứng từ vẻ đẹp của Pantelleria, nơi Giorgio Armani đi nghỉ mát. Hương thơm của biển, gió, nắng và tự do.', 1800000.00, 300, 'https://product.hstatic.net/1000340570/product/giorgio-armani-acqua-di-gio-pour-homme_eb18bb668fd64e6ab200a9d1d3c45cbf_master.jpg', 5, 1, 15, 1);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int(11) NOT NULL,
  `users_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT 5,
  `comment` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `Oder_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `revoked_tokens`
--

CREATE TABLE `revoked_tokens` (
  `id` int(11) NOT NULL,
  `token` text NOT NULL,
  `exprires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `Username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT current_timestamp(),
  `Password` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT current_timestamp(),
  `is_admin` tinyint(1) DEFAULT 0,
  `is_locked` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `avatar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_vietnamese_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `Username`, `Password`, `is_admin`, `is_locked`, `deleted_at`, `email`, `phone`, `avatar`) VALUES
(2, 'AdminA', '654321', 1, 0, NULL, '0306231140@caothang.edu.vn', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `voucher_id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `discount_type` varchar(20) DEFAULT NULL,
  `discount_value` decimal(15,0) DEFAULT NULL,
  `min_order_value` decimal(15,0) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `usage_limit` int(11) DEFAULT 100
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`voucher_id`, `code`, `discount_type`, `discount_value`, `min_order_value`, `start_date`, `end_date`, `usage_limit`) VALUES
(1, 'HAPPY2026', 'percent', 10, 500000, '2025-12-25', '2026-01-30', 100),
(2, 'VIP50K', 'amount', 50000, 2000000, '2025-01-01', '2026-12-31', 50),
(3, 'NOEL2025', 'percent', 20, 0, '2025-12-01', '2025-12-25', 0),
(4, 'VALENTINE', 'amount', 100000, 1500000, '2026-02-10', '2026-02-15', 20);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`addresses_id`),
  ADD KEY `FK_addresses_users` (`users_id`);

--
-- Indexes for table `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tai_khoan_carts` (`User_id`),
  ADD KEY `fk_product_carts` (`Product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_otps`
--
ALTER TABLE `email_otps`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `FK_orders_vouchers` (`vouchers_id`),
  ADD KEY `FK_ADDRESS_ORDER` (`address_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_product_brand` (`Brand_id`),
  ADD KEY `fk_category_products` (`Category_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `fk_review_order` (`Oder_id`),
  ADD KEY `users_id` (`users_id`);

--
-- Indexes for table `revoked_tokens`
--
ALTER TABLE `revoked_tokens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`voucher_id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_wishlist` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `addresses_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `brand`
--
ALTER TABLE `brand`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `revoked_tokens`
--
ALTER TABLE `revoked_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `voucher_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`Product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `carts_ibfk_2` FOREIGN KEY (`User_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`vouchers_id`) REFERENCES `vouchers` (`voucher_id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`Brand_id`) REFERENCES `brand` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`Category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`Oder_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
