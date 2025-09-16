<?php
    include '../../config/database.php';
    include '../../Connection/connection.php';
    session_start();
    $gmail = $_POST['gmail'];
    $password = $_POST['password'];

    // Lấy ngày hiện tại
    $current_date = date('Y-m-d');
    
    $sql_checkmail = "SELECT * FROM taikhoan";
    $result_checkmail = mysqli_query($conn,$sql_checkmail);
    while ($row = mysqli_fetch_assoc($result_checkmail)){
        if($row['gmail'] == $gmail && $row['mat_khau'] == $password){
            echo 'Đăng nhập thành công';
            $id_taikhoan = $row['id_taikhoan'];

            // Xóa các bản ghi trong bảng 'muon' có return_date quá hạn
            $sql_delete_overdue = "DELETE FROM muon WHERE id_taikhoan = $id_taikhoan AND return_date < $current_date";
            mysqli_query($conn, $sql_delete_overdue);
            $_SESSION['userlogin'] = $row['id_taikhoan'];
            die();
        }
    }

    echo 'Đăng nhập thất bại';
?>