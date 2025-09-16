<?php
// Kết nối cơ sở dữ liệu
include './partition/header.php';
include './partition/timkiem.php';
unset($_SESSION['timkiem']);

// Kiểm tra nếu id_danhmuc có trong URL không
if (isset($_GET['id_danhmuc'])) {
    $id_danhmuc = intval($_GET['id_danhmuc']); // Lấy id danh mục từ URL
} else {
    $id_danhmuc = 0; // Mặc định nếu không có id danh mục
}

// Truy vấn tên danh mục
$sql_danhmuc = "SELECT ten_dm FROM danhmuc WHERE id_danhmuc = ?";
$stmt_danhmuc = $conn->prepare($sql_danhmuc);
$stmt_danhmuc->bind_param("i", $id_danhmuc);
$stmt_danhmuc->execute();
$result_danhmuc = $stmt_danhmuc->get_result();

// Nếu có danh mục, lấy tên, nếu không thì mặc định là "Sách"
$ten_danhmuc = "Sách";
if ($row_danhmuc = $result_danhmuc->fetch_assoc()) {
    $ten_danhmuc = $row_danhmuc['ten_dm']; // ĐÚNG TÊN CỘT
}

// Truy vấn danh sách sách theo danh mục
$sql_tem = "SELECT * FROM book  WHERE book.id_danhmuc = ? ORDER BY id_book DESC LIMIT 3";
$stmt = $conn->prepare($sql_tem);
$stmt->bind_param("i", $id_danhmuc);
$stmt->execute();
$result_tem = $stmt->get_result();
?>

<!-- Start Content -->
<div class="container">
    <h3 class="text-center mt-4 mb-5"><b><?php echo htmlspecialchars($ten_danhmuc); ?></b></h3>

    <!-- Start Book -->
    <div class="row row-cols-1 row-cols-md-3 g-4">
        <?php 
        if ($result_tem->num_rows > 0) {
            while ($row = $result_tem->fetch_assoc()) {
                ?>
                <div class="col">
                    <div class="card p-4">
                        <img src="../uploads/<?php echo htmlspecialchars($row['anh']); ?>" class="card-img-top" alt="...">
                        <div class="card-body">
                            <h5 class="card-title text-center"><?php echo htmlspecialchars($row['ten_book']); ?></h5>
                            <a href="chitiet.php?id=<?php echo $row['id_book']; ?>"><p class="card-text text-center"><b>Xem chi tiết</b></p></a>
                        </div>
                    </div>
                </div>
                <?php
            }
        } else {
            ?>
            <h5 class="text-center"><b>Hiện chưa có sản phẩm nào cho danh mục này</b></h5>
            <?php
        }
        ?>
    </div>

</div>
<!-- End Content -->

<?php
include './partition/footer.php';
?>
