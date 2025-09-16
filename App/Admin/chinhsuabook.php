<?php 
    include "./partition/headerql.php";
    if(isset($_GET["id"])){
        $id_book = $_GET["id"];
    }
    $sql_book = "SELECT * FROM book WHERE id_book = '$id_book'";
    $result_book = mysqli_query($conn,$sql_book);
    $row = mysqli_fetch_assoc($result_book);
?>
    <div class="container p-4">
        <a href="quanlisach.php" class="backhompageadmin">Trở lại</a>
        <h3 class="title text-center">Chỉnh sửa sách</h3>
        <p class="inf text-center mt-2">
            <?php 
                if(isset($_GET["inf"])){
                    echo $_GET["inf"];
                }
            ?>
        </p>
        <div class="row mt-5">
            <div class="formaddacc">
                <form action="../Process/Admin/suabook.php" enctype="multipart/form-data" method="post">
                    <label for="fname">Tên sách  </label>
                    <input type="text" class="namebook"  placeholder="tên sách" name="tensach" value = "<?php echo $row['ten_book']; ?>">
                    <p for="" class = "namenotiferror notiferror"></p>
                    

                    <label for="lname">Mô tả</label>
                    <input type="text" class="detailtemp"  placeholder="Mô tả" name="mota" value = "<?php echo $row['mo_ta']; ?>">
                    <p for="" class = "emailnotiferror notiferror"></p>

                    <label for="lname">Link</label>
                    <input type="text" class="linkbook" placeholder="Link sách" name="link" value = "<?php echo $row['link']; ?>">
                    <p for="" class = "passnotiferror notiferror"></p>

                    <label for="lname">Ảnh mẫu</label>
                    <input type="file" style="border: none; border-radius: 12px" name="imagebook">
                    <p for="" class = "passnotiferror notiferror"></p>
                    <input type="hidden" name = "id" value = "<?php echo $row['id_book']; ?>">

                    <div class="text-center">
                        <button type="submit" class="btnsubmit text-center" id="chinhsuabook">Lưu chỉnh sửa</button>
                        <p for="" class = "submitnotiferror "></p>
                    </div>
                </form>
            </div>
        </div>
        
    </div>
<?php 
    include "./partition/footerql.php";
?>