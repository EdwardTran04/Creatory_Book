<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống kê</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .chart-container {
            margin: 20px 0;
        }
    </style>
</head>
<body>
    <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thống kê</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .chart-container {
            margin: 20px 0;
        }
        .text-center {
            text-align: center;
        }
    </style>
</head>
<body>
    <?php 
        include "./partition/headerql.php";
    ?>

    <div class="recent-grid">
        <div class="project">
            <div class="card">
                <div class="card-body">
                    <?php
                        // Khởi tạo các mảng để lưu dữ liệu cho biểu đồ
                        $bookNames = [];
                        $accessCounts = [];
                        $downloadCounts = [];
                        $ratingCounts = [];

                        // Truy vấn dữ liệu top 5
                        $sql = "SELECT * FROM book ORDER BY tong_luottruycap DESC LIMIT 5"; // Top 5 theo lượt truy cập
                        $result = mysqli_query($conn, $sql);
                        if (mysqli_num_rows($result) > 0) {
                            while ($row = mysqli_fetch_assoc($result)) {
                                // Lưu dữ liệu cho biểu đồ
                                $bookNames[] = $row['ten_book'];
                                $accessCounts[] = $row['tong_luottruycap'];
                                $downloadCounts[] = $row['tong_luottai'];
                                $ratingCounts[] = $row['tong_luotdanhgia'];
                            }   
                        } else {
                            echo '<p class="text-center">Không tìm thấy kết quả</p>';
                        }
                    ?>
                </div>
            </div>
        </div>
    </div>

    <!-- Hiển thị biểu đồ -->
    <div class="chart-container">
        <h3 class="text-center">Biểu đồ lượt truy cập</h3>
        <canvas id="truyCapChart" style="max-height: 400px;"></canvas>
    </div>
    <div class="chart-container">
        <h3 class="text-center">Biểu đồ lượt tải</h3>
        <canvas id="taiChart" style="max-height: 400px;"></canvas>
    </div>


    <script>
        // Dữ liệu từ PHP cho biểu đồ
        const bookNames = <?php echo json_encode($bookNames); ?>;
        const accessCounts = <?php echo json_encode($accessCounts); ?>;
        const downloadCounts = <?php echo json_encode($downloadCounts); ?>;
        const ratingCounts = <?php echo json_encode($ratingCounts); ?>;

        // Cấu hình biểu đồ lượt truy cập
        const truyCapData = {
            labels: bookNames,
            datasets: [{
                label: 'Lượt truy cập',
                data: accessCounts,
                backgroundColor: 'rgba(54, 162, 235, 0.2)',
                borderColor: 'rgba(54, 162, 235, 1)',
                borderWidth: 1
            }]
        };

        // Cấu hình biểu đồ lượt tải
        const taiData = {
            labels: bookNames,
            datasets: [{
                label: 'Lượt tải',
                data: downloadCounts,
                backgroundColor: 'rgba(75, 192, 192, 0.2)',
                borderColor: 'rgba(75, 192, 192, 1)',
                borderWidth: 1
            }]
        };

        // Cấu hình biểu đồ lượt đánh giá
        const danhGiaData = {
            labels: bookNames,
            datasets: [{
                label: 'Lượt đánh giá',
                data: ratingCounts,
                backgroundColor: 'rgba(255, 99, 132, 0.2)',
                borderColor: 'rgba(255, 99, 132, 1)',
                borderWidth: 1
            }]
        };

        // Hiển thị biểu đồ
        const configTruyCap = {
            type: 'bar',
            data: truyCapData,
            options: { responsive: true, scales: { y: { beginAtZero: true } } }
        };

        const configTai = {
            type: 'bar',
            data: taiData,
            options: { responsive: true, scales: { y: { beginAtZero: true } } }
        };


        // Khởi tạo các biểu đồ
        window.onload = function () {
            new Chart(document.getElementById('truyCapChart').getContext('2d'), configTruyCap);
            new Chart(document.getElementById('taiChart').getContext('2d'), configTai); 
        };
    </script>

    <?php 
        include "./partition/footerql.php";
    ?>
</body>
</html>
       