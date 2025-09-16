<?php
session_start();
ob_start(); // Bắt đầu bộ đệm đầu ra

include '../../config/database.php';
include '../../Connection/connection.php';

// Kiểm tra nếu form đã submit
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = $_POST['name'];
    $details = $_POST['details'];
    $link = $_POST['link'];
    $danhmuc = $_POST['category'];
    $image = basename($_FILES["imagetemplate"]["name"]);
    $target_dir = "../uploads/";
    $target_file = $target_dir . $image;

    // Kiểm tra và di chuyển file upload
    if (move_uploaded_file($_FILES["imagetemplate"]["tmp_name"], $target_file)) {
        // Truy vấn lấy ID danh mục
        $query = "SELECT `id_danhmuc` FROM `danhmuc` WHERE `ten_dm` = ?";
        $stmt = mysqli_prepare($conn, $query);
        mysqli_stmt_bind_param($stmt, "s", $danhmuc);
        mysqli_stmt_execute($stmt);
        $result1 = mysqli_stmt_get_result($stmt);

        if ($result1 && mysqli_num_rows($result1) > 0) {
            $row = mysqli_fetch_assoc($result1);
            $id = $row['id_danhmuc'];

            // Thêm sách vào database
            $addtemplate = "INSERT INTO `book` (`ten_book`, `mo_ta`, `link`, `anh`, `id_danhmuc`) 
                            VALUES (?, ?, ?, ?, ?)";
            $stmt2 = mysqli_prepare($conn, $addtemplate);
            mysqli_stmt_bind_param($stmt2, "ssssi", $name, $details, $link, $image, $id);
            $result = mysqli_stmt_execute($stmt2);

            if ($result) {
                header('Location: ../Admin/themsach.php?success=1');
                exit();
            } else {
                echo "Lỗi khi thêm sách: " . mysqli_error($conn);
            }
        } else {
            echo "Lỗi: Không tìm thấy danh mục.";
        }
    } else {
        echo "Lỗi khi tải lên hình ảnh.";
    }
}
ob_end_flush(); // Kết thúc bộ đệm đầu ra
?>
