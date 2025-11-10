<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chào mừng - RestMan</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f0f2f5; margin: 0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .index-container { max-width: 800px; text-align: center; background-color: #fff; padding: 40px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); }
        h1 { font-size: 2.5em; color: #333; margin-bottom: 10px; }
        .subtitle { font-size: 1.2em; color: #666; margin-bottom: 40px; }
        
        .role-selection { 
            display: flex; 
            justify-content: center; 
            gap: 30px; 
            align-items: flex-start; /* <-- THÊM DÒNG NÀY ĐỂ SỬA LỆCH */
        }

        .role-card { background: #f9f9f9; border: 1px solid #ddd; border-radius: 8px; padding: 25px; width: 300px; transition: transform 0.2s, box-shadow 0.2s; }
        .role-card:hover { transform: translateY(-5px); box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1); }
        .role-card h2 { font-size: 1.5em; margin-top: 0; color: #0056b3; }
        .role-card p { color: #555; min-height: 60px; }
        .btn { display: inline-block; padding: 12px 24px; font-size: 1em; font-weight: bold; color: #fff; text-decoration: none; border: none; border-radius: 5px; cursor: pointer; transition: background-color 0.2s; }
        .btn-primary { background-color: #007bff; }
        .btn-primary:hover { background-color: #0056b3; }
        .btn-secondary { background-color: #007bff; }
        .btn-secondary:hover { background-color: #0056b3; }
    </style>
</head>
<body>
    <div class="index-container">
        <h1>Chào mừng đến với RestMan</h1>
        <p class="subtitle">Hệ thống Quản lý Nhà hàng</p>
        <div class="role-selection">
            <div class="role-card">
                <h2>Giao diện Khách hàng</h2>
                <p>Tìm kiếm món ăn, đặt bàn và đặt món trực tuyến.</p>
                <a href="${pageContext.request.contextPath}/customer/MainCustomerView.jsp" class="btn btn-primary">Đi đến trang khách hàng</a>
            </div>
            <div class="role-card">
                <h2>Giao diện Quản lý</h2>
                <p>Quản lý món ăn, xem thống kê và các chức năng quản trị khác.</p>
                <a href="${pageContext.request.contextPath}/manager/MainManagerView.jsp" class="btn btn-secondary">Đi đến trang quản lý</a>
            </div>
        </div>
    </div>
</body>
</html>