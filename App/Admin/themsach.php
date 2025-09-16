<body>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
</body>
<?php 
    include './partition/header.php';

?>

    <div class="container" style="margin-top: 100px;">
        <a href="quanlisach.php" class = "btn btn-outline-success mt-5">Trở lại</a>
        <div class="row">
        <p class = "notification text-center">
            <?php
                if(isset($_GET['notification'])){
                   echo $_GET['notification'];
                }
            ?>
        </p>
        <div class="col-1"></div>
        <div class="col-10">
            <form action="../process/themsach.php" method = "post" enctype="multipart/form-data">
               
                <div class="mb-3 row">
                    <label for="staticEmail" class="col-sm-2 col-form-label">Tên sách</label>
                    <div class="col">
                        <input type="text"  class="form-control" name="name" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="inputPassword" class="col-sm-2 col-form-label">Mô tả</label>
                    <div class="col">
                        <input type="text" class="form-control" name="details" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="staticEmail" class="col-sm-2 col-form-label">Link</label>
                    <div class="col">
                        <input type="text"  class="form-control" name="link" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="inputPassword" class="col-sm-2 col-form-label">Ảnh Mẫu</label>
                    <div class="col-4">
                        <input type="file" class="form-control" name = "imagetemplate" id="image" placeholder = "Chọn file" required>
                    </div>
                </div>
                <div class="mb-3 row">
                    <label for="categoty" class="col-sm-2 col-form-label">Danh mục</label>
                    <div class="col-4">
                        <select name="category" id="category">
                            <option value="Văn học - Tiểu thuyết">Văn học - Tiểu thuyết</option>
                            <option value="Sách kinh doanh">Sách kinh doanh</option>
                            <option value="Sách tâm lý - kỹ năng">Sách tâm lý - kỹ năng</option>
                            <option value="Sách trinh thám">Sách trinh thám</option>
                            <option value="Sách ngoại ngữ">Sách ngoại ngữ</option>
                        </select>
                    </div>
                </div>
                <div class="row text-center mt-5">
                    <div class="col">
                        <input type = "submit" class = "btn btn-outline-primary" value = "Thêm sách"></input>
                    </div>
                </div>

            </form>
        </div>
    </div>
    </div>

    <!-- Modal hiển thị khi thêm sách thành công -->
<div class="modal fade" id="successModal" tabindex="-1" aria-labelledby="successModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="successModalLabel">Thông báo</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                Sách đã được thêm thành công!
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<!-- Kiểm tra GET request để bật modal -->
<?php
    if (isset($_GET['success']) && $_GET['success'] == '1') {
        echo "<script>
                document.addEventListener('DOMContentLoaded', function() {
                    var successModal = new bootstrap.Modal(document.getElementById('successModal'));
                    successModal.show();
                });
              </script>";
    }
?>

