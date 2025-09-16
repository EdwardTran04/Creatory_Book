/* Script */
$(document).ready(function(){
    // đăng kí
    $('#btnsignup').click(function(){
        $ho_ten = $('#username').val();
        $gmail = $('#gmail').val();
        $password = $('#password').val();
        $gioitinh = $('#gioitinh').val();
        $ngaysinh = $('#ngaysinh').val();
        $.post(
            '../Process/dangki.php',
            {
                ho_ten: $ho_ten,
                gmail: $gmail,
                password: $password,
                gioitinh: $gioitinh,
                ngaysinh: $ngaysinh,
            },function(data){
                $('#note-if-signup').html(data);
            }
        );
    });

    // đăng nhập
    $('#btnsignin').click(function(){  
        $gmail = $('#emaillogin').val();
        $password = $('#passlogin').val();
        $.post(
            '../Process/dangnhap.php',
            {
                gmail: $gmail,
                password: $password,
            },function(data){
                if(data == 'Đăng nhập thành công'){
                    location.reload();
                }else{
                    $('#note-if-login').html(data);
                }
                
            }
        );
    });

    // xem them trang chu
    $('#xemthem-homepage').click(function(){
        $('#anbot-homepage').removeClass('anbot-homepage');
        $('#xemthem-homepage').addClass('xemthem-homepage');
        $.post(
            '../Process/hienthithem.php',
            {
               
            },function(data){
               $('.mauphobienhienthithem').html(data);
                
            }
        );
    });

    // an bot trang chu
    $('#anbot-homepage').click(function(){
        $('#anbot-homepage').addClass('anbot-homepage');
        $('#xemthem-homepage').removeClass('xemthem-homepage');
        $.post(
            '../Process/anbot.php',
            {
               
            },function(data){
               $('.mauphobienhienthithem').html(data);
                
            }
        );
    });

    // Optional: Add event listener for hover if needed
        const dropdown = document.querySelector('.dropdown');

        dropdown.addEventListener('mouseenter', () => {
            dropdown.classList.add('active');
        });

        dropdown.addEventListener('mouseleave', () => {
            dropdown.classList.remove('active');
        });

    // Btn comment
    $('#btnSubmitComment').click(function(){
        var comment = $('#commentText').val(); // Lấy nội dung bình luận
        var id_book = $('#bookInfo').data('id');
        console.log(comment);
        // Kiểm tra nếu bình luận trống
        if(comment == '') {
            $('#commentNote').html('Vui lòng nhập bình luận.');
            return;
        }
    
        
        // Gửi dữ liệu bình luận lên server
        $.post(
            '../Process/save_comment.php', // Đường dẫn file PHP xử lý
            {
                comment: comment,
                id_book: id_book,
            },
            function(data){
                if(data == 'Bình luận đã được lưu thành công') {
                    $('#commentNote').html('Bình luận đã được gửi!');
                    $('#commentText').val(''); // Xóa nội dung textarea sau khi gửi thành công
                } else {
                    $('#commentNote').html(data); // Hiển thị thông báo lỗi
                }
            }
        );
    });
    
    

})