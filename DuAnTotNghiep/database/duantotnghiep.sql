-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: 3anhem
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `blog_categories`
--

DROP TABLE IF EXISTS `blog_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blog_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog_categories`
--

LOCK TABLES `blog_categories` WRITE;
/*!40000 ALTER TABLE `blog_categories` DISABLE KEYS */;
INSERT INTO `blog_categories` VALUES (11,'Mẹo vặt bếp núc',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(13,'Ẩm thực ngon Việt Nam',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(14,'Món ngon mỗi ngày',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(15,'Dụng cụ nhà bếp',0,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(16,'Bài thuốc hay',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(17,'Chưa phân loại',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(18,'Báo mới',1,'2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `blog_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blogs`
--

DROP TABLE IF EXISTS `blogs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blogs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `poster` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `author` varchar(255) NOT NULL,
  `blog_category_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `slug` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `blog_category_id` (`blog_category_id`),
  CONSTRAINT `blogs_ibfk_1` FOREIGN KEY (`blog_category_id`) REFERENCES `blog_categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blogs`
--

LOCK TABLES `blogs` WRITE;
/*!40000 ALTER TABLE `blogs` DISABLE KEYS */;
INSERT INTO `blogs` VALUES (20,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fhinh-bai-tin-bhx-6_202409102016042627.jpg?alt=media&token=9a0be40b-4b34-4a3c-be49-1a3c4b053532','Độc đáo Bánh xèo cá kình làng Chuồn, thử là mê','<p class=\"ql-align-justify\">Ai đã từng một lần đặt chân đến làng Chuồn, Huế hẳn không thể nào quên hương vị độc đáo của bánh xèo cá kình. Chiếc bánh nhỏ bé với nhân cá kình tươi rói, hòa quyện cùng lớp vỏ giòn tan đã chinh phục biết bao thực khách. Vậy điều gì đã làm nên sức hấp dẫn đặc biệt của món ăn dân dã này?</p><h3><span style=\"color: rgb(3, 120, 65);\">1</span></h3><h3>Bánh xèo cá kình làng Chuồn -&nbsp;\'nàng hậu\' của nền ẩm thực xứ Huế</h3><p class=\"ql-align-justify\">Ai đã từng một lần đặt chân đến&nbsp;<a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/du-lich-thua-thien-hue-cam-nang-du-lich-va-18-dia-diem-dep-hap-dan-1544026\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">Huế</a>, chắc hẳn đều nghe danh về món&nbsp;<strong>bánh xèo độc đáo có cả con cá bên trong.</strong>&nbsp;Đó chính là&nbsp;<strong>bánh xèo cá kình làng Chuồn,</strong>&nbsp;một&nbsp;<strong>kiệt tác ẩm thực của xứ Huế.</strong>&nbsp;Khác với những chiếc bánh xèo thông thường, bánh xèo cá kình nổi bật với&nbsp;<strong>nguyên liệu chính là cá kình tươi rói,</strong>&nbsp;vẫn còn giữ nguyên vẹn hương vị biển cả. Khi thưởng thức, bạn sẽ cảm nhận được<strong>&nbsp;vị ngọt thanh của cá, quyện hòa cùng vị béo ngậy của bột bánh và chút cay nồng của gia vị,</strong>&nbsp;tạo nên một hương vị khó quên.</p><p class=\"ql-align-justify\">Nằm yên bình nơi<strong>&nbsp;vùng An Truyền, thuộc xã Phú An, huyện&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/toa-do-du-lich-phu-vang-hue-co-gi-dang-trai-nghiem-1539920\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\"><strong>Phú Vang</strong></a><strong>, tỉnh Thừa Thiên Huế,</strong>&nbsp;làng Chuồn từ lâu đã nổi tiếng với món bánh xèo độc đáo này. Bánh xèo cá kình không chỉ là món ăn, mà còn là một phần không thể thiếu trong đời sống tinh thần của người dân làng Chuồn. Món ăn này thường&nbsp;<strong>xuất hiện trong các dịp lễ, Tết, và là món quà đặc biệt dành tặng cho khách quý.</strong>&nbsp;Với hương vị đặc trưng và câu chuyện văn hóa thú vị, bánh xèo cá kình đã trở thành một biểu tượng của ẩm thực Huế, thu hút đông đảo du khách gần xa.</p><p class=\"ql-align-justify\"><em>“Thơm ngon bánh khoái cá kình</em></p><p class=\"ql-align-justify\"><em>Chợ Chuồn anh nhớ mối tình đôi ta</em></p><p class=\"ql-align-justify\"><em>Cầu cho mưa nắng thuận hòa</em></p><p class=\"ql-align-justify\"><em>Mùa màng tươi tốt, anh ra cưới nàng.”</em></p><ul><li class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/10/1569938/image_202409102008240577.jpg\" alt=\"Bánh xèo cá kình làng Chuồn - \'nàng hậu\' của nền ẩm thực xứ Huế\" height=\"429\" width=\"762\"></span></li></ul><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Bánh xèo cá kình làng Chuồn - \'nàng hậu\' của nền ẩm thực xứ Huế</em></p><h3><span style=\"color: rgb(3, 120, 65);\">2</span></h3><h3>Đến làng Chuồn thưởng thức bánh xèo cá kình thế nào?</h3><p class=\"ql-align-justify\">Nằm&nbsp;<strong>cách trung tâm thành phố Huế khoảng 10km,</strong>&nbsp;làng Chuồn như<strong>&nbsp;một viên ngọc ẩn mình giữa khung cảnh bình yên của vùng ngoại ô.</strong>&nbsp;Với những ai yêu thích<strong>&nbsp;khám phá và muốn tìm hiểu về cuộc sống làng quê</strong>, làng Chuồn chính là một điểm đến lý tưởng.</p><p class=\"ql-align-justify\">Bạn có thể thuê xe máy theo ngày tại những cửa hàng ở khu vực nội thành với mức giá<strong>&nbsp;dao động từ 120.000 - 150.000 VNĐ</strong>&nbsp;tùy theo loại xe mà bạn chọn để có thể đến làng Chuồn nhé.</p><p class=\"ql-align-justify\">Lộ trình di chuyển đến làn Chồn tương đối dễ dàng thôi. Bạn có thể đi theo lộ trình như sau:<strong>&nbsp;Lê Quý Đôn – Tôn Đức Thắng – Tố Hữu – QL 49 – An Truyền – cầu Tư Hiền - Làng Chuồn.</strong></p><p class=\"ql-align-justify\">Đến làng Chuồn, bạn không thể bỏ qua cơ hội thưởng thức món bánh xèo cá kình nổi tiếng.&nbsp;<strong>Hương vị thơm ngon đặc trưng của bánh xèo kết hợp với khung cảnh làng quê yên bình</strong>&nbsp;chắc chắn sẽ để lại ấn tượng khó phai trong lòng bạn.</p><p class=\"ql-align-justify\">Ngoài việc thưởng thức bánh xèo, bạn còn có thể&nbsp;<strong>kết hợp chuyến đi với việc khám phá những địa điểm du lịch</strong>&nbsp;hấp dẫn khác như&nbsp;<strong>phá Tam Giang hay rừng ngập mặn Rú Chá.</strong>&nbsp;Cả hai địa điểm này đều<strong>&nbsp;nằm không xa làng Chuồn</strong>&nbsp;và hứa hẹn sẽ mang đến cho bạn những trải nghiệm thú vị.</p><p class=\"ql-align-justify\">Với&nbsp;<strong>khung cảnh thiên nhiên tươi đẹp và những món ăn đặc sản hấp dẫn</strong>, làng Chuồn xứng đáng trở thành một điểm đến không thể bỏ qua trong hành trình khám phá Huế của bạn.</p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/10/1569938/image-1_202409102012226233.jpg\" alt=\"Đến làng Chuồn thưởng thức bánh xèo cá kình thế nào?\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Đến làng Chuồn thưởng thức bánh xèo cá kình thế nào?</em></p><h3><span style=\"color: rgb(3, 120, 65);\">3</span></h3><h3>&nbsp;Bánh xèo cá kình làng Chuồn có gì đặc biệt?</h3><h4><strong>Nguyên liệu chế biến độc đáo</strong></h4><p class=\"ql-align-justify\"><strong>Bánh xèo cá kình làng Chuồn</strong>&nbsp;- một đặc sản độc đáo của Huế, không chỉ chinh phục thực khách bởi hương vị thơm ngon mà còn bởi câu chuyện về một vùng quê và những con người nơi đây.</p><p class=\"ql-align-justify\"><strong>Bột gạo quê được xay nhuyễn</strong>,<strong>&nbsp;hòa quyện cùng chút lòng đỏ trứng gà</strong>&nbsp;tạo nên lớp&nbsp;<strong>vỏ bánh vàng ươm, giòn tan</strong>. Những con<strong>&nbsp;cá kình tươi roi rói</strong>&nbsp;được người dân làng khéo léo<strong>&nbsp;phi lê, thái mỏng</strong>, rồi trân trọng<strong>&nbsp;đặt vào giữa chiếc bánh</strong>. Khi&nbsp;<strong>đặt lên bếp than hồng,</strong>&nbsp;bánh xèo dần chín, tỏa ra&nbsp;<strong>hương thơm đặc trưng của bột gạo, của dầu phụng</strong>&nbsp;hòa quyện cùng<strong>&nbsp;vị ngọt thanh của cá kình, vị béo ngậy của trứng gà.</strong>&nbsp;Cắn một miếng bánh,&nbsp;<strong>vị giòn tan của vỏ bánh quyện cùng vị mềm ngọt của nhân,</strong>&nbsp;tất cả tạo nên một tổng thể hài hòa đến lạ kỳ.</p><p class=\"ql-align-justify\"><strong>Cá kình chính là linh hồn</strong>&nbsp;của món bánh xèo này. Những con cá kình tươi rói, với phần&nbsp;<strong>thịt chắc và vị ngọt thanh tự nhiên,</strong>&nbsp;chỉ có thể&nbsp;<strong>tìm thấy ở đầm Chuồn vào mùa hè.</strong>&nbsp;Mùa cá kình về, làng Chuồn như khoác lên mình một tấm áo mới. Khắp<strong>&nbsp;các con ngõ nhỏ, hương thơm của bánh xèo lan tỏa khắp nơi,</strong>&nbsp;quyện lẫn với tiếng nói cười rôm rả của người dân. Du khách thập phương đổ về đây để thưởng thức món đặc sản nổi tiếng này, cùng hòa mình vào không khí nhộn nhịp của làng quê.</p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/10/1569938/image-2_202409102019187919.jpg\" alt=\"Nguyên liệu chế biến độc đáo\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Nguyên liệu chế biến độc đáo</em></p><h4><strong>Cách làm hấp dẫn</strong></h4><p class=\"ql-align-justify\">Bánh xèo cá kình làng Chuồn không chỉ đặc biệt bởi hương vị mà còn bởi&nbsp;<strong>quy trình chế biến vô cùng hấp dẫn.</strong>&nbsp;Khác với những món ăn khác thường được chế biến sẵn, tại làng Chuồn, bạn sẽ có cơ hội tận mắt chứng kiến từng công đoạn tạo nên chiếc bánh xèo độc đáo này.</p><p class=\"ql-align-justify\">Mỗi khi có khách gọi, các bà, các cô sẽ nhanh tay&nbsp;<strong>pha bột, sơ chế cá kình tươi rói.</strong>&nbsp;Cá sẽ được<strong>&nbsp;đặt vào chảo đã tráng một lớp bột mỏng,</strong>&nbsp;rồi&nbsp;<strong>nhẹ nhàng đổ thêm một lớp bột nữa</strong>&nbsp;lên trên.&nbsp;<strong>Hương thơm của bột gạo quyện với vị ngọt tự nhiên của cá kình</strong>&nbsp;tỏa ra thơm lừng. Sau vài phút, chiếc bánh vàng ruộm sẽ được trở nhẹ nhàng để đảm bảo chín đều.</p><p class=\"ql-align-justify\">Điều thú vị là, bạn có thể<strong>&nbsp;tự tay lựa chọn nguyên liệu cho chiếc bánh của mình,</strong>&nbsp;từ loại cá kình, đến các loại hải sản khác như tôm, mực. Thậm chí, bạn còn có thể yêu cầu các bà, các cô đổ bánh theo công thức riêng của mình.</p><p class=\"ql-align-justify\">Khi thưởng thức, bạn sẽ cảm nhận được&nbsp;<strong>vị giòn tan của vỏ bánh, vị ngọt thơm của thịt cá kình</strong>&nbsp;hòa quyện cùng<strong>&nbsp;vị chua ngọt của nước mắm</strong>. Cắn một miếng bánh, bạn sẽ thấy như cả hương vị của làng quê trù phú thấm đượm trong từng thớ thịt.</p><p class=\"ql-align-justify\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/10/1569938/hinh-bai-tin-bhx-6_202409102016042627.jpg\" alt=\"Cách làm hấp dẫn\" height=\"429\" width=\"762\"></span></p><h4><strong>Cách thưởng thức dân dã</strong></h4><p class=\"ql-align-justify\">Hương vị đặc biệt của bánh xèo cá kình làng Chuồn dường như được thăng hoa hơn khi<strong>&nbsp;thưởng thức ngay tại phiên chợ sớm mai.</strong>&nbsp;Tiếng rao hàng lanh lảnh, tiếng người nói cười rôm rả hòa quyện cùng mùi thơm nồng của bánh xèo, tạo nên một không gian ẩm thực thật sự độc đáo. Có lẽ, chính<strong>&nbsp;bầu không khí sôi động, nhộn nhịp của chợ</strong>&nbsp;đã làm cho chiếc<strong>&nbsp;bánh xèo trở nên ngon miệng hơn bao giờ hết.</strong></p><p class=\"ql-align-justify\"><strong>Ngồi giữa lòng chợ, nhâm nhi chiếc bánh giòn tan,</strong>&nbsp;bạn sẽ<strong>&nbsp;cảm nhận được nhịp sống bình dị của người dân làng Chuồn</strong>. Hình ảnh những bà, những cô tất bật chuẩn bị nguyên liệu, đổ bánh, rồi cười nói rôm rả với khách hàng sẽ để lại trong bạn những ấn tượng khó quên. Quả thực, bánh xèo cá kình không chỉ là món ăn, mà còn là một phần không thể thiếu của văn hóa ẩm thực làng quê.</p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/10/1569938/hinh-bai-tin-bhx-7_202409102023083762.jpg\" alt=\"Cách thưởng thức dân dã\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"color: transparent; background-color: rgb(235, 240, 249);\">﻿</em><em style=\"background-color: rgb(235, 240, 249);\">Cách thưởng thức dân dã</em></p><p class=\"ql-align-justify\"><em>Một lần thưởng thức bánh xèo cá kình làng Chuồn, thực khách sẽ không thể quên được hương vị độc đáo, sự kết hợp hài hòa giữa vị béo thơm của cá kình, vị giòn tan của bánh và vị chua ngọt của nước mắm. Đó không chỉ là một món ăn mà còn là một trải nghiệm ẩm thực khó quên, một phần hồn của làng quê xứ Huế.</em></p>','long',11,'2025-10-19 02:19:19','2025-10-19 02:19:19','oc-ao-banh-xeo-ca-kinh-lang-chuon-thu-la-me'),(21,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimage-1_202408241321219624.jpg?alt=media&token=4ca71fa2-9012-43f2-a68f-a26031e01657','Bánh cuốn tôm chua - đặc sản bình dị xứ Huế','<p class=\"ql-align-justify\">Bánh cuốn tôm chua là minh chứng rõ ràng cho câu nói \"món ngon không cần cầu kỳ\". Với những nguyên liệu đơn giản, dễ tìm, người ta đã tạo ra một món ăn không chỉ ngon miệng mà còn mang đậm nét văn hóa của người Huế. Khám phá ngay cùng Bách hoá XANH!</p><h3><span style=\"color: rgb(3, 120, 65);\">1</span></h3><h3>Bánh cuốn tôm chua - Đặc sản xứ Huế dân dã</h3><p class=\"ql-align-justify\">Bạn đã bao giờ thưởng thức<strong>&nbsp;hương vị thanh mát</strong>&nbsp;của&nbsp;<strong>bánh cuốn tôm chua,</strong>&nbsp;một đặc sản của cố đô Huế, hay chưa? Như một&nbsp;<strong>sự giao thoa giữa ẩm thực cung đình và dân dã,</strong>&nbsp;món ăn này từng là&nbsp;<strong>niềm tự hào của người Huế.</strong>&nbsp;Tuy nhiên, ngày nay, giữa những quán ăn hiện đại, bánh cuốn tôm chua dường như bị lu mờ, chỉ còn le lói trong ký ức của những người lớn tuổi.</p><p class=\"ql-align-justify\">Bánh cuốn tôm chua là sự kết hợp hài hòa giữa<strong>&nbsp;bánh ướt mềm mịn, tôm chua giòn tan, thịt luộc thơm ngon cùng các loại rau sống tươi mát.</strong>&nbsp;Món ăn này không chỉ ngon miệng mà còn mang<strong>&nbsp;đậm nét văn hóa của người Huế.</strong>&nbsp;Từng chiếc bánh được<strong>&nbsp;cuốn gọn gàng,</strong>&nbsp;cắt ra thành từng miếng nhỏ xinh, bên trên là lớp&nbsp;<strong>rau sống tươi rói</strong>&nbsp;và những con<strong>&nbsp;tôm chua đỏ au.</strong>&nbsp;Cái&nbsp;<strong>hương vị thanh mát, chua chua ngọt ngọt</strong>&nbsp;của tôm chua hòa quyện cùng vị<strong>&nbsp;béo ngậy</strong>&nbsp;của thịt luộc, tạo nên một hương vị khó quên.</p><p class=\"ql-align-justify\">Để thưởng thức món bánh cuốn tôm chua đúng điệu, thực khách phải<strong>&nbsp;tìm đến những quán ăn nhỏ, những gánh hàng rong nằm sâu trong các con hẻm.</strong>&nbsp;Dù vậy, số lượng những nơi bán món ăn này ngày càng giảm đi. Nguyên nhân là do cuộc sống hiện đại ngày càng bận rộn, người ta ít có thời gian để thưởng thức những món ăn truyền thống.</p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/08/24/1569446/image-2_202408241324408056.jpg\" alt=\"Bánh cuốn tôm chua - Đặc sản xứ Huế dân dã\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Bánh cuốn tôm chua - Đặc sản xứ Huế dân dã</em></p><h3><span style=\"color: rgb(3, 120, 65);\">2</span></h3><h3>Cách làm bánh cuốn tôm chua</h3><h4><strong>Nguyên liệu làm món bánh cuốn tôm chua Huế</strong></h4><ul><li>1 hũ&nbsp;<a href=\"https://www.bachhoaxanh.com/ca-mam/mam-thai-du-du-song-huong-hu-430g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">tôm chua</a></li><li>1 gói&nbsp;<a href=\"https://www.bachhoaxanh.com/banh-trang\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">bánh tráng</a>&nbsp;cuốn</li><li>500g&nbsp;<a href=\"https://www.bachhoaxanh.com/thit-heo/ba-roi-heo-khay-500g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">thịt ba chỉ</a></li><li>1 củ&nbsp;<a href=\"https://www.bachhoaxanh.com/cu/ca-rot-da-lat-tui-500g-4-6-cu\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">cà rốt</a></li><li>1 trái&nbsp;<a href=\"https://www.bachhoaxanh.com/cu/dua-leo-vi-500gr\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">dưa leo</a></li><li>½&nbsp;<a href=\"https://www.bachhoaxanh.com/bun-tuoi/bun-tuoi-bach-hoa-xanh-goi-500g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">trái thơm</a></li><li>300g&nbsp;<a href=\"https://www.bachhoaxanh.com/bun-tuoi/bun-tuoi-bach-hoa-xanh-goi-500g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">bún tươi</a></li><li>1 cây<a href=\"https://www.bachhoaxanh.com/rau-sach/xa-lach-lo-lo-xanh-goi-500g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">&nbsp;xà lách</a></li><li>1 - 2 củ&nbsp;<a href=\"https://www.bachhoaxanh.com/rau-sach/hanh-tim-tui-300g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">hành tím</a></li><li>Rau thơm:&nbsp;<a href=\"https://www.bachhoaxanh.com/rau-sach/tia-to-goi-50g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">Tía tô</a>,&nbsp;<a href=\"https://www.bachhoaxanh.com/rau-sach/rau-hung-que-goi-50g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">húng quế</a></li><li>Gia vị:&nbsp;<a href=\"https://www.bachhoaxanh.com/muoi-an\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">muối</a>,&nbsp;<a href=\"https://www.bachhoaxanh.com/duong\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">đường</a>,&nbsp;<a href=\"https://www.bachhoaxanh.com/sot-nuoc-cham/mam-nem-ca-com-dh-foods-hu-240g\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">mắm nêm</a></li></ul><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/08/24/1569446/image_202408241318301464.jpg\" alt=\"Nguyên liệu làm món bánh cuốn tôm chua Huế\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Nguyên liệu làm món bánh cuốn tôm chua Huế</em></p><h4><strong>Cách làm món bánh cuốn tôm chua Huế</strong></h4><h3><span style=\"background-color: rgb(30, 180, 110); color: rgb(255, 255, 255);\">Bước 1</span></h3><h3>Luộc thịt ba chỉ</h3><p class=\"ql-align-justify\">Thịt ba chỉ bạn mua về bạn&nbsp;<strong>rửa sạch với nước muối loãng rồi cạo và nhổ bỏ phần lông cứng</strong>&nbsp;còn sót lại trên da heo. Sau cùng, bạn<strong>&nbsp;rửa lại với nước lạnh</strong>&nbsp;rồi để ráo.</p><p class=\"ql-align-justify\">Lấy&nbsp;<strong>1 - 2 củ hành tím, lột vỏ rửa sạch rồi đập dập</strong>.&nbsp;<strong>Bắc nồi nước</strong>&nbsp;lên bếp lửa vừa rồi&nbsp;<strong>cho hành tím đã đập dập và 1 muỗng cà phê muối</strong>&nbsp;vào. Khi&nbsp;<strong>nước sôi, bạn cho thịt heo</strong>&nbsp;vào nồi rồi&nbsp;<strong>đậy nắp, luộc trong 10 phút</strong>&nbsp;rồi tắt bếp. Bạn để thịt<strong>&nbsp;ngâm như vậy cho thịt chín từ từ đến khi ăn rồi hãy vớt ra,</strong>&nbsp;ngâm với nước đá rồi cắt lát. Cách làm này sẽ giúp thịt không bị khô.</p><p class=\"ql-align-justify\"><strong style=\"background-color: rgb(30, 180, 110); color: rgb(255, 255, 255);\">Bước 2</strong><strong>&nbsp;Sơ chế các nguyên liệu khác</strong></p><p class=\"ql-align-justify\"><strong>Tôm chua</strong>&nbsp;bạn lấy từ trong hũ ra rồi<strong>&nbsp;lột vỏ.</strong></p><p class=\"ql-align-justify\"><strong>Cà rốt</strong>&nbsp;bạn gọt&nbsp;<strong>sạch vỏ, bỏ cuống</strong>&nbsp;rồi mang đi rửa sạch.&nbsp;<strong>Dưa leo</strong>&nbsp;bạn cắt bỏ 2 đầu, có thể&nbsp;<strong>gọt vỏ hay không tuỳ ý, rửa sạch rồi chẻ đôi</strong>, dùng muỗng nạo bỏ phần ruột.</p><p class=\"ql-align-justify\"><strong>Cà rốt, dưa leo</strong>&nbsp;bạn<strong>&nbsp;chẻ thành cọng nhỏ dài 1 ngón tay</strong>&nbsp;hoặc thái chỉ rồi cho ra đĩa.</p><p class=\"ql-align-justify\"><strong>Thơm gọt sẵn</strong>&nbsp;mua về bạn<strong>&nbsp;rửa sơ qua nước lạnh</strong>&nbsp;cho sạch rồi để ráo, lấy&nbsp;<strong>1 ít băm nhỏ</strong>&nbsp;để làm mắm nêm,<strong>&nbsp;còn lại đem cắt sợi</strong>&nbsp;nhỏ để cuốn.</p><p class=\"ql-align-justify\"><strong>Xà lách và rau thơm</strong>&nbsp;bạn<strong>&nbsp;nhặt sạch,</strong>&nbsp;ngâm vào&nbsp;<strong>nước muối pha loãng khoảng 10 phút rồi</strong>&nbsp;rửa kĩ lại với nước lạnh cho sạch, cho ra rổ vẩy ráo nước, có thể cắt nhỏ cho vừa ăn.</p><p class=\"ql-align-justify\"><strong style=\"background-color: rgb(30, 180, 110); color: rgb(255, 255, 255);\">Bước 3</strong><strong>&nbsp;Làm mắm chấm bánh cuốn</strong></p><p class=\"ql-align-justify\">Bắc chảo lên bếp, bạn&nbsp;<strong>phi thơm ớt cùng tỏi rồi cho thơm đã băm nhỏ vào xào</strong>. Cho tiếp&nbsp;<strong>2 muỗng canh mắm nêm, 5 muỗng cà phê đường, 100ml nước lọc</strong>&nbsp;rồi&nbsp;<strong>đun hỗn hợp khoảng 10 phút,</strong>&nbsp;để nguội rồi bạn mang đi&nbsp;<strong>xay nhuyễn,</strong>&nbsp;cho ra chén là xong.</p><p class=\"ql-align-justify\"><strong style=\"background-color: rgb(30, 180, 110); color: rgb(255, 255, 255);\">Bước 4</strong><strong>&nbsp;Thành phẩm</strong></p><p class=\"ql-align-justify\">Bày các nguyên liệu&nbsp;<strong>thịt luộc, thơm, cà rốt dưa leo thái sợi, tôm chua, bún tươi, rau ăn kèm ra đĩa</strong>. Khi ăn, lấy một miếng bánh tráng cuốn, dùng<strong>&nbsp;1 cái khăn ẩm để làm bánh tráng mềm ra, dễ cuốn</strong>&nbsp;hơn. Lần lượt cho&nbsp;<strong>rau củ, thịt luộc và tôm chua rồi cuốn lại</strong>&nbsp;và chấm với nước<strong>&nbsp;chấm mắm nêm.</strong></p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/08/24/1569446/image-1_202408241321219624.jpg\" alt=\"Cách làm món bánh cuốn tôm chua Huế\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Cách làm món bánh cuốn tôm chua Huế</em></p><p class=\"ql-align-justify\"><strong style=\"background-color: rgb(219, 237, 249);\">Tham khảo thêm:</strong><a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/cach-lam-mon-banh-cuon-tom-chua-hue-dung-chuan-huong-vi-1433060\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"background-color: rgb(219, 237, 249); color: rgb(0, 100, 194);\">Cách làm món bánh cuốn tôm chua Huế</a><span style=\"background-color: rgb(219, 237, 249);\">&nbsp;đúng chuẩn hương vị</span></p><h3><span style=\"color: rgb(3, 120, 65);\">3</span></h3><h3>Địa điểm thưởng thức bánh cuốn tôm chua ngon</h3><p class=\"ql-align-justify\">Một trong những hàng bánh cuốn tôm chua nổi tiếng ở Huế là&nbsp;hàng&nbsp;<strong>bánh cuốn tôm chua mệ Hạnh</strong>&nbsp;ở dưới chân cầu Kho Rèn.</p><p class=\"ql-align-justify\">Chiều xuống, dưới chân cầu Kho Rèn, một góc phố nhỏ ở Huế, hương thơm đặc trưng của bánh cuốn tôm chua lan tỏa khắp không gian. Đó là hương vị của tuổi thơ, của những buổi chiều lang thang phố phường.<strong>&nbsp;Vị chua thanh của tôm chua quyện với vị béo ngậy của thịt</strong>, vị bùi của khoai lang, tất cả hòa quyện trong lớp bánh tráng mềm mịn, tạo nên một hương vị khó quên.</p><p class=\"ql-align-justify\">Hàng bánh cuốn tôm chua của mệ Hạnh tuy<strong>&nbsp;nhỏ bé nhưng lại là điểm đến quen thuộc</strong>&nbsp;của nhiều người dân địa phương và du khách. Mỗi chiếc bánh đều được mệ làm rất<strong>&nbsp;tỉ mỉ, từ khâu chọn nguyên liệu đến cách trình bày.Bánh tráng mỏng tang, cuốn chặt cùng thịt ba chỉ thái mỏng, tôm chua giòn tan và các loại rau sống tươi mát.</strong>&nbsp;Khi ăn, chấm bánh cuốn vào chén nước chấm chua ngọt, thêm chút ớt để tăng thêm hương vị, quả là một trải nghiệm tuyệt vời.</p><p class=\"ql-align-justify\">Mùi thơm của bánh cuốn lan tỏa trong không khí, quyện lẫn với tiếng nói cười rôm rả của thực khách, tạo nên một<strong>&nbsp;không gian ấm cúng, thân thuộc</strong>. Ngồi bên gánh hàng nhỏ, nhâm nhi chiếc bánh cuốn nóng hổi, ngắm nhìn dòng người qua lại, bạn sẽ cảm nhận được nhịp sống bình yên của thành phố Huế.</p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/08/24/1569446/hinh-bai-tin-bhx-7_202408241322486639.jpg\" alt=\"Địa điểm thưởng thức bánh cuốn tôm chua ngon\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"color: transparent; background-color: rgb(235, 240, 249);\">﻿</em><em style=\"background-color: rgb(235, 240, 249);\">Địa điểm thưởng thức bánh cuốn tôm chua ngon</em></p>','long',11,'2025-10-19 02:19:19','2025-10-19 02:19:19','banh-cuon-tom-chua-ac-san-binh-di-xu-hue'),(22,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F1_202411151005571351.jpg?alt=media&token=3ce62239-fa2c-4fbc-97a0-7a8301547dc9','Rau nhíp là gì? Những món ăn ngon từ rau nhíp','<p class=\"ql-align-justify\">Bạn đã bao giờ nghe đến rau nhíp chưa? Một loại&nbsp;<a href=\"https://www.bachhoaxanh.com/rau-sach\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\">rau</a>&nbsp;rừng đặc sản mang hương vị thơm ngon, dân dã mà không phải ai cũng biết. Cùng khám phá xem rau nhíp là gì và những món ăn tuyệt vời nào có thể chế biến từ loại rau này nhé!</p><h3><span style=\"color: rgb(3, 120, 65);\">1</span></h3><h3>Đôi nét về rau nhíp</h3><h4><strong>Rau nhíp là gì?</strong></h4><p class=\"ql-align-justify\">Rau nhíp hay lá nhíp&nbsp;(tên khoa học Gnetum gnemon L.), còn có nhiều tên gọi dân gian khác nhau như&nbsp;<strong>lá bép, rau bét, rau lá bướm, rau gắm, rau danh</strong>. Đây là một loại rau được đồng bào dân tộc thiểu số ở nước ta thường hay hái về để chế biến thành nhiều món ăn đặc sản như<strong>&nbsp;xào, nấu canh,...Khi nấu chín, lá nhíp có vị dẻo, ngọt, bùi lạ miệng.</strong></p><h4><strong>Đặc điểm của rau nhíp</strong></h4><p class=\"ql-align-justify\">Rau nhíp là một loài thực vật có hoa, phân bố rộng rãi ở các khu vực nhiệt đới và cận nhiệt đới của châu Á, đặc biệt là các quốc gia Đông Nam Á. Ở Việt Nam, cây không chỉ mọc tự nhiên mà còn được<strong>&nbsp;trồng nhiều ở các tỉnh miền Trung, Tây Nguyên và Đông Nam Bộ.</strong>&nbsp;Rau nhíp thường sinh trưởng tốt ở độ cao từ 200 đến 900 mét so với mực nước biển, trong điều kiện khí hậu nóng ẩm, đất tơi xốp.</p><p class=\"ql-align-justify\">Về hình thái,&nbsp;<strong>rau nhíp là cây gỗ nhỏ hoặc cây bụi, thân thẳng đứng hoặc leo.</strong>&nbsp;Lá đơn, mọc đối, hình bầu dục thuôn dài, có màu xanh bóng đặc trưng. Gân lá hình lông chim nổi rõ. Hoa đơn tính, khác gốc, mọc thành cụm. Quả hình bầu dục, khi chín có màu đỏ tía.</p><p class=\"ql-align-justify\">Lá nhíp mọc quanh năm, nhưng thời điểm lý tưởng để thu hái lá nhíp là vào&nbsp;<strong>khoảng sau 5-6 trận mưa đầu mùa, khi những cơn mưa đầu mùa làm tươi tốt những cánh rừng</strong>. Lúc này, đọt mầm non mọc lên xanh mướt, mang đến hương vị ngọt ngào và thơm ngon nhất.</p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/11/14/1572099/1_202411151005571351.jpg\" alt=\"Rau nhíp\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Rau nhíp</em></p><h3><span style=\"color: rgb(3, 120, 65);\">2</span></h3><h3>Giá trị dinh dưỡng của rau nhíp</h3><p class=\"ql-align-justify\">Các nghiên cứu đã chỉ ra rằng rau nhíp c<strong>hứa hàm lượng&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/chat-dam-hay-protein-la-gi-984580\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\"><strong>protein</strong></a><strong>,&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/chat-xo-dong-vai-tro-gi-doi-voi-suc-khoe-con-nguoi-1004949\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\"><strong>chất xơ</strong></a><strong>,&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/vitamin-a-va-cong-dung-cua-chung-doi-voi-suc-khoe-con-nguoi-993702\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\"><strong>vitamin A</strong></a><strong>&nbsp;và&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/vitamin-c-va-cong-dung-cua-chung-981142\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\"><strong>vitamin C</strong></a><strong>&nbsp;cao, đặc biệt là hàm lượng đường khử 0,88%, giúp cơ thể dễ dàng hấp thu và chuyển hóa thành năng lượng.</strong>&nbsp;Chính nhờ những thành phần dinh dưỡng quý giá này mà lá nhíp đã trở thành một loại thực phẩm bổ dưỡng, có lợi cho sức khỏe.</p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/11/14/1572099/2_202411151006066251.jpg\" alt=\"Giá trị dinh dưỡng của rau nhíp\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249);\">Giá trị dinh dưỡng của rau nhíp</em></p><h3><span style=\"color: rgb(3, 120, 65);\">3</span></h3><h3>Những món ăn ngon từ rau nhíp</h3><p class=\"ql-align-justify\">Từ bao đời nay, lá nhíp đã có mặt trong nhiều bữa của đồng bào dân tộc thiểu số Tây Nguyên và Đông Nam Bộ. Người S\'Tiêng, M\'Nông... đã khéo léo biến lá nhíp thành những món ăn dân dã độc đáo như&nbsp;<strong>canh thụt, lẩu lá nhíp, hay đơn giản chỉ là xào với&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/thit-heo\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\"><strong>thịt</strong></a><strong>, nấu canh với&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/ca-tom-muc-ech\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 100, 194);\"><strong>cá</strong></a><strong>&nbsp;suối,...</strong></p><p class=\"ql-align-center\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/11/14/1572099/3_202411151006234661.jpg\" alt=\"Những món ăn ngon từ rau nhíp\" height=\"429\" width=\"762\"></span></p><p class=\"ql-align-center\"><em style=\"background-color: rgb(235, 240, 249); color: transparent;\">﻿</em><em style=\"background-color: rgb(235, 240, 249);\">Những món ăn ngon từ rau nhíp</em></p><p class=\"ql-align-justify\"><em>Rau nhíp là một loại rau rừng dân dã nhưng là nguồn dinh dưỡng dồi dào và có hương vị đặc trưng. Từ những món ăn đơn giản như canh, xào đến những món đặc sản như canh thụt, lá nhíp đã được nhiều người yêu thích.</em></p>','long',17,'2025-10-19 02:19:19','2025-10-19 02:19:19','rau-nhip-la-gi-nhung-mon-an-ngon-tu-rau-nhip'),(23,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimage-9_202409111502118234.jpg?alt=media&token=b0710f6b-f392-46c9-a022-7c32c6e3c526','Nướng cá khô bằng nồi chiên không dầu, lò vi sóng hay lò nướng?','<h3><span style=\"color: rgb(3, 120, 65);\">1</span></h3><h3>Nướng cá khô bằng nồi chiên không dầu</h3><p class=\"ql-align-justify\">Nướng cá khô bằng nồi chiên không dầu là một phương pháp tiện lợi và hiệu quả để có được món ăn thơm ngon, giòn rụm.</p><h4><strong>Ưu điểm khi nướng&nbsp;cá khô bằng nồi chiên không dầu</strong></h4><p class=\"ql-align-justify\">Nồi chiên không dầu đang ngày càng trở nên phổ biến trong các gian bếp hiện đại nhờ khả năng chế biến món ăn giòn rụm, ít dầu mỡ. Khi áp dụng để nướng cá khô, nồi chiên không dầu mang đến nhiều ưu điểm nổi bật:</p><ul><li><strong>Giòn tan, ít dầu mỡ:</strong>&nbsp;Đây là ưu điểm lớn nhất của nồi chiên không dầu.&nbsp;Cá khô được nướng chín đều,&nbsp;lớp vỏ bên ngoài giòn tan,&nbsp;bên trong thịt vẫn mềm ngọt.&nbsp;Việc sử dụng ít dầu hoặc không dầu giúp món ăn trở nên lành mạnh hơn,&nbsp;phù hợp với những người đang ăn kiêng hoặc có chế độ ăn uống lành mạnh.</li><li><strong>Tiện lợi, dễ sử dụng:</strong>&nbsp;Nồi chiên không dầu có thiết kế đơn giản,&nbsp;dễ sử dụng.&nbsp;Bạn chỉ cần xếp cá khô vào giỏ,&nbsp;cài đặt nhiệt độ và thời gian phù hợp là có thể bắt đầu nướng.</li><li><strong>Ít khói, không ám mùi:</strong>&nbsp;Khi nướng cá khô bằng nồi chiên không dầu,&nbsp;lượng khói sinh ra rất ít,&nbsp;giúp không gian bếp luôn sạch sẽ và không bị ám mùi khó chịu.</li><li><strong>Đa dạng món ăn:</strong>&nbsp;Ngoài cá khô,&nbsp;bạn có thể sử dụng nồi chiên không dầu để chế biến nhiều món ăn khác như khoai tây chiên,&nbsp;gà rán,&nbsp;tôm chiên...</li></ul><p class=\"ql-align-justify\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/11/1569968/image-3_202409111448066033.jpg\" alt=\"Ưu điểm khi nướng cá khô bằng nồi chiên không dầu\" height=\"429\" width=\"762\"></span><em style=\"background-color: rgb(235, 240, 249);\">Ưu điểm khi nướng cá khô bằng nồi chiên không dầu</em></p><h4><strong>Nhược điểm khi nướng cá khô bằng nồi chiên không dầu</strong></h4><p class=\"ql-align-justify\">Bên cạnh những ưu điểm nổi bật, việc nướng cá khô bằng nồi chiên không dầu cũng tồn tại một số hạn chế nhất định:</p><ul><li><strong>Khối lượng nướng hạn chế:</strong>&nbsp;Dung tích của nồi chiên không dầu thường không lớn,&nbsp;vì vậy bạn chỉ có thể nướng một lượng cá khô vừa phải trong mỗi lần.</li><li><strong>Giá thành:</strong>&nbsp;Nồi chiên không dầu có giá thành cao hơn so với các loại lò nướng truyền thống.</li><li><strong>Thời gian nướng lâu hơn:</strong>&nbsp;So với lò vi sóng,&nbsp;thời gian nướng cá khô bằng nồi chiên không dầu thường lâu hơn một chút.</li><li><strong>Không tạo được mùi khói đặc trưng:</strong>&nbsp;Một số người thích hương vị khói đặc trưng của cá khô nướng trên bếp than hoặc lò nướng truyền thống.&nbsp;Nồi chiên không dầu không tạo được mùi khói này.</li></ul><p class=\"ql-align-justify\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/11/1569968/image-4_202409111448540616.jpg\" alt=\"Nhược điểm khi nướng cá khô bằng nồi chiên không dầu\" height=\"429\" width=\"762\"></span><em style=\"background-color: rgb(235, 240, 249);\">Nhược điểm khi nướng cá khô bằng nồi chiên không dầu</em></p><p class=\"ql-align-justify\"><strong style=\"background-color: rgb(219, 237, 249);\">Tham khảo thêm:&nbsp;</strong><a href=\"https://www.bachhoaxanh.com/kinh-nghiem-hay/an-ca-kho-nhieu-co-tot-khong-cach-bao-quan-kho-dung-cach-de-giu-lau-nhung-van-giu-duoc-mui-vi-1284395\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"background-color: rgb(219, 237, 249); color: rgb(0, 100, 194);\">Ăn cá khô nhiều tốt không? Cách bảo quản khô đúng cách vẫn giữ được mùi vị</a></p><h3><span style=\"color: rgb(3, 120, 65);\">2</span></h3><h3>&nbsp;Nướng cá khô bằng lò vi sóng</h3><p class=\"ql-align-justify\">Lò vi sóng là thiết bị gia dụng phổ biến trong mỗi gia đình, mang đến sự tiện lợi trong việc hâm nóng thức ăn.&nbsp;Nhiều người cũng tận dụng lò vi sóng để nướng cá khô.</p><h4><strong>Ưu điểm khi nướng cá khô bằng lò vi sóng</strong></h4><p class=\"ql-align-justify\">So với việc nướng cá khô bằng nồi chiên không dầu hay lò nướng truyền thống, nướng bằng lò vi sóng có những ưu điểm riêng biệt.</p><ul><li><strong>Nhanh chóng:</strong>&nbsp;Đây là ưu điểm lớn nhất của lò vi sóng.&nbsp;Với công suất lớn,&nbsp;lò vi sóng giúp cá khô chín đều và nhanh chóng,&nbsp;tiết kiệm thời gian đáng kể.</li><li><strong>Tiện lợi:</strong>&nbsp;Cách thức sử dụng lò vi sóng rất đơn giản.&nbsp;Bạn chỉ cần đặt cá khô vào đĩa chịu nhiệt,&nbsp;chọn chế độ và thời gian phù hợp là có thể bắt đầu nướng.</li><li><strong>Ít khói:</strong>&nbsp;Lò vi sóng làm nóng thức ăn bằng sóng điện từ nên gần như không sinh ra khói,&nbsp;giúp không gian bếp luôn sạch sẽ.</li><li><strong>Giữ được độ ẩm:</strong>&nbsp;Cá khô nướng bằng lò vi sóng thường giữ được độ ẩm nhất định,&nbsp;không bị khô quá.</li></ul><p class=\"ql-align-justify\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/11/1569968/image-8_202409111501083195.jpg\" alt=\"Ưu điểm khi nướng cá khô bằng lò vi sóng\" height=\"429\" width=\"762\"></span><em style=\"background-color: rgb(235, 240, 249);\">Ưu điểm khi nướng cá khô bằng lò vi sóng</em></p><h4><strong>Nhược điểm khi nướng cá khô bằng lò vi sóng</strong></h4><p class=\"ql-align-justify\">Tuy nhiên, phương pháp nướng cá khô bằng lò vi sóng cũng đi kèm với một số hạn chế nhất định.</p><ul><li><strong>Không đều:</strong>&nbsp;Do sóng vi ba tác động không đều lên thức ăn,&nbsp;nên cá khô có thể bị chín không đều,&nbsp;phần ngoài chín kỹ trong khi phần trong vẫn còn sống.</li><li><strong>Mất đi hương vị đặc trưng:</strong>&nbsp;Lò vi sóng không tạo ra nhiệt độ cao và không có tác dụng khử mùi như lò nướng,&nbsp;vì vậy cá khô nướng bằng lò vi sóng thường không có được hương vị thơm ngon,&nbsp;đặc trưng như khi nướng bằng các phương pháp khác.</li><li><strong>Không phù hợp với cá khô dày:</strong>&nbsp;Với những miếng cá khô dày,&nbsp;lò vi sóng khó làm chín đều bên trong.</li><li><strong>Có thể làm giảm chất lượng dinh dưỡng:</strong>&nbsp;Sóng vi ba có thể làm giảm một số chất dinh dưỡng có trong cá khô.</li></ul><p class=\"ql-align-justify\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/11/1569968/image-9_202409111502118234.jpg\" alt=\"Nhược điểm khi nướng cá khô bằng lò vi sóng\" height=\"429\" width=\"762\"></span><em style=\"background-color: rgb(235, 240, 249);\">Nhược điểm khi nướng cá khô bằng lò vi sóng</em></p><h3><span style=\"color: rgb(3, 120, 65);\">3</span></h3><h3>&nbsp;Nướng cá khô bằng lò nướng</h3><p class=\"ql-align-justify\">Nướng cá khô bằng lò nướng là phương pháp truyền thống và được nhiều người ưa chuộng nhờ hương vị thơm ngon đặc trưng.</p><h4><strong>Ưu điểm khi nướng cá khô bằng lò nướng</strong></h4><p class=\"ql-align-justify\">Nướng cá khô bằng lò nướng mang đến nhiều ưu điểm như:</p><ul><li><strong>Hương vị thơm ngon đặc trưng:</strong>&nbsp;Lò nướng tạo ra nhiệt độ cao và không khí lưu thông tốt,&nbsp;giúp cá khô được nướng chín đều,&nbsp;có màu vàng đẹp mắt và hương vị thơm ngon đặc trưng,&nbsp;không bị tanh.</li><li><strong>Giòn rụm:</strong>&nbsp;Với nhiệt độ thích hợp,&nbsp;cá khô nướng bằng lò nướng sẽ có lớp vỏ ngoài giòn rụm,&nbsp;bên trong thịt vẫn giữ được độ mềm ngọt.</li><li><strong>Đa dạng cách chế biến:</strong>&nbsp;Bạn có thể kết hợp cá khô với nhiều loại gia vị khác nhau để tạo ra nhiều hương vị độc đáo.&nbsp;Ngoài ra,&nbsp;bạn có thể nướng cá khô cùng với các loại rau củ khác để tạo thành một món ăn đầy đủ dinh dưỡng.</li><li><strong>Dễ dàng điều chỉnh nhiệt độ:</strong>&nbsp;Lò nướng cho phép bạn điều chỉnh nhiệt độ một cách linh hoạt,&nbsp;giúp bạn dễ dàng kiểm soát quá trình nướng và có được món cá khô như ý muốn.</li></ul><p class=\"ql-align-justify\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/11/1569968/image-5_202409111455580329.jpg\" alt=\"Ưu điểm khi nướng cá khô bằng lò nướng\" height=\"429\" width=\"762\"></span><em style=\"background-color: rgb(235, 240, 249);\">Ưu điểm khi nướng cá khô bằng lò nướng</em></p><h4><strong>Nhược điểm khi nướng cá khô bằng lò nướng</strong></h4><p class=\"ql-align-justify\">Bên cạnh như ưu điểm trên, nướng cá khô bằng lò nướng cũng có nhiều hạn chế như:</p><ul><li><strong>Mất thời gian:</strong>&nbsp;So với lò vi sóng,&nbsp;thời gian nướng cá khô bằng lò nướng thường lâu hơn.</li><li><strong>Tiêu thụ nhiều điện năng:</strong>&nbsp;Lò nướng tiêu thụ điện năng khá lớn,&nbsp;đặc biệt khi nướng trong thời gian dài.</li><li><strong>Có thể gây khói:</strong>&nbsp;Nếu không chú ý,&nbsp;cá khô có thể bị cháy khét và gây ra khói,&nbsp;ảnh hưởng đến không khí trong nhà.</li><li><strong>Cần làm sạch lò nướng sau khi sử dụng:</strong>&nbsp;Sau khi nướng cá khô,&nbsp;lò nướng sẽ bị bám mùi khói và dầu mỡ,&nbsp;cần phải vệ sinh sạch sẽ.</li></ul><p class=\"ql-align-justify\"><span style=\"color: transparent;\"><img src=\"https://cdnv2.tgdd.vn/bhx-static/bhx/News/Images/2024/09/11/1569968/image-6_202409111457098322.jpg\" alt=\"Nhược điểm khi nướng cá khô bằng lò nướng\" height=\"429\" width=\"762\"></span><em style=\"background-color: rgb(235, 240, 249);\">Nhược điểm khi nướng cá khô bằng lò nướng</em></p><p class=\"ql-align-justify\">Mỗi phương pháp nướng cá khô đều có những nét đặc trưng riêng. Quan trọng nhất là bạn tìm được phương pháp phù hợp với bản thân và gia đình để có thể thưởng thức món ăn thơm ngon, bổ dưỡng.</p>','long',15,'2025-10-19 02:19:19','2025-10-19 02:19:19','nuong-ca-kho-bang-noi-chien-khong-dau-lo-vi-song-hay-lo-nuong');
/*!40000 ALTER TABLE `blogs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `changedishes`
--

DROP TABLE IF EXISTS `changedishes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `changedishes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `total_amount` int(11) NOT NULL,
  `productName` text NOT NULL,
  `productImage` text NOT NULL,
  `taxMoney` int(11) NOT NULL,
  `reducedMoney` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `changedishes`
--

LOCK TABLES `changedishes` WRITE;
/*!40000 ALTER TABLE `changedishes` DISABLE KEYS */;
INSERT INTO `changedishes` VALUES (22,176,20,1,130000,504000,'Gói Bắp Bò','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fmaxresdefault.jpg?alt=media&token=34d1ce87-7dfb-43bc-ac90-1684fdc0363f',56000,112000),(23,176,27,1,150000,504000,'Lẫu Mắm','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F0842e3490ffccda294ed_960513047d814451b52bd6ec8abcefbd_grande.jpg?alt=media&token=cebc204c-0a8b-4aef-92d3-65030fc9860a',56000,112000),(24,176,29,1,220000,504000,'Lẩu Cua Đồng','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimages%20(1).jpeg?alt=media&token=1c82ca66-b318-4e44-b4c1-7ba1b38d5a9f',56000,112000),(25,176,28,1,60000,504000,'Canh chua cá lóc','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Funnamed.jpg?alt=media&token=5bd16541-ce27-467c-aeea-8e5b7031755c',56000,112000),(26,178,27,1,150000,493900,'Lẫu Mắm','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F0842e3490ffccda294ed_960513047d814451b52bd6ec8abcefbd_grande.jpg?alt=media&token=cebc204c-0a8b-4aef-92d3-65030fc9860a',44900,0),(27,178,28,1,60000,493900,'Canh chua cá lóc','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Funnamed.jpg?alt=media&token=5bd16541-ce27-467c-aeea-8e5b7031755c',44900,0),(28,178,29,1,220000,493900,'Lẩu Cua Đồng','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimages%20(1).jpeg?alt=media&token=1c82ca66-b318-4e44-b4c1-7ba1b38d5a9f',44900,0),(29,178,32,1,19000,493900,'Bánh Xèo Tôm','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fcake.png?alt=media&token=44c37be4-7f3b-4f27-8c3a-e07741c82477',44900,0),(30,182,29,1,220000,252000,'Lẩu Cua Đồng','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimages%20(1).jpeg?alt=media&token=1c82ca66-b318-4e44-b4c1-7ba1b38d5a9f',28000,56000),(31,182,28,1,60000,252000,'Canh chua cá lóc','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Funnamed.jpg?alt=media&token=5bd16541-ce27-467c-aeea-8e5b7031755c',28000,56000);
/*!40000 ALTER TABLE `changedishes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment_blog`
--

DROP TABLE IF EXISTS `comment_blog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment_blog` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `blog_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `blog_id` (`blog_id`),
  CONSTRAINT `comment_blog_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `comment_blog_ibfk_2` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment_blog`
--

LOCK TABLES `comment_blog` WRITE;
/*!40000 ALTER TABLE `comment_blog` DISABLE KEYS */;
INSERT INTO `comment_blog` VALUES (12,22,19,'Lô yes no','2025-10-19 02:19:19','2025-10-19 02:19:19'),(19,23,39,'bài viết hay','2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `comment_blog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership_cards`
--

DROP TABLE IF EXISTS `membership_cards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership_cards` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `membership_card_id` int(11) NOT NULL,
  `point` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `membership_card_id` (`membership_card_id`),
  CONSTRAINT `membership_cards_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `membership_cards_ibfk_2` FOREIGN KEY (`membership_card_id`) REFERENCES `membership_tiers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership_cards`
--

LOCK TABLES `membership_cards` WRITE;
/*!40000 ALTER TABLE `membership_cards` DISABLE KEYS */;
INSERT INTO `membership_cards` VALUES (1,39,1,3200,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(4,37,1,0,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(5,38,1,0,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(6,45,1,0,'2025-11-01 10:04:46','2025-11-01 10:04:46');
/*!40000 ALTER TABLE `membership_cards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership_tiers`
--

DROP TABLE IF EXISTS `membership_tiers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership_tiers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `point` int(11) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership_tiers`
--

LOCK TABLES `membership_tiers` WRITE;
/*!40000 ALTER TABLE `membership_tiers` DISABLE KEYS */;
INSERT INTO `membership_tiers` VALUES (1,'Mới',0,'Điều kiện: Khách mới tạo tài khoản hoặc chi tiêu dưới 5.000 điểm.\r\n\r\nƯu đãi: Không có ưu đãi.','2025-10-19 02:19:19','2025-10-19 02:19:19'),(2,'Thân Thiết',5000,'Điều kiện: Có điểm tích lũy từ 5.000 điểm đến dưới 20.000 điểm.\n\nƯu đãi: Giảm giá 5% thông qua voucher cho các đơn hàng.','2025-10-19 02:19:19','2025-10-19 02:19:19'),(3,'Hạng Bạc',20000,'Điều kiện: Có điểm tích lũy từ 20.000 điểm đến dưới 50.000 điểm.\n\nƯu đãi: Giảm giá 10% thông qua voucher cho các đơn hàng, quà tặng vào dịp sinh nhật','2025-10-19 02:19:19','2025-10-19 02:19:19'),(4,'Hạng Vàng',50000,'Điều kiện: Có điểm tích lũy từ 50.000 điểm trở lên.\r\n\r\nƯu đãi: Giảm giá 15% thông qua voucher cho các đơn hàng, quà tặng vào dịp sinh nhật và ưu đãi đặc biệt cho sự kiện.','2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `membership_tiers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pay_methos`
--

DROP TABLE IF EXISTS `pay_methos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pay_methos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `method` varchar(20) NOT NULL,
  `amount` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `reservation_id` (`reservation_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pay_methos`
--

LOCK TABLES `pay_methos` WRITE;
/*!40000 ALTER TABLE `pay_methos` DISABLE KEYS */;
/*!40000 ALTER TABLE `pay_methos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'Quản lý sản phẩm','Thêm sản phẩm','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(2,'Quản lý sản phẩm','Sửa sản phẩm','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(3,'Quản lý sản phẩm','Xóa sản phẩm','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(4,'Quản lý sản phẩm','Xem sản phẩm','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(5,'Quản lý sản phẩm','Khôi phục sản phẩm','Khôi phục','2025-10-19 02:19:19','2025-10-19 02:19:19'),(6,'Quản lý danh mục sản phẩm','Thêm danh mục sản phẩm','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(7,'Quản lý danh mục sản phẩm','Sửa danh mục sản phẩm','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(8,'Quản lý danh mục sản phẩm','Xóa danh mục sản phẩm','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(9,'Quản lý danh mục sản phẩm','Xem danh mục sản phẩm','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(10,'Quản lý danh mục sản phẩm','Khôi phục danh mục sản phẩm','Khôi phục','2025-10-19 02:19:19','2025-10-19 02:19:19'),(11,'Quản lý bài viết','Thêm bài viết','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(12,'Quản lý bài viết','Sửa bài viết','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(13,'Quản lý bài viết','Xóa bài viết','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(14,'Quản lý bài viết','Xem bài viết','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(16,'Quản lý vai trò','Thêm vai trò','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(17,'Quản lý vai trò','Sửa vai trò','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(18,'Quản lý vai trò','Xóa vai trò','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(19,'Quản lý vai trò','Xem vai trò','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(21,'Quản lý tài khoản','Thêm tài khoản','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(22,'Quản lý tài khoản','Sửa tài khoản','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(23,'Quản lý tài khoản','Xóa tài khoản','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(24,'Quản lý tài khoản','Xem tài khoản','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(25,'Quản lý thống kê','Xem thống kê','Xem thống kê','2025-10-19 02:19:19','2025-10-19 02:19:19'),(26,'Quản lý khuyến mãi','Thêm mã khuyến mãi','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(27,'Quản lý khuyến mãi','Sửa mã khuyến mãi','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(28,'Quản lý khuyến mãi','Xóa mã khuyến mãi','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(29,'Quản lý khuyến mãi','Xem mã khuyến mãi','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(31,'Quản lý danh mục bài viết','Thêm danh mục bài viết','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(32,'Quản lý danh mục bài viết','Sửa danh mục bài viết','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(33,'Quản lý danh mục bài viết','Xóa danh mục bài viết','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(34,'Quản lý danh mục bài viết','Xem danh mục bài viết','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(36,'Quản lý phân quyền','Phân quyền','Phân quyền','2025-10-19 02:19:19','2025-10-19 02:19:19'),(58,'Quản lý bình luận blog','Xóa bình luận bài viết','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(59,'Quản lý bình luận blog','Xem bình luận bài viết','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(60,'Quản lý bàn ăn','Thêm bàn ăn','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(61,'Quản lý bàn ăn','Sửa bàn ăn','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(62,'Quản lý bàn ăn','Xóa bàn ăn','Xóa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(63,'Quản lý bàn ăn','Xem bàn ăn','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(65,'Quản lý đặt bàn','Thêm đặt bàn','Thêm','2025-10-19 02:19:19','2025-10-19 02:19:19'),(66,'Quản lý đặt bàn','Sửa đặt bàn','Sửa','2025-10-19 02:19:19','2025-10-19 02:19:19'),(67,'Quản lý đặt bàn','Xem chi tiết đặt bàn','Xem chi tiết','2025-10-19 02:19:19','2025-10-19 02:19:19'),(68,'Quản lý đặt bàn','Xem đặt bàn','Xem','2025-10-19 02:19:19','2025-10-19 02:19:19'),(70,'Quản lý chat','Tư vấn khách hàng','Chat khách hàng','2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_categories`
--

LOCK TABLES `product_categories` WRITE;
/*!40000 ALTER TABLE `product_categories` DISABLE KEYS */;
INSERT INTO `product_categories` VALUES (5,'Chưa phân loại',3,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(11,'Món chính',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(12,'Món khai vị',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(13,'Món tráng miệng',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(14,'Đồ uống',1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(15,'Món gọi thêm',1,'2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_code` varchar(10) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `sale_price` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `categories_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `categories_id` (`categories_id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (12,'HS-011','Bánh kem',40000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fcake.png?alt=media&token=4cc55b6f-0994-41ad-898b-4f1cb0eb3fdb','Không có mô tả',1,13,'2024-08-12 07:25:10','2024-11-19 04:12:21'),(13,'HS-012','Tittle goes here',2345,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fasm2.png?alt=media&token=45400186-7c9d-46e4-97c5-74062f0f55b0','<p>Mình đã xài <a href=\"https://tinhte.vn/tag/may-cao-rau\">máy cạo râu</a> của mình được 6 năm, mình dự định sẽ dùng nó thêm ít nhất là 6 năm nữa. Hôm qua mình mới mua cho con trai mình một chiếc máy gần tương tự và mong là nó sẽ sử dụng máy này ít nhất là 10 năm.<br><br>Việc <a href=\"https://tinhte.vn/tag/cao-rau\">cạo râu</a> diễn ra mỗi ngày và mình muốn nó đơn giản, thực hiện không cần suy nghĩ, thực hiện ở chỗ nào cũng được. Chiếc Philips SP9860 mình sử dụng từ năm 2018, chưa phải thay đầu lần nào, và việc dùng nó hơn 2000 lần đã khiến nó trở thành một thao tác đơn giản và dễ dàng, không phải suy nghĩ. Nên ý đồ mua cho con mình một chiếc để dùng tương tự như vậy.<br><br>&nbsp;</p><p>&nbsp;</p><p><br><br>Một số thông tin về con số và công nghệ anh em có thể quan tâm:<br>&nbsp;</p><ul><li>Tốc độ xoay lưỡi để cắt có thể lên tới 150,000 vòng/phút</li><li>Có cảm biến để biết được mật độ râu và đưa ra tốc độ phù hợp để cắt. Tốc độ lấy mẫu của cảm biến là 500 lần mỗi giây.</li><li>Có mọt vòng êm ái xung quanh lưỡi dao để giúp khi cạo thoải mái hơn</li><li>3 lưỡi và cổ lưỡi có thể xoay ở các góc độ khác nhau giúp cạo được nhiều chỗ khác nhau.</li><li>Sạc một lần dùng được 60 phút liên tục, sạc nhanh 5 phút sài được 3 phút./</li></ul><p><br><img src=\"https://photo2.tinhte.vn/data/attachment-files/2024/08/8422827_Philips-Norelco-Series-9000-tinhte-cuhiep-05.jpg\" alt=\"Philips-Norelco-Series-9000-tinhte-cuhiep-05.jpg\" width=\"2048\" height=\"1365\"></p><p><br>Râu sẽ chui vào trong các lỗ li ti và nó sẽ bị cắt ở trong đó.<br><br><img src=\"https://photo2.tinhte.vn/data/attachment-files/2024/08/8422828_Philips-Norelco-Series-9000-tinhte-cuhiep-22.jpg\" alt=\"Philips-Norelco-Series-9000-tinhte-cuhiep-22.jpg\" width=\"2048\" height=\"1365\"><br>Như vậy vấn đề là làm sao để râu, lông ở trên cằm, má, trán, dưới mũi… có thể chui vào các lỗ đó. Thiết kế 3 vòng tròng có thể thay đổi được đa hướng khác nhau giúp cho nó có thể chui vào được các khu vực lồi lõm khác nhau trên mặt.<br><br><img src=\"https://photo2.tinhte.vn/data/attachment-files/2024/08/8422830_Philips-Norelco-Series-9000-tinhte-cuhiep-41.jpg\" alt=\"Philips-Norelco-Series-9000-tinhte-cuhiep-41.jpg\" width=\"2048\" height=\"1365\"><br>Mỗi lưỡi dao tròn có thể nghiêng ở nhiều hướng khác nhau<br><br><img src=\"https://photo2.tinhte.vn/data/attachment-files/2024/08/8422831_Philips-Norelco-Series-9000-tinhte-cuhiep-31.jpg\" alt=\"Philips-Norelco-Series-9000-tinhte-cuhiep-31.jpg\" width=\"2048\" height=\"1365\"><br>Nguyên cái cổ nối giữa phần lưỡi dao và thân máy cũng có thể nghiêng được các góc khác nhau rất linh hoạt.<br><br><img src=\"https://photo2.tinhte.vn/data/attachment-files/2024/08/8422832_Philips-Norelco-Series-9000-tinhte-cuhiep-37.jpg\" alt=\"Philips-Norelco-Series-9000-tinhte-cuhiep-37.jpg\" width=\"2048\" height=\"1365\"><br>Mình đã dùng thiết kế 3 lưỡi tương tự như vậy 6 năm qua và thấy được hiệu quả của nó là rất tốt. Mỗi lần cạo mình chỉ tốn khoảng 1 đến 2 phút để hoàn thành nhiệm vụ. Nếu anh em nhiều râu hay lông mặt hơn thì có thể là sẽ tốn thời gian hơn.</p>',0,5,'2024-08-15 11:49:43','2024-11-19 04:41:29'),(14,'HS-01445','Bánh bông lan ',40000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2FMuffin.png?alt=media&token=1b862b07-c2d2-410d-876d-c66d1ff36b50','bjbzjkvbhkfdhsfđsfdsfsd',1,13,'2024-09-15 04:22:48','2024-11-19 04:11:39'),(16,'HS0362','Canh chua cá lóc',65000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Funnamed.jpg?alt=media&token=69383578-b769-4f50-a5f5-bf363ce06ffa','Canh chua cá lóc vừa được Taste Atlas bình chọn là một trong những món nước ngon nhất thế giới. Vị ngọt thơm từ cá kết hợp vị chua cay ngọt hài hòa kích thích vị giác cho bữa cơm mùa hè',1,11,'2024-11-19 04:11:00','2024-12-18 11:14:30'),(17,'HS0134','Rau câu dừa',30000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fcach-lam-rau-cau-dua-nhieu-lop-thom-mat-ngon-mieng-202110301706336992.jpg?alt=media&token=1511f4b2-0f53-4b99-8d73-581fa370a831','Không có mô tả',1,13,'2024-11-19 04:13:49','2024-11-19 04:13:49'),(18,'HS0131','Kem dừa Bến Tre',40000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2FKEM-DU%CC%9B%CC%80A-MA%CC%A3NG.jpg?alt=media&token=ad78a95f-3187-4970-9534-1c0f6143f3c7','Không có mô tả',1,13,'2024-11-19 04:14:39','2024-11-19 04:14:39'),(19,'HS1243','Gòi Bỏ Rau Răm',120000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F1-1200x676-24.jpg?alt=media&token=696a9e6b-9687-4caa-b6c1-c461c2de6a8c','Không có mô tả',1,12,'2024-11-19 04:17:18','2024-11-19 04:17:18'),(20,'HS1232','Gói Bắp Bò',130000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fmaxresdefault.jpg?alt=media&token=34d1ce87-7dfb-43bc-ac90-1684fdc0363f','Không có mô tả',1,12,'2024-11-19 04:18:15','2024-11-19 04:18:15'),(21,'HS1521','Mirinda Xá Xị',18000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F8934588132117-1.jpg?alt=media&token=d0a53dce-e477-432c-9ef1-a07cf2f69758','Không có mô tả',1,14,'2024-11-19 04:25:40','2024-11-19 04:25:40'),(22,'Hs1521','Mirinda Soda Kem',18000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F51860-8934588362118.jpg?alt=media&token=cdfbc714-d58b-48ed-af67-e43433e76193','Không có mô tả',1,14,'2024-11-19 04:26:14','2024-11-19 04:26:14'),(23,'HS3398','Mirinda Cam',18000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2FF131390_d4c3.png?alt=media&token=5d039d2d-47dd-4f0a-8397-7418260f13ec','Không có mô tả',1,14,'2024-11-19 04:36:53','2024-11-19 04:36:53'),(24,'HS2499','Nước Ngọt Coca Cola Không Đường',22000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fnuoc-ngot-coca-cola-zero-320ml_afe6eb3890524920a7acb025c4d95559_master.jpg?alt=media&token=d0e31938-ed38-467c-9cb5-3ab2df9907ac','Không có mô tả',1,14,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(25,'HS4190','Nước Ngọt Coca Cola',18000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2FCoca-Cola-2.25-L-Bottle.jpg?alt=media&token=80ebb540-38f9-492b-ada0-c312718163ce','Không có mô tả',1,14,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(26,'HS9369','Nước Sâm Dứa',25000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fmaxresdefault%20(1).jpg?alt=media&token=8658b0da-baf1-4878-acc6-4e939d9f994f','Không có mô tả',1,14,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(27,'HS4940','Lẫu Mắm',150000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F0842e3490ffccda294ed_960513047d814451b52bd6ec8abcefbd_grande.jpg?alt=media&token=cebc204c-0a8b-4aef-92d3-65030fc9860a','Không có mô tả',1,11,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(28,'HS9897','Canh chua cá lóc',60000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Funnamed.jpg?alt=media&token=5bd16541-ce27-467c-aeea-8e5b7031755c','Không có mô tả',1,11,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(29,'HS3202','Lẩu Cua Đồng',220000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimages%20(1).jpeg?alt=media&token=1c82ca66-b318-4e44-b4c1-7ba1b38d5a9f','Không có mô tả',1,11,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(30,'HS7254','Lily Demo',40000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimages.jpeg?alt=media&token=b0b06a39-c28f-4561-820a-0085c90ced61','Không có mô tả',0,5,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(31,'HS2407','Test Comp Lab 6',9999999,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fimages.jpeg?alt=media&token=43ff9d0d-f9ae-4b55-9170-ce41aa7b1efc','Không có mô tả',0,5,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(32,'HS5712','Bánh Xèo Tôm',19000,0,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fcake.png?alt=media&token=44c37be4-7f3b-4f27-8c3a-e07741c82477','Không có mô tả',1,11,'2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code_name` varchar(255) NOT NULL,
  `discount` int(11) NOT NULL,
  `type` tinyint(1) NOT NULL,
  `quantity` int(11) NOT NULL,
  `valid_from` datetime NOT NULL,
  `valid_to` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions`
--

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
INSERT INTO `promotions` VALUES (5,'HPNY2025',20,0,55,'2025-10-19 09:19:19','2026-01-31 19:00:00','2025-10-19 02:19:19','2025-10-19 02:19:19'),(6,'SINHNHAT',10,1,93,'2025-10-19 09:19:19','2026-01-31 14:00:00','2025-10-19 02:19:19','2025-10-19 02:19:19'),(7,'munggiangsinh',20,0,16,'2025-10-19 09:19:19','2026-01-31 23:15:00','2025-10-19 02:19:19','2025-10-19 02:19:19'),(8,'1wq',5,1,87,'2025-10-19 09:19:19','2026-01-31 09:31:00','2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_details`
--

DROP TABLE IF EXISTS `reservation_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `reservation_id` (`reservation_id`)
) ENGINE=InnoDB AUTO_INCREMENT=437 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_details`
--

LOCK TABLES `reservation_details` WRITE;
/*!40000 ALTER TABLE `reservation_details` DISABLE KEYS */;
INSERT INTO `reservation_details` VALUES (403,174,32,1,19000,'2025-11-01 10:03:21','2025-11-01 10:03:21'),(404,175,26,1,25000,'2025-11-01 10:09:06','2025-11-01 10:09:06'),(408,176,20,1,130000,'2025-11-01 11:27:16','2025-11-01 11:27:16'),(409,176,27,1,150000,'2025-11-01 11:27:16','2025-11-01 11:27:16'),(410,176,29,1,220000,'2025-11-01 11:27:16','2025-11-01 11:27:16'),(411,176,28,1,60000,'2025-11-01 11:27:16','2025-11-01 11:27:16'),(412,177,12,1,40000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(413,177,14,1,40000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(414,177,19,1,120000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(415,177,20,1,130000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(416,177,22,2,18000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(417,177,23,1,18000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(418,177,24,3,22000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(419,177,25,1,18000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(420,177,26,1,25000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(421,177,27,1,150000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(422,177,28,1,60000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(423,177,29,1,220000,'2025-11-01 11:33:35','2025-11-01 11:33:35'),(427,178,27,1,150000,'2025-11-07 10:44:22','2025-11-07 10:44:22'),(428,178,28,1,60000,'2025-11-07 10:44:22','2025-11-07 10:44:22'),(429,178,29,1,220000,'2025-11-07 10:44:22','2025-11-07 10:44:22'),(430,178,32,1,19000,'2025-11-07 10:44:22','2025-11-07 10:44:22'),(431,179,29,1,220000,'2025-11-13 07:55:37','2025-11-13 07:55:37'),(432,180,29,1,220000,'2025-11-13 07:55:38','2025-11-13 07:55:38'),(433,181,29,1,220000,'2025-11-13 07:55:40','2025-11-13 07:55:40'),(435,182,29,1,220000,'2025-11-13 07:58:15','2025-11-13 07:58:15'),(436,182,28,1,60000,'2025-11-13 07:58:15','2025-11-13 07:58:15');
/*!40000 ALTER TABLE `reservation_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_code` varchar(50) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `number_change` tinyint(1) NOT NULL DEFAULT 1,
  `table_id` int(11) DEFAULT NULL,
  `promotion_id` int(11) DEFAULT NULL,
  `fullname` varchar(255) NOT NULL,
  `tel` varchar(15) NOT NULL,
  `email` varchar(60) DEFAULT NULL,
  `reservation_date` datetime NOT NULL,
  `party_size` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `total_amount` int(11) DEFAULT NULL,
  `deposit` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `momo_order_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `promotion_id` (`promotion_id`),
  KEY `table_id` (`table_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `fk_table_id` FOREIGN KEY (`table_id`) REFERENCES `tables` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=183 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES (174,'HS38639780',44,1,42,NULL,'Hiếu Hoàng','0977011321','hoangxuanhieu0301@gmail.com','2025-11-01 21:03:00',2,'',20900,6270,2,'2025-11-01 10:03:21','2025-11-01 11:29:55',NULL),(175,'HS78184341',45,1,50,NULL,'Lee Jon See','0977011322','phonglk4321@gmail.com','2025-11-01 21:07:00',5,'',27500,8250,3,'2025-11-01 10:09:06','2025-11-01 10:09:06',NULL),(176,'HS79286090',45,2,54,5,'Lee Jon See','0977011322','phonglk4321@gmail.com','2025-11-01 21:23:00',8,'',504000,135000,4,'2025-11-01 11:24:23','2025-11-01 11:27:20',NULL),(177,'HS48961281',45,1,46,NULL,'Lee Jon See','0977011322','phonglk4321@gmail.com','2025-11-01 21:27:00',3,'',1015300,304590,1,'2025-11-01 11:33:35','2025-11-01 11:33:35',NULL),(178,'HS61671423',44,2,42,NULL,'Hiếu Hoàng','0977011321','hoangxuanhieu0301@gmail.com','2025-11-07 20:26:00',2,'',493900,141900,3,'2025-11-07 09:41:21','2025-11-07 09:41:21',NULL),(179,'HS20918266',44,1,42,5,'Hiếu Hoàng','0977011322','hoangxuanhieu0301@gmail.com','2025-11-13 17:54:00',2,'',198000,59400,3,'2025-11-13 07:55:37','2025-11-13 07:55:37',NULL),(180,'HS20918266',44,1,42,5,'Hiếu Hoàng','0977011322','hoangxuanhieu0301@gmail.com','2025-11-13 17:54:00',2,'',198000,59400,3,'2025-11-13 07:55:38','2025-11-13 07:55:38',NULL),(181,'HS20918266',44,1,42,5,'Hiếu Hoàng','0977011322','hoangxuanhieu0301@gmail.com','2025-11-13 17:54:00',2,'',198000,59400,3,'2025-11-13 07:55:40','2025-11-13 07:55:40',NULL),(182,'HS20918266',44,2,42,5,'Hiếu Hoàng','0977011322','hoangxuanhieu0301@gmail.com','2025-11-13 17:54:00',2,'',252000,59400,3,'2025-11-13 07:55:47','2025-11-13 07:55:47',NULL);
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `role_id` (`role_id`),
  KEY `permission_id` (`permission_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1130 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permissions`
--

LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` VALUES (1,5,8),(2,5,7),(3,5,9),(4,5,6),(5,5,10),(6,5,11),(7,5,12),(8,5,13),(61,3,1),(62,3,2),(63,3,3),(64,3,4),(65,3,5),(147,8,1),(148,8,2),(149,8,3),(150,8,4),(151,8,5),(152,8,6),(153,8,7),(154,8,8),(155,8,9),(156,8,10),(157,8,11),(158,8,12),(159,8,13),(160,8,14),(161,8,15),(162,8,16),(163,8,17),(164,8,18),(165,8,19),(166,8,20),(167,8,21),(168,8,22),(169,8,23),(170,8,24),(171,8,25),(172,8,26),(173,8,27),(174,8,28),(175,8,29),(176,8,30),(177,8,31),(178,8,32),(179,8,33),(180,8,34),(181,8,35),(182,8,36),(183,8,37),(184,8,38),(185,8,39),(186,8,40),(187,8,41),(188,8,42),(189,8,43),(190,8,44),(191,8,45),(192,8,46),(193,8,47),(194,8,48),(195,8,49),(196,8,50),(197,8,51),(198,8,52),(199,8,53),(200,8,54),(201,8,55),(202,8,56),(203,8,57),(204,8,58),(205,8,59),(206,8,60),(207,8,61),(208,8,62),(209,8,63),(210,8,64),(211,8,65),(212,8,66),(213,8,67),(214,8,68),(215,8,69),(216,8,70),(771,4,7),(772,4,8),(773,4,9),(774,4,10),(775,4,4),(776,1,2),(777,1,3),(778,1,34),(779,1,6),(780,1,7),(781,1,8),(782,1,21),(783,1,22),(784,1,23),(785,1,24),(786,1,25),(787,1,70),(788,1,9),(789,1,10),(790,1,1),(791,1,4),(792,1,5),(793,1,14),(794,1,59),(795,1,28),(796,1,29),(797,1,60),(798,1,61),(799,1,62),(800,1,63),(801,1,68),(802,1,65),(803,1,66),(804,1,19),(805,1,36),(806,1,11),(807,1,12),(808,1,13),(809,1,16),(810,1,17),(811,1,18),(812,1,26),(813,1,27),(814,1,31),(815,1,32),(816,1,33),(817,1,58),(818,1,67),(819,10,1),(820,10,2),(821,10,3),(822,10,4),(823,10,5),(824,10,6),(825,10,7),(826,10,8),(827,10,9),(828,10,10),(829,10,11),(830,10,12),(831,10,13),(832,10,14),(833,10,16),(834,10,17),(835,10,18),(836,10,19),(837,10,21),(838,10,22),(839,10,23),(840,10,24),(841,10,25),(842,10,26),(843,10,27),(844,10,28),(845,10,29),(846,10,31),(847,10,32),(848,10,33),(849,10,34),(850,10,36),(851,10,58),(852,10,59),(853,10,60),(854,10,61),(855,10,62),(856,10,63),(857,10,65),(858,10,66),(859,10,67),(860,10,68),(861,10,70),(862,9,70),(869,12,70),(1118,11,2),(1119,11,4),(1128,13,2),(1129,13,4);
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `permissions` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Quản trị viên',NULL,'Không có mô tả','2025-10-19 02:19:19','2025-10-19 02:19:19'),(3,'Quản trị sản phẩm',NULL,'Không có mô tả','2025-10-19 02:19:19','2025-10-19 02:19:19'),(4,'Quản trị danh mục sản phẩm',NULL,'Không có mô tả','2025-10-19 02:19:19','2025-10-19 02:19:19'),(8,'CHỦ NHÀ HÀNG',NULL,'','2025-10-19 02:19:19','2025-10-19 02:19:19'),(9,'Tư vấn viên',NULL,'','2025-10-19 02:19:19','2025-10-19 02:19:19'),(10,'Super Admin',NULL,'Đây là Admin có quyền hạn cao nhất','2025-10-19 02:19:19','2025-10-19 02:19:19'),(11,'Nhân Viên',NULL,'','2025-10-19 02:19:19','2025-10-19 02:19:19'),(12,'Nhân viên tư nhân tư vấn',NULL,'Chức năng này để cho nhân viên chỉ để tư vấn cho khách hàng','2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tables`
--

DROP TABLE IF EXISTS `tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tables` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `number` int(11) NOT NULL,
  `capacity` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `number` (`number`),
  UNIQUE KEY `number_2` (`number`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tables`
--

LOCK TABLES `tables` WRITE;
/*!40000 ALTER TABLE `tables` DISABLE KEYS */;
INSERT INTO `tables` VALUES (42,1,2,0,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(43,2,2,0,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(44,3,2,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(45,4,2,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(46,5,4,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(47,6,4,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(48,7,4,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(49,8,4,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(50,9,6,0,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(51,10,6,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(52,11,6,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(53,12,6,1,'2025-10-19 02:19:19','2025-10-19 02:19:19'),(54,13,8,0,'2025-10-19 02:19:19','2025-10-19 02:19:19');
/*!40000 ALTER TABLE `tables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fullname` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `tel` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  `user_type` enum('Khách Hàng','Nhân Viên') NOT NULL,
  `salary` int(11) DEFAULT NULL,
  `resetToken` varchar(255) DEFAULT NULL,
  `resetTokenExpiration` bigint(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `role_id` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (13,'ADMIN','ADMIN','https://lh3.googleusercontent.com/a/ACg8ocIkKB0klmY54VZIiWi02XvGoXsGIDRB9qCY-2Qbc-lRN2F0N0Q=s96-c','admin@gmail.com','0987654321','123, Phường Phúc Tân, Quận Hoàn Kiếm, Thành phố Hà Nội','$2b$10$lajWgfgdIGiPXE4tad0cmeC1/pP2XJy2ViEERokNT0EHV2FfgTfsW',1,1,'Nhân Viên',NULL,NULL,NULL,'2025-10-19 02:19:19','2025-11-15 05:55:49'),(19,'Nguyễn Văn B',NULL,'https://lh3.googleusercontent.com/a/ACg8ocIkKB0klmY54VZIiWi02XvGoXsGIDRB9qCY-2Qbc-lRN2F0N0Q=s96-c','abc1@gmail.com','0987654322','123, Phường Phúc Tân, Quận Hoàn Kiếm, Thành phố Hà Nội','$2b$10$lajWgfgdIGiPXE4tad0cmeC1/pP2XJy2ViEERokNT0EHV2FfgTfsW',NULL,1,'Khách Hàng',NULL,NULL,NULL,'2025-10-19 02:19:19','2025-11-15 05:55:49'),(34,'Nguyễn Văn C',NULL,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2Fhero.png?alt=media&token=7086460b-837e-4d6c-b38e-dff9dbb168cd','abc2@gmail.com','0987654323','123, Phường Phúc Tân, Quận Hoàn Kiếm, Thành phố Hà Nội','$2b$10$lajWgfgdIGiPXE4tad0cmeC1/pP2XJy2ViEERokNT0EHV2FfgTfsW',NULL,1,'Nhân Viên',NULL,NULL,NULL,'2025-10-19 02:19:19','2025-11-15 05:55:49'),(37,'Nguyễn Văn D','tuan','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2F1377044.jpg?alt=media&token=33c1e51f-be4e-441c-93a1-1d61b3805620','abc3@gmail.com','0987654324','123, Phường Phúc Tân, Quận Hoàn Kiếm, Thành phố Hà Nội','$2b$10$lajWgfgdIGiPXE4tad0cmeC1/pP2XJy2ViEERokNT0EHV2FfgTfsW',13,1,'Nhân Viên',NULL,NULL,NULL,'2025-10-19 02:19:19','2025-11-15 05:55:49'),(38,'Nguyễn Văn E',NULL,'https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2FDonut.png?alt=media&token=21a4ec94-5c8e-414e-8946-0d65145e7f7a','abc4@gmail.com','0987654325','123, Phường Phúc Tân, Quận Hoàn Kiếm, Thành phố Hà Nội','$2b$10$lajWgfgdIGiPXE4tad0cmeC1/pP2XJy2ViEERokNT0EHV2FfgTfsW',NULL,1,'Nhân Viên',NULL,NULL,NULL,'2025-10-19 02:19:19','2025-11-15 05:55:49'),(39,'Nguyễn Văn F','trangnq','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2FDonut.png?alt=media&token=21a4ec94-5c8e-414e-8946-0d65145e7f7a','abc5@gmail.com','0987654326','123, Phường Phúc Tân, Quận Hoàn Kiếm, Thành phố Hà Nội','$2b$10$lajWgfgdIGiPXE4tad0cmeC1/pP2XJy2ViEERokNT0EHV2FfgTfsW',10,1,'Nhân Viên',3000000,NULL,NULL,'2025-10-19 02:19:19','2025-11-15 05:55:49'),(44,'Trần Văn Mạnh',NULL,'https://lh3.googleusercontent.com/a/ACg8ocLtHecCv7YvcnVcOmVbb2Q3MaU2R3t7Sz6ra63ukQ5H2dfX4w=s96-c','tranhvanmanh@gmail.com','','','',NULL,1,'Khách Hàng',NULL,'30def746bc56aff9505427e324460cc028461c0e',1762509363618,'2025-10-19 02:19:19','2025-11-15 05:55:49'),(45,'Lee Jon See','superadmin','https://firebasestorage.googleapis.com/v0/b/huong-sen-restaurant.appspot.com/o/images%2FUntitled.png?alt=media&token=89762bd2-0477-4263-a107-b804d4b8ab9f','phonglk4321@gmail.com','0977011322','123, Phường Phúc Tân, Quận Hoàn Kiếm, Thành phố Hà Nội','$2b$10$lajWgfgdIGiPXE4tad0cmeC1/pP2XJy2ViEERokNT0EHV2FfgTfsW',NULL,1,'Khách Hàng',NULL,NULL,NULL,'2025-10-19 02:19:19','2025-11-01 11:32:45');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database '3anhem'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-15 12:56:59
