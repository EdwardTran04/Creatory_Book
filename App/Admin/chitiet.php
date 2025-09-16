<?php 
    include './partition/header.php';
    if(isset($_GET['id'])){
        $id_book = $_GET['id'];
    }
    if(isset($_GET['id_tk'])){
        $id_tk = $_GET['id_tk'];
    }

 

    $sql_book = "SELECT * FROM book WHERE id_book = $id_book";
    $result_book = mysqli_query($conn, $sql_book);
    $row = mysqli_fetch_assoc($result_book);
    
?>
    <div class="container">
        <div class="row mt-5"></div>
        <div class="row mt-5"></div>
        <div class="row mt-5"></div>
        <?php 
           if(isset($_GET['id'])){
                ?>
                    <a href="homepage.php" class="btn btn-outline-success">trở lại</a>
                <?php
            }
            if(isset($_GET['id_tk'])){
                ?>
                    <a href="timkiem.php" class="btn btn-outline-success">trở lại</a>
                <?php
            }
        ?>
        <div class="mt-5 mb-5 p-5">
            <div class="card mb-3" style="width: 100%;">
                <div class="row g-0">
                    <div class="col-md-6">
                        <img src="../uploads/<?php echo $row['anh']; ?>" class="img-fluid rounded-start" alt="...">
                    </div>
                    <div class="col-1"></div>
                    <div class="col-md-5">
                        <div class="card-body">
                            <h2 class="card-title"><b> <?php echo $row['ten_book']; ?></b></h2>
                            <p class="card-text">Mô tả: </br> <?php echo $row['mo_ta']; ?></p>
                            <p class="card-text"><b>Link google drive:</b>  </br><?php echo $row['link']; ?></p>

                            <!-- <p class="card-text"><small class="text-muted">Last updated 3 mins ago</small></p> -->
                        </div>
                    </div>
                </div>
            </div>
        </div>
       
    </div>

<?php

    include './partition/footer.php';
?>