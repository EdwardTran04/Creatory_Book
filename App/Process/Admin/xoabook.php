<?php
include '../../../config/database.php';
include '../../../Connection/connection.php';

if(isset($_POST['id_sach']) && isset($_POST['delete_btn_set'])) {
    $id_book = $_POST['id_sach']; // Đảm bảo biến đúng tên như trong JS
    $sql_xoasp = "DELETE FROM book WHERE id_book = '$id_book'";
    $result_xoand = mysqli_query($conn, $sql_xoasp);
    
    if($result_xoand) {
        echo "Xóa thành công!";
    } else {
        echo "Lỗi: " . mysqli_error($conn);
    }
} else {
    echo "Dữ liệu không hợp lệ!";
}
?>
