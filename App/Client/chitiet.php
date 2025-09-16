<?php 
    include './partition/header.php';
    if(isset($_GET['id'])){
        $id_book = $_GET['id'];
    }
    if(isset($_GET['id_tk'])){
        $id_taikhoan = $_GET['id_tk'];
    }
    $sql_book = "SELECT * FROM book WHERE id_book = '$id_book'";
    $result_book = mysqli_query($conn, $sql_book);
    if(mysqli_num_rows($result_book) >0){

    
    $row = mysqli_fetch_assoc($result_book);

    $sql_update_view = "UPDATE book SET tong_luottruycap = tong_luottruycap + 1 WHERE id_book = '$id_book'";
    mysqli_query($conn, $sql_update_view);

    // Kiểm tra nếu có yêu cầu tải về
    if (isset($_POST['download'])) {
        // Cập nhật số lượt tải khi người dùng tải về
        $sql_update_download = "UPDATE book SET tong_luottai = tong_luottai + 1 WHERE id_book = '$id_book'";
        mysqli_query($conn, $sql_update_download);

        $borrow_date = date('Y-m-d');
        // Ngày trả = Ngày mượn + 30 ngày
        $return_date = date('Y-m-d', strtotime($borrow_date . ' + 30 days'));
    
        // Chèn vào bảng mượn sách
        $sql_insert_borrow = "INSERT INTO muon (id_taikhoan, id_book, borrow_date, return_date) 
                              VALUES ('$id_taikhoan', '$id_book', '$borrow_date', '$return_date')";
        mysqli_query($conn, $sql_insert_borrow);
        $link = $row['link']; // Lấy link từ cơ sở dữ liệu
        if (!empty($link)) {
            // Nếu link không rỗng, thực hiện chuyển hướng
            echo "<script type='text/javascript'>window.location.href = '$link';</script>";
            exit(); // Dừng mã tiếp tục chạy
        } else {
            // Nếu link rỗng, thông báo lỗi
            echo "<script>alert('Link tải về không hợp lệ: " . $row['link'] . "') ;</script>";
        }
        
        exit(); // Dừng mã tiếp tục chạy
    }
    
?>
    <div class="container">
        <div class="row mt-5"></div>
        <div class="row mt-5"></div>
        <div class="row mt-5"></div>
        <?php 
           if(isset($_GET['id'])){
                ?>
                    <a href="homepage.php" class="btn btn-outline-success">Trở lại</a>
                <?php
            }
            if(isset($_GET['id_tk'])){
                ?>
                    <a href="timkiem.php" class="btn btn-outline-success">Trở lại</a>
                <?php
            }
        ?>
        <?php

// Kiểm tra nếu người dùng đã đăng nhập
    if (isset($_SESSION['userlogin'])) {
        // Nếu đã đăng nhập, hiển thị nút tải về
        echo '<div class="mt-5 mb-5 p-5">
                <div class="card mb-3" style="width: 100%;">
                    <div class="row g-0">
                        <div class="col-md-6">
                            <img src="../uploads/' . $row['anh'] . '" class="img-fluid rounded-start" alt="...">
                        </div>
                        <div class="col-1"></div>
                        <div class="col-md-5">
                            <div class="card-body">
                                <h2 class="card-title"><b>' . $row['ten_book'] . '</b></h2>
                                <p class="card-text">Mô tả: </br>' . $row['mo_ta'] . '</p>

                                <form method="POST" action="">
                                        <a href="' . $row['link'] . '" target="_blank">
                                            </br><button type="submit"  name="download" class="btn btn-primary">Mượn sách</button>
                                        </a>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>';
    } else {
        // Nếu chưa đăng nhập, hiển thị nút đăng nhập
        echo '<div class="mt-5 mb-5 p-5">
                <div class="card mb-3" style="width: 100%;">
                    <div class="row g-0">
                        <div class="col-md-6">
                            <img src="../uploads/' . $row['anh'] . '" class="img-fluid rounded-start" alt="...">
                        </div>
                        <div class="col-1"></div>
                        <div class="col-md-5">
                            <div class="card-body">
                                <h2 class="card-title"><b>' . $row['ten_book'] . '</b></h2>
                                <p class="card-text">Mô tả: </br>' . $row['mo_ta'] . '</p>
                                <button class="btn btn-warning" disabled>Vui lòng đăng nhập để mượn</button>
                            
                            </div>
                        </div>
                    </div>
                </div>
            </div>';
    }
?>


        <div class="comment">
            <div class="mb-3">
                <label for="cmt" class="form-label"><b>Đánh giá</b></label>
                <div id="bookInfo" data-id="<?php echo (int)(isset($id_book)) ? $id_book : ''; ?>"></div>
                <?php
                    // Lấy danh sách comment từ cơ sở dữ liệu
                    $query_comments = "SELECT c.noi_dung,u.id_taikhoan, u.ho_ten
                                    FROM danhgia  c
                                    JOIN taikhoan u ON c.id_taikhoan = u.id_taikhoan
                                    WHERE c.id_book = '$id_book'";
                    $result_comments = mysqli_query($conn, $query_comments);

                    // Hiển thị các comment
                    if (mysqli_num_rows($result_comments) > 0) {
                        while ($comment = mysqli_fetch_assoc($result_comments)) {
                            echo '<div class="comment-box">';
                            echo '<p><strong>' . $comment['ho_ten'] . '</strong> - '. $comment['noi_dung'] . '</p>';
                            echo '</div>';
                        }
                    } else {
                        echo "<p>Chưa có bình luận nào.</p>";
                    }
                    echo '<script>console.log("PHP ID Book: ' . $id_book . '");</script>';
                    
                ?>
                <textarea class="form-control" id="commentText" placeholder="Nhập bình luận của bạn..." rows="3"></textarea>
                <input type="submit" class="btn btn-primary mt-4" id="btnSubmitComment">
                <div id="commentNote"></div>
            </div>
        </div>
    </div>

<?php
    }else{
        ?>
        <div class="container">
            <div class="row mt-5"></div>
            <div class="row mt-5"></div>
            <div class="row mt-5"></div>
            <div class="row mt-5"></div>
            <div class="row mt-5"></div>
            <h1 class = "text-center">Sách đã bị xóa hoặc không tồn tại</h1>
            <div class="row mb-5"></div>
            <div class="row mb-5"></div>
            <div class="row mb-5"></div>
            <div class="row mb-5"></div>
            <div class="row mb-5"></div>
        </div>
        <?php
    }
    include './partition/footer.php';
?>