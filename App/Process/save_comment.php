<?php
session_start(); // Bắt đầu session để lấy thông tin người dùng đã đăng nhập

include '../../config/database.php';
include '../../Connection/connection.php';

// Kiểm tra nếu người dùng đã đăng nhập
if(!isset($_SESSION['userlogin'])) {
    echo 'Vui lòng đăng nhập để bình luận';
    exit();
}

// Lấy thông tin từ form
$comment = $_POST['comment']; // Bình luận
$id_book = $_POST['id_book']; // ID template

// Lấy ID người dùng từ session
$id_taikhoan = $_SESSION['userlogin']; 

// Kiểm tra nếu comment rỗng
if(empty($comment)) {
    echo 'Vui lòng nhập nội dung bình luận.';
    exit();
}

echo '<script>console.log("PHP ID Book: ' . $id_book . '");</script>';
echo '<script>console.log("cmt: ' . $comment . '");</script>';

// Thực hiện truy vấn để lưu bình luận vào cơ sở dữ liệu
$sql_insert_comment = "INSERT INTO danhgia (id_taikhoan, id_book, noi_dung) 
                        VALUES ('$id_taikhoan', '$id_book', '$comment')";

$result = mysqli_query($conn, $sql_insert_comment);

// Kiểm tra kết quả và trả về thông báo
if($result) {
    echo 'Bình luận đã được lưu thành công';
} else {
    echo 'Có lỗi khi lưu bình luận';
}
?>
