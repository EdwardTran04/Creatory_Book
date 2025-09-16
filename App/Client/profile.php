<?php
include './partition/header.php';

session_start();
include '../../Connection/connection.php';

if (!isset($_SESSION['userlogin'])) {
    header("Location: dangnhap.php");
    exit();
}

$id_taikhoan = $_SESSION['userlogin'];
$sql = "SELECT * FROM taikhoan WHERE id_taikhoan = ?";
$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $id_taikhoan);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$user = mysqli_fetch_assoc($result);
mysqli_stmt_close($stmt);

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $ten = trim($_POST['ten']);
    $gioitinh = trim($_POST['gioitinh']);
    $ngaysinh = !empty($_POST['ngaysinh']) ? $_POST['ngaysinh'] : NULL;
    $matkhau_moi = trim($_POST['mat_khau']);

    $update_sql = "UPDATE taikhoan SET ho_ten = ?, gioi_tinh = ?, ngay_sinh = ? WHERE id_taikhoan = ?";
    $stmt = mysqli_prepare($conn, $update_sql);
    mysqli_stmt_bind_param($stmt, "sssi", $ten, $gioitinh, $ngaysinh, $id_taikhoan);
    mysqli_stmt_execute($stmt);
    mysqli_stmt_close($stmt);

    if (!empty($matkhau_moi)) {
        $update_password_sql = "UPDATE taikhoan SET mat_khau = ? WHERE id_taikhoan = ?";
        $stmt = mysqli_prepare($conn, $update_password_sql);
        mysqli_stmt_bind_param($stmt, "si", $matkhau_moi, $id_taikhoan);
        mysqli_stmt_execute($stmt);
        mysqli_stmt_close($stmt);
    }

    $message = "Cập nhật hồ sơ thành công!";
}
?>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hồ Sơ Của Tôi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        function togglePassword(id) {
            var input = document.getElementById(id);
            input.type = input.type === "password" ? "text" : "password";
        }

        window.onload = function() {
            <?php if (!empty($message)) { ?>
                Swal.fire({
                    icon: 'success',
                    title: 'Cập nhật hồ sơ',
                    text: '<?php echo $message; ?>',
                    showConfirmButton: false,
                    timer: 2000
                });
            <?php } ?>
        };
    </script>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .container {
            max-width: 600px;
            background: white;
            padding: 20px;
            margin-top: 40px;
            border-radius: 5px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        .btn-primary {
            background-color: #0d6efd;
            border: none;
        }
    </style>
</head>
<body>

<div class="container">
    <h3>Hồ Sơ Của Tôi</h3>
    <p>Quản lý thông tin hồ sơ để bảo mật tài khoản</p>

    <form method="POST">
        <div class="form-group">
            <label><b>Tên:</b></label>
            <input type="text" class="form-control" name="ten" value="<?php echo htmlspecialchars($user['ho_ten']); ?>" required>
        </div>

        <div class="form-group">
            <label><b>Email:</b></label>
            <input type="email" class="form-control" value="<?php echo htmlspecialchars($user['gmail']); ?>" disabled>
        </div>

        <div class="form-group">
            <label><b>Giới tính:</b></label><br>
            <input type="radio" name="gioitinh" value="Nam" <?php echo ($user['gioi_tinh'] == 'Nam') ? 'checked' : ''; ?>> Nam
            <input type="radio" name="gioitinh" value="Nữ" <?php echo ($user['gioi_tinh'] == 'Nữ') ? 'checked' : ''; ?>> Nữ
            <input type="radio" name="gioitinh" value="Khác" <?php echo ($user['gioi_tinh'] == 'Khác') ? 'checked' : ''; ?>> Khác
        </div>

        <div class="form-group">
            <label><b>Ngày sinh:</b></label>
            <input type="date" class="form-control" name="ngaysinh" value="<?php echo isset($user['ngay_sinh']) ? htmlspecialchars($user['ngay_sinh']) : ''; ?>">
        </div>

        <div class="form-group">
            <label><b>Mật khẩu:</b></label>
            <input type="password" class="form-control" name="mat_khau" id="mat_khau" value="<?php echo htmlspecialchars($user['mat_khau']); ?>">
            <input type="checkbox" onclick="togglePassword('mat_khau')"> Hiện mật khẩu
        </div>

        <button type="submit" class="btn btn-primary">Lưu</button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
