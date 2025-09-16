-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th2 23, 2025 lúc 11:13 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `creatory`
--
create database `creatory`;
use `creatory`;
-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `book`
--

CREATE TABLE `book` (
  `id_book` int(11) NOT NULL,
  `ten_book` varchar(255) NOT NULL,
  `mo_ta` text DEFAULT NULL,
  `link` varchar(255) NOT NULL,
  `anh` varchar(255) NOT NULL,
  `id_danhmuc` int(11) DEFAULT NULL,
  `tong_luottruycap` int(11) DEFAULT 0,
  `tong_luottai` int(11) DEFAULT 0,
  `tong_luotdanhgia` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `book`
--

INSERT INTO `book` (`id_book`, `ten_book`, `mo_ta`, `link`, `anh`, `id_danhmuc`, `tong_luottruycap`, `tong_luottai`, `tong_luotdanhgia`) VALUES
(21, 'Ông già và biển cả', 'Tác phẩm này được viết theo thể loại truyện viễn tưởng và được nhiều người đọc biết đến với nguyên lý “tảng băng trôi” với lý thuyết là một phần nổi - bảy phần chìm. Câu chuyện xoay quanh về cuộc đối đầu không cân sức giữa ông lão đánh cá và con cá hung dữ giữa biển khơi. Ernest Hemingway được biết đến là tiểu thuyết gia người Mỹ, một nhà báo và là nhà viết truyện ngắn. Sau nhiều cống hiến đến ngành văn học thế giới, Hemingway đã cho ra rất nhiều các tác phẩm nổi tiếng để lại tiếng vang trong suốt thời gian dài như Giã từ vũ khí, Chuông nguyện hồn ai và trong số đó nổi tiếng hơn cả là Ông già và biển cả, với giải Nobel văn học 1954. Ông già và biển cả là tác phẩm mang giá trị tri thức vượt thời gian, bên cạnh những triết lý sâu sắc trong câu chuyện mà phải đọc để cảm nhận được hết, quyển sách còn cho thấy được những nỗ lực phi thường của con người trước thiên nhiên qua hình ảnh ông lão đánh cá và con cá hung tợn.', 'https://hoavouu.com/images/file/NtM19mAx0QgQAAwL/ong-gia-va-bien-ca-ernest-hemingway.pdf', 'Ông già và biển cả.jpg', 1, 0, 0, 0),
(22, 'Chúa tể của những chiếc nhẫn - Tập 1', 'Chúa tể của những chiếc nhẫn là quyển sách được viết bởi đại thi hào J.R.R Tolkien vào năm 1954. Câu chuyện xoay quanh về thế giới giả tưởng có tên là Middle Earth (vùng Trung Địa). Tại đây chính là nơi sinh sống và tồn tại của nhiều giống loài đặc biệt khác nhau cùng chung mục đích tiêu diệt Chúa tể bóng tối, tìm lại công lý cho chính mình. J.R.R Tolkien tên đầy đủ là John Ronald Reuel Tolkien là một nhà văn, tiểu thuyết gia, và giáo sư người Anh, được công chúng biết đến nhiều nhất qua các tác phẩm Anh chàng Hobbit và Chúa tể những chiếc nhẫn. Chúa tể của những chiếc nhẫn là một trong những đầu sách hay nhất mà bạn nên đọc một lần. Qua 7 cuốn sách giả tưởng của J.R.R Tolkien bạn sẽ có cảm giác như được sống trong một thế giới huyền bí, chiến đấu chống lại Chúa tể bóng tối.', 'https://drive.google.com/file/d/1ao8FC6ytkz85ygjqZe3cP1PCo5s0_gu4/view?usp=sharing', 'Chúa tể của những chiếc nhẫn.jpg', 1, 4, 1, 0),
(23, 'Hoàng Tử Bé', 'Hoàng tử bé được Antoine de Saint-Exupéry ra mắt vào đầu năm 1943, ban đầu cuốn sách này hướng đến những đối tượng trẻ nhỏ, thế nhưng đồng thời sách cũng rất thu hút độc giả trưởng thành. Nội dung tác phẩm đơn giản, dễ tiếp cận, nói về chàng hoàng tử nhỏ ở trên một hòn thiên thạch tí hon, thế nhưng lại vô cùng sâu sắc, khiến người đọc phải chiêm nghiệm những ý nghĩa trong cuốn sách. Antoine de Saint-Exupéry 29 tháng 6, 1900, tại Lyon, Pháp, ông là một nhà văn và phi công nổi tiếng đương thời. Qua nhiều cống hiến cho nền văn học thế giới, Antoine de Saint-Exupéry đã có cho mình nhiều giải thưởng danh giá như Giải thưởng lớn cho Tiểu thuyết của Viện Hàn Lâm Pháp, Giải thưởng Sách quốc gia Mỹ cho thể loại Phi hư cấu,... Khi đọc quyển sách này bạn sẽ có được những phút giây thư giãn vô cùng, sách được viết theo cốt truyện đơn giản, đáng yêu, nhẹ nhàng. Nhưng qua đó bạn cũng sẽ có những phút giây chiêm nghiệm những thông điệp sâu sắc mà tác giả muốn gửi gắm.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-hoang-tu-be.pdf', 'Hoàng tử bé.jpg', 1, 0, 0, 0),
(24, 'Số Đỏ', 'Số đỏ là tác phẩm văn học đình đám của Việt Nam mà bạn không nên bỏ qua, tác phẩm truyện dài 20 chương xoay quanh nhân vật Xuân tóc đỏ với rất nhiều tình huống may mắn giúp hắn được gia nhập vào xã hội thượng lưu lúc bấy giờ. Qua đó cho người đọc thấy một cái xã hội tư sản thành thị ở Việt Nam thối nát đương thời, chạy theo lối sống văn minh “rởm” hết sức lố lăng và phi đạo đức. Tác giả đã mượn lối văn trào phúng nhằm đả kích, phê phán cay độc các phong trào lối sống nửa vời, trụy lạc, chà đạp trắng trợn lên mọi nề nếp đạo đức truyền thống. Vũ Trọng Phụng sinh ngày 20/10/1912, tại Hà Nội. Ông là nhà văn, nhà báo nổi tiếng của Việt Nam vào đầu thế kỷ 20. Tuy mới cầm bút 1 thời gian ngắn, Vũ Trọng Phụng đã cho ra rất nhiều tác phẩm có giá trị trong đó có Làm đĩ, Số đỏ… Là nhà văn tiêu biểu đi theo trường phái trào phúng, những câu chuyện được Vũ Trọng Phụng viết lên luôn mang cho người đọc cảm giác rất đời, rất thực tế, hài hước nhưng lại không kém phần gay gắt. Số đỏ là tác phẩm thời đại của nền văn học Việt Nam, Số đỏ Vũ Trọng Phụng sẽ một lần nữa đưa độc giả quay về xã hội tư bản thối nát, mà qua đó ta sẽ thấy được lối sống giả tạo, lố lăng của tầng lớp thượng lưu thời bấy giờ.', 'https://hodactuc.wordpress.com/wp-content/uploads/2009/09/vutrongphungtdsodo.pdf', 'Số đỏ.jpg', 1, 0, 0, 0),
(25, 'Sherlock Holmes ', 'Sherlock Holmes là tiểu thuyết trinh thám kinh điển xoay quanh nhân vật cùng tên. Sherlock Holmes trong truyện là một thám tử nổi tiếng với biệt tài phá án thần kỳ, nhạy bén. Truyện được dẫn dắt dưới lời kể của bác sĩ Watson - trợ lý Sherlock Holmes. Tiểu thuyết gồm nhiều phần, mỗi phần là một vụ án mà cả hai đã tham gia. Arthur Conan Doyle sinh ngày 22/05/1859 là nhà văn người Scotland. Ông được nhiều người biết đến là tác giả của bộ tiểu thuyết đình đám Sherlock Holmes. Sau những cống hiến to lớn của mình đến nền văn học thế giới, tác phẩm Sherlock Holmes của ông đã trở thành tác phẩm trinh thám thế kỷ được nhiều người đón nhận. Nếu bạn là người đam mê các tác phẩm tiểu thuyết, phá án thì bạn không thể bỏ qua Sherlock Holmes, khi đọc truyện, bạn sẽ được thưởng thức biệt tài phá án đỉnh cao, có 1 không 2 của thám tử Sherlock Holmes.', 'https://trinhxuanhanhblog.wordpress.com/wp-content/uploads/2018/04/sherlock-holmes-toan-tap-arthur-conan-doyle.pdf', 'Sherlock Holmes.jpg', 4, 0, 0, 0),
(26, 'Bắt trẻ đồng xanh', 'Tác phẩm kể lại câu chuyện của nhân vật chính, Holden Caulfield, trong những ngày cậu ở thành phố New York sau khi bị đuổi học khỏi trường dự bị đại học Pencey Prep. Holden không thích cái gì cả, cậu chỉ muốn đứng trên mép vực của một cánh đồng bao la, để trông chừng lũ trẻ con đang chơi đùa. Holden chán ghét mọi thứ, cậu lan man, lảm nhảm hàng giờ về những thói hư, tật xấu, những trò giả dối tầm thường mà người đời đang diễn cho nhau xem. Holden thô thiển, tục tĩu và chẳng tuân theo khuôn mẫu nào của cuộc sống, cậu cứ là chính cậu thôi. Bắt Trẻ Đồng Xanh đã mượn suy nghĩ của một chàng trai trẻ để nhìn về cuộc sống một cách hài hước và thông minh. Ngôn từ đơn giản, đôi khi rất thô tục thể hiện con người nhân vật, cuốn sách đi vào lòng người bởi những triết lý giản đơn vẫn đang hiện hữu từng ngày trong cuộc sống. Và rồi sẽ đọng lại trong lòng người đọc một ý nghĩ tưởng như đã quên mất từ lâu: Mình là chính mình. Jerome David Salinger (J.D Salinger) là một nhà văn người Mỹ, sinh ngày 1/1/1919, nổi tiếng với cuốn sách Bắt trẻ đồng xanh. Bắt trẻ đồng xanh mượn góc nhìn hóm hỉnh, thực tế của một chàng trai nhỏ tuổi về cuộc sống xung quanh. Khi đọc sách bạn sẽ có được những phút giây thư giãn và được trải nghiệm thêm nhiều góc nhìn thú vị trong cuộc sống và con người.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-bat-tre-dong-xanh.pdf', 'bắt trẻ đồng xanh.jpg', 1, 0, 0, 0),
(27, 'Không gia đình', 'Không gia đình câu chuyện kể về hành trình sống đầy gian nan của đứa trẻ không gia đình Remy. Trong truyện em phải tự lực mưu sinh, gian khổ, trải qua mọi nghề để tự nuôi sống cho bản thân mình. Hector Malot là nhà văn nổi tiếng người Pháp, các tiểu thuyết của ông được nhiều thế hệ độc giả trên thế giới yêu mến. Ông sinh năm 1830 tại La Bouille, miền Tây nước Pháp. Cả cuộc đời ông đã mang lại cho đầu sách thế giới 70 tác phẩm văn học lớn nhỏ. Không gia đình là tác phẩm nghệ thuật giàu tính nhân văn được viết bởi Hector Malot, qua đây ông đã tái hiện lại cuộc sống khổ cực của cô gái nhỏ không gia đình- Remy. Bên cạnh đó, nhân vật Remy tái hiện lại trong trang sách một sức sống phi thường, vượt qua mọi nghịch cảnh.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-khong-gia-dinh.pdf', 'Không gia đình.jpg', 1, 0, 0, 0),
(28, 'Ngày xưa có một con bò', 'Đây là một cuốn sách có thể tạo cảm hứng thật sự cho bất kỳ ai. Khởi đầu bằng một câu chuyện mang tính ngụ ngôn vừa ngắn gọn, vừa dễ hiểu, cuốn sách rút ra một bài học sâu sắc nhưng thật đơn giản cho những ai vẫn đang vật lộn tìm kiếm thành công ở đời: những lời bao biện, viện cớ, đổ lỗi chẳng bao giờ giúp được chúng ta thành công hơn; ngược lại, dám dũng cảm đối mặt với sự trì trệ của mình để sẵn sàng tìm ra giải pháp mới là con đường tiến lên bền vững. Nổi bật lên là hình ảnh con bò hóm hỉnh, ẩn dụ cho những thói xấu, những lời nói dối bản thân mà chúng ta thốt ra hàng ngày. Nhờ hình ảnh này mà cuốn sách trở nên đầy màu sắc, nhẹ nhàng như một câu chuyện nhỏ cho ngày cuối tuần. Với hình tượng ẩn dụ là con bò, tượng trưng cho những kiểu biện bạch dễ dãi trước khó khăn, tác giả giải thích rất rõ ràng từng loại bò mà mỗi chúng ta đều có, cùng với những cách phân biệt và tiêu diệt chúng.  Vì thế, nếu bạn đang tạo dựng cho mình thói quen đọc sách hay cần tìm một câu chuyện hay ho vào buổi trà chiều thì Ngày xưa có một con bò chính là sự lựa chọn phù hợp.', 'https://file.nhasachmienphi.com/nhasachmienphi-ngay-xua-co-mot-con-bo-camilo-cruz1633173535.pdf', 'Ngày xưa có một con bò.jpg', 3, 0, 0, 0),
(29, 'Mặc Kệ Thiên Hạ – Sống Như Người Nhật', 'Dành cho những ai muốn được sống là chính mình, cuộc đời của mình, tuổi trẻ của mình. Đã đến lúc bạn nên dừng tìm kiếm sự an ủi ở người khác, hoặc chờ đợi sự giúp đỡ từ một ai đó. Bởi an ủi hay giúp đỡ về mặt cảm xúc đôi khi giống như con dao hai lưỡi. Nó có thể giúp bạn chống đỡ lo âu hay muộn phiền nhất thời, nhưng lại đẩy bạn chìm sâu hơn vào những cảm xúc tiêu cực đó. Giống như một đứa trẻ khi vấp ngã, bạn mong đợi một sự xoa dịu từ người lớn, mà quên mất rằng sự “hỗ trợ” ấy chỉ càng khiến bạn mãi chẳng thể nào “biết đi”. Và Mặc hệ thiên hạ, sống như người Nhật chính là cuốn sách dành cho những người muốn đi bằng chính đôi chân mình. Dành cho những người muốn gạt bỏ những nỗi sợ bởi chính tay mình, chứ không cầu cứu bất kì sự trợ giúp nào. Hãy thử sống một ngày “mặc kệ thiên hạ”, mặc kệ những lời nhận xét từ người khác. Hãy thử sống một ngày bạn cho phép mình từ bỏ, từ bỏ những thứ khó khăn, ngổn ngang lo lắng. Hãy thử sống một ngày bạn trân trọng mọi cung bậc cảm xúc bên trong con người bạn.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-mac-ke-thien-ha-song-nhu-nguoi-nhat.pdf', 'mặc kệ thiên hạ sông snhuw người nhật.jpg', 3, 0, 0, 0),
(30, 'Dám Bị Ghét', 'Dưới hình thức một cuộc đối thoại giữa Chàng thanh niên và Triết gia, cuốn sách trình bày một cách sinh động và hấp dẫn những nét chính trong tư tưởng của nhà tâm lý học Alfred Adler, người được mệnh danh là một trong “ba người khổng lồ của tâm lý học hiện đại”, sánh ngang với Freud và Jung. Khác với Freud cho rằng quá khứ và hoàn cảnh là động lực làm nên con người ta của hiện tại, Adler chủ trương “cuộc đời ta là do ta lựa chọn”, và tâm lý học Adler được gọi là “tâm lý học của lòng can đảm”.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-dam-bi-ghet.pdf', 'Dám bị ghét.jpg', 3, 0, 0, 0),
(31, 'Kỹ năng đi trước đam mê', 'Trong quyển sách Kỹ Năng Đi Trước Đam Mê, Cal Newport lột trần niềm tin từ trước đến nay rằng ta nên “theo đuổi đam mê.” Niềm tin sáo rỗng này không những sai sót ở chỗ là những đam mê tồn tại sẵn có thường hiếm hoi và không liên quan gì lắm đến việc hầu hết mọi người cuối cùng cũng yêu thích công việc họ làm, mà nó còn có thể gây nguy hiểm, sinh ra cảm giác lo lắng và hiện tượng nhảy việc liên miên. Sau khi đưa ra dẫn chứng chống lại niềm tin vào đam mê, Newport bắt đầu cuộc hành trình khám phá thực tế là mọi người trở nên yêu thích công việc họ làm như thế nào. Dành thời gian tiếp xúc với những người nông dân trên trang trại, các nhà đầu tư mạo hiểm, những người viết kịch bản, các lập trình viên máy tính hành nghề tự do, và những người cho biết mình tìm thấy cảm giác mãn nguyện từ công việc, Newport phát hiện ra những chiến lược họ đã áp dụng và những cạm bẫy họ đã né tránh trong quá trình phát triển sự nghiệp hấp dẫn của mình. Anh tiết lộ rằng việc đi tìm một nghề nghiệp phù hợp với một đam mê tồn tại sẵn từ trước là không quan trọng. Đam mê đến sau khi bạn chăm chỉ làm việc để trở nên xuất sắc trong những việc có ích, chứ đam mê không đến trước.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-ky-nang-di-truoc-dam-me.pdf', 'Kỹ năng đi trước đam mê.jpg', 3, 0, 0, 0),
(32, 'Bạn thật sự có tài!', 'Khả năng sáng tạo không phải một loại tài năng thiên bẩm chỉ dành cho một số người đặc biệt, nó là một kỹ năng bất cứ ai cũng có thể học hỏi. Dựa trên nền tảng đó, tác giả – một chuyên gia huấn luyện và cũng là một giáo sư của Đại học Stanford sẽ giúp độc giả hiểu đúng hơn về sự sáng tạo. Cùng với việc làm rõ bản chất của sáng tạo, bà còn cung cấp cho độc giả nhiều ví dụ cực kỳ thú vị về những ý tưởng đột phát ở khắp mọi nơi, trong đó có những công ty nổi tiếng như Google, Pixar, Facebook, IDEO…  Ngoài ra, dựa trên rất nhiều bài tập và tình huống thực tế thú vị trong quá trình bà làm việc ở Stanford, Tina Seelig đã giới thiệu với chúng ta trong cuốn sách này nhiều công cụ và phương pháp để nâng cao khả năng sáng tạo.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-ban-that-su-co-tai.pdf', 'Bạn thật sự có tài.jpg', 3, 0, 0, 0),
(33, 'Nghệ thuật bán hàng bậc cao', 'Triết lý chứa đựng trong cuốn sách Nghệ thuật bán hàng bậc cao thật đơn giản: “Bạn có thể có được những tất cả mọi thứ trong cuộc sống nếu bạn biết giúp người khác đạt được điều họ muốn”, thậm chí còn đúng đắn và cần thiết hơn trong cuộc sống hiện nay so với thời kỳ khi cuốn Nghệ Thuật Bán Hàng Bậc Cao được xuất bản lần đầu. Mục tiêu cuả một thương vụ là đảm bảo khách hàng nhận được giá trị tương xứng, nhưng nếu bạn mang đến cho khách hàng những giá trị còn cao hơn giá trị mà lẽ ra họ sẽ nhận được thì không những bạn đã có một thương vụ thành công mà bạn còn có thêm một khách hàng sẵn lòng giúp bạn có thêm nhiều khách hàng khác nữa. Trong cuốn sách kinh doanh này, bạn sẽ có cơ hội làm quen với nhiều người bán hàng sẵn sàng từ bỏ một thương vụ bởi họ biết rằng thương vụ đó không mang lại lợi ích tốt nhất cho khách hàng của mình. Khi đó, bán hàng trở nên giống như thi đấu thể thao, nhà vô địch quần vợt phải biết đánh bóng sao cho anh ta có thể đánh cú tiếp theo hiệu quả hơn, hay các tay gôn kỳ cựu cũng vậy. Nếu nhân viên bán hàng không quan tâm đến việc xây dựng và duy trì mối quan hệ tốt đẹp với khách hàng mà chỉ chăm chăm kiếm tiền từ túi người khác thì đảm bảo rằng họ sẽ nhanh chóng bị đào thải khỏi nghề này.', 'https://file.nhasachmienphi.com/nhasachmienphi-nghe-thuat-ban-hang-bac-cao1633612805.pdf', 'Nghệ thuật bán hàng bậc cao.jpg', 2, 0, 0, 0),
(34, '72 thuật tấn công tâm lý trong bán lẻ', 'Bộ công cụ 72 thuật tấn công tâm lý trong bán lẻ này sẽ đáp án thích hợp nhất giúp bạn tháo gỡ những khó khăn của mình. Rồi bạn sẽ thấy câu trả lời cho câu trả lời trên đơn giản đến không ngờ – đó là khả năng nắm bắt tâm lý khách hàng. Như tất cả chúng ta đều biết, trong mọi thương vụ luôn tiềm ẩn lợi ích chính mà khách hàng tìm kiếm cũng như lý do khiến khách hàng từ chối mua, việc của người bán hàng là tìm ra lợi ích và lý do phản đối để thuyết phục khách hàng chọn sản phẩm của mình. Được biên soạn dựa trên những tài liệu giá trị, các tình huống và ví dụ minh họa thực tế điển hình trong quá trình bán hàng, cuốn sách sẽ giúp bạn “khai thông” tâm lý của khách hàng cũng như của chính bạn để trở nên năng động, chủ động, không e ngại bị khách hàng từ chối, vững vàng về quan điểm, quyết tâm theo đuổi mục đích – như một nhân viên bán hàng tài năng! Một nhân viên bán hàng thành công nhất định phải là một nhà tâm lý học vĩ đại, họ phải lên kế hoạch tỉ mỉ và kỹ lưỡng để sẵn sàng trao đổi và giao tiếp với khách hàng. Giao dịch thành công hay không phần lớn phụ thuộc vào khả năng thấu hiểu tâm lý và nhu cầu của khách hàng.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-72-thuat-tan-cong-tam-ly-trong-ban-le.pdf', '72 thuật tấn công tâm lý.jpg', 2, 1, 0, 0),
(35, '301 Câu Đàm Thoại Tiếng Hoa', 'CSDL Sách CSDL Sách 100% 12 C31  Giáo trình 301 Câu Đàm Thoại Tiếng Hoa được xuất bản lần đầu tiên vào năm 1990. Năm 1998, sách được chỉnh sửa, tái bản và được xếp vào hệ thống giáo trình tiếng Trung Quốc dành cho người ngước ngoài (tủ sách tinh hoa) của trường Đại học ngôn ngữ Bắc Kinh. Giáo trình 301 Câu Đàm Thoại Tiếng Hoa với các bảng chú thích bằng tiếng Anh, Pháp, Hàn, Nhật đã được tái bản nhiều lần và được độc giả khắp mọi nơi đón nhận nồng nhiệt, số lượng tiêu thụ lên đến hơn ba trăm ngàn bộ.       	 Giáo trình 301 Câu Đàm Thoại Tiếng Hoa được xuất bản lần đầu tiên vào năm 1990. Năm 1998, sách được chỉnh sửa, tái bản và được xếp vào hệ thống giáo trình tiếng Trung Quốc dành cho người ngước ngoài (tủ sách tinh hoa) của trường Đại học ngôn ngữ Bắc Kinh. Giáo trình 301 Câu Đàm Thoại Tiếng Hoa với các bảng chú thích bằng tiếng Anh, Pháp, Hàn, Nhật đã được tái bản nhiều lần và được độc giả khắp mọi nơi đón nhận nồng nhiệt, số lượng tiêu thụ lên đến hơn ba trăm ngàn bộ. Bật chế độ hỗ trợ trình đọc màn hình', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-301-cau-dam-thoai-tieng-hoa.pdf', '301 câu đàm thoại tiếng hoa.jpg', 5, 0, 0, 0),
(36, 'Ngữ Pháp Tiếng Hàn Cơ Bản', 'NGỮ PHÁP CƠ BẢN TIẾNG HÀN của tác giả Lê Huy Khoa, hệ thống một cách đầy đủ, chính xác và khoa học nhất các kiến thức cơ bản về ngữ pháp tiếng Hàn như danh từ, động từ, tính từ… Sách được phân chia theo chủ đề: mỗi chương đề cập đến một hình thức ngữ pháp cơ bản với các đề mục cụ thể như trợ từ, đại danh từ, động từ và tính từ bất quy tắc, thể chủ động… Mỗi chủ đề ngữ pháp ngoài những trình bày về cấu trúc kèm ví dụ minh họa còn có những lưu ý về cách sử dụng và những bài thực hành luyện tập nhằm nâng cao kiến thức của người học. Ngoài ra phần phiên âm trong quyển sách này được sử dụng phiên âm tiếng Việt thay cho phiên âm La tinh để bạn đọc dễ sử dụng hơn. Thêm một ưu điểm nữa của cuốn sách là sự trình bày rõ ràng, dễ học, dễ tra cứu, các câu và từ tiếng Hàn được dịch và chuyển âm sang tiếng Việt dễ hiểu và dễ ứng dụng. Hy vọng cuốn sách này sẽ giúp ích cho tất cả các bạn đang học, nghiên cứu và cần sử dụng ngôn ngữ tiếng Hàn, giúp cho hai dân tộc Việt – Hàn ngày càng gắn bó và hiểu nhau hơn nữa.', 'https://file.nhasachmienphi.com/pdf/nhasachmienphi-ngu-phap-tieng-han-co-ban.pdf', 'Ngữ pháp tiếng Hàn.jpg', 5, 1, 0, 0),
(37, 'Bố Già', 'Bố già là tiểu thuyết nổi tiếng của tiểu thuyết gia người Mỹ Gốc Ý Mario Puzo. Quyển sách là câu chuyện xoay quanh về ông trùm Mafia hàng đầu nước Mỹ, Don Vito Corleone hay còn được biết đến tên gọi khác là Bố Già.  Vốn được biết đến là Mafia có tiếng, ông là mục tiêu của rất nhiều bên thù địch lần lượt tìm cách hãm hại ông, tuy nhiên kết cục của bọn chúng không có gì khác ngoài sự thất bại và bị trừng phạt bởi Bố Già một cách đầy đau đớn. Tuy nhiên, đối với gia đình và người thân thì ông lại là một người sống vô cùng tình cảm, không ngại giúp đỡ mọi người vượt qua khó khăn. Qua câu chuyện được viết nên bởi Mario Puzo, tác giả đã thành công trong việc khắc hoạ lên một ông trùm Mafia thứ thiệt, đầy khí phách lên trang sách của mình. Mario Puzo là một tiểu thuyết gia, nhà biên kịch người Mỹ, được biết đến với hàng loạt các tác phẩm tiểu thuyết về Mafia, đặc biệt là Bố già. Với những đầu tư về chất xám và công sức cho ngành văn học và điện ảnh thế giới, ông đã chuyển thể Bố Già thành một tác phẩm phim với tựa đề cùng tên. Ông đã giành được Giải Oscar cho kịch bản chuyển thể xuất sắc nhất vào giữa những năm 1972 và 1974.', 'https://drive.google.com/file/d/1CIbHPqZj3orrSrFtUVi9A3-eTkwv5YtJ/view?usp=sharing', 'BoGia.jpg', 1, 3, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhgia`
--

CREATE TABLE `danhgia` (
  `id_danhgia` int(11) NOT NULL,
  `id_taikhoan` int(11) NOT NULL,
  `id_book` int(11) NOT NULL,
  `noi_dung` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhmuc`
--

CREATE TABLE `danhmuc` (
  `id_danhmuc` int(11) NOT NULL,
  `ten_dm` varchar(255) NOT NULL,
  `mota_dm` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `danhmuc`
--

INSERT INTO `danhmuc` (`id_danhmuc`, `ten_dm`, `mota_dm`) VALUES
(1, 'Văn học - Tiểu thuyết', 'Bao gồm những tác phẩm văn chương mang tính nghệ thuật cao, phản ánh đời sống con người, xã hội và những giá trị nhân văn sâu sắc. Đây là thể loại sách giúp người đọc đắm chìm vào thế giới của ngôn từ, cảm xúc và suy ngẫm về cuộc sống thông qua những câu chuyện giàu ý nghĩa.'),
(2, 'Sách kinh doanh', 'Những cuốn sách cung cấp kiến thức về quản lý, chiến lược, tài chính, đầu tư, phát triển bản thân và tư duy kinh doanh. Đây là nguồn tài liệu quý giá dành cho doanh nhân, nhà quản lý, sinh viên kinh tế hoặc bất kỳ ai muốn nâng cao kỹ năng trong lĩnh vực kinh doanh.'),
(3, 'Sách tâm lý - kỹ năng', ' Những cuốn sách giúp bạn hiểu rõ hơn về tâm lý con người, cách quản lý cảm xúc, cải thiện giao tiếp và phát triển bản thân. Đây là nguồn tri thức quý giá dành cho những ai mong muốn nâng cao trí tuệ cảm xúc, tăng cường kỹ năng sống và đạt được thành công trong công việc cũng như cuộc sống.'),
(4, 'Sách trinh thám', ' Thể loại văn học tập trung vào các vụ án bí ẩn, điều tra tội phạm và truy tìm sự thật. Những cuốn sách này thường có cốt truyện gay cấn, chứa đầy những nút thắt bất ngờ và yêu cầu người đọc phải suy luận cùng nhân vật chính để tìm ra lời giải.'),
(5, 'Sách ngoại ngữ ', 'Bao gồm các tài liệu giúp người học rèn luyện kỹ năng ngôn ngữ như nghe, nói, đọc, viết, cũng như tìm hiểu về văn hóa và cách sử dụng ngôn ngữ trong thực tế. Đây là công cụ hỗ trợ tuyệt vời cho người học ở mọi trình độ.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `luottai`
--

CREATE TABLE `luottai` (
  `id_luottai` int(11) NOT NULL,
  `id_template` int(11) NOT NULL,
  `id_taikhoan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `muon`
--

CREATE TABLE `muon` (
  `id_muon` int(11) NOT NULL,
  `id_taikhoan` int(11) NOT NULL,
  `id_book` int(11) NOT NULL,
  `borrow_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `return_date` timestamp GENERATED ALWAYS AS (`borrow_date` + interval 30 day) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `taikhoan`
--

CREATE TABLE `taikhoan` (
  `id_taikhoan` int(11) NOT NULL,
  `ho_ten` varchar(255) NOT NULL,
  `gmail` varchar(255) NOT NULL,
  `mat_khau` varchar(255) NOT NULL,
  `gioi_tinh` enum('Nam','Nữ','Khác') NOT NULL,
  `ngay_sinh` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `taikhoan`
--

INSERT INTO `taikhoan` (`id_taikhoan`, `ho_ten`, `gmail`, `mat_khau`, `gioi_tinh`, `ngay_sinh`) VALUES
(1, 'Đào Thị Yến Nhi', 'nhi@gmail.com', '123456', 'Nữ', '2004-01-01'),
(2, 'Nguyễn Thị Phương', 'phương@gmail.com', '123456', 'Nữ', '2004-01-01'),
(3, 'DieuLy', 'vuly@gmail.com', '1111111', 'Nữ', '2025-02-20');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`id_book`),
  ADD KEY `id_danhmuc` (`id_danhmuc`);

--
-- Chỉ mục cho bảng `danhgia`
--
ALTER TABLE `danhgia`
  ADD PRIMARY KEY (`id_danhgia`),
  ADD KEY `id_taikhoan` (`id_taikhoan`),
  ADD KEY `id_template` (`id_book`);

--
-- Chỉ mục cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  ADD PRIMARY KEY (`id_danhmuc`);

--
-- Chỉ mục cho bảng `luottai`
--
ALTER TABLE `luottai`
  ADD PRIMARY KEY (`id_luottai`),
  ADD KEY `id_template` (`id_template`),
  ADD KEY `id_taikhoan` (`id_taikhoan`);

--
-- Chỉ mục cho bảng `muon`
--
ALTER TABLE `muon`
  ADD PRIMARY KEY (`id_muon`),
  ADD KEY `id_taikhoan` (`id_taikhoan`),
  ADD KEY `id_book` (`id_book`);

--
-- Chỉ mục cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD PRIMARY KEY (`id_taikhoan`),
  ADD UNIQUE KEY `gmail` (`gmail`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `book`
--
ALTER TABLE `book`
  MODIFY `id_book` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT cho bảng `danhgia`
--
ALTER TABLE `danhgia`
  MODIFY `id_danhgia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  MODIFY `id_danhmuc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `luottai`
--
ALTER TABLE `luottai`
  MODIFY `id_luottai` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `muon`
--
ALTER TABLE `muon`
  MODIFY `id_muon` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `id_taikhoan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `book`
--
ALTER TABLE `book`
  ADD CONSTRAINT `book_ibfk_2` FOREIGN KEY (`id_danhmuc`) REFERENCES `danhmuc` (`id_danhmuc`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `danhgia`
--
ALTER TABLE `danhgia`
  ADD CONSTRAINT `danhgia_ibfk_1` FOREIGN KEY (`id_taikhoan`) REFERENCES `taikhoan` (`id_taikhoan`) ON DELETE CASCADE,
  ADD CONSTRAINT `danhgia_ibfk_2` FOREIGN KEY (`id_book`) REFERENCES `book` (`id_book`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `luottai`
--
ALTER TABLE `luottai`
  ADD CONSTRAINT `luottai_ibfk_1` FOREIGN KEY (`id_template`) REFERENCES `book` (`id_book`) ON DELETE CASCADE,
  ADD CONSTRAINT `luottai_ibfk_2` FOREIGN KEY (`id_taikhoan`) REFERENCES `taikhoan` (`id_taikhoan`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `muon`
--
ALTER TABLE `muon`
  ADD CONSTRAINT `muon_ibfk_1` FOREIGN KEY (`id_taikhoan`) REFERENCES `taikhoan` (`id_taikhoan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `muon_ibfk_2` FOREIGN KEY (`id_book`) REFERENCES `book` (`id_book`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
