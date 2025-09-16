<?php
session_start();
ob_start(); // Bắt đầu bộ đệm đầu ra

include '../../../config/database.php';
include '../../../Connection/connection.php';

// Kiểm tra nếu có dữ liệu từ form
if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['tensach'], $_POST['mota'], $_POST['link'], $_POST['id'])) {
    $name = trim($_POST['tensach']);
    $details = trim($_POST['mota']);
    $link = trim($_POST['link']);
    $id_book = intval($_POST['id']); // Chuyển ID thành số nguyên để tránh lỗi SQL Injection
    $image = isset($_FILES["imagebook"]["name"]) ? basename($_FILES["imagebook"]["name"]) : "";
    $target_dir = "../../uploads/";
    $target_file = $target_dir . $image;

    // Nếu có tải ảnh lên, kiểm tra và di chuyển file
    if (!empty($image) && $_FILES["imagebook"]["error"] == 0) {
        if (move_uploaded_file($_FILES["imagebook"]["tmp_name"], $target_file)) {
            // Cập nhật sách với ảnh mới
            $update_book = "UPDATE book SET ten_book = ?, mo_ta = ?, link = ?, anh = ? WHERE id_book = ?";
            $stmt = mysqli_prepare($conn, $update_book);
            mysqli_stmt_bind_param($stmt, "ssssi", $name, $details, $link, $image, $id_book);
        } else {
            echo "Lỗi khi tải lên hình ảnh.";
            exit();
        }
    } else {
        // Cập nhật sách nhưng giữ nguyên ảnh cũ
        $update_book = "UPDATE book SET ten_book = ?, mo_ta = ?, link = ? WHERE id_book = ?";
        $stmt = mysqli_prepare($conn, $update_book);
        mysqli_stmt_bind_param($stmt, "sssi", $name, $details, $link, $id_book);
    }

    // Thực thi truy vấn
    if (mysqli_stmt_execute($stmt)) {
        header("Location: ../../Admin/chinhsuabook.php?id=$id_book&inf=Chỉnh sửa sách thành công");
        exit();
    } else {
        echo "Lỗi khi cập nhật sách: " . mysqli_error($conn);
    }
} else {
    echo "Lỗi: Dữ liệu đầu vào không hợp lệ.";
}
ob_end_flush(); // Kết thúc bộ đệm đầu ra
?>
