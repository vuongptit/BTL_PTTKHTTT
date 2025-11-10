<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Menu Thống kê</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 50px auto; background: #fff; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .header { background-color: #17a2b8; color: white; padding: 20px; text-align: center; border-radius: 8px 8px 0 0; }
        .stat-list { list-style-type: none; padding: 20px; margin: 0; }
        .stat-list li a { background-color: #343a40; color: white; display: block; margin-bottom: 15px; padding: 20px; text-decoration: none; border-radius: 5px; text-align: center; font-size: 1.1em; transition: background-color 0.2s; }
        .stat-list li a:hover { background-color: #495057; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header"><h1>Thống kê</h1></div>
        <ul class="stat-list">
            <li><a href="#">Thống kê món ăn theo doanh thu</a></li>
            <li><a href="${pageContext.request.contextPath}/manager/SelectStatTimeView.jsp">Thống kê khách hàng theo doanh thu</a></li>
            <li><a href="#">Thống kê nhà cung cấp</a></li>
            <li><a href="#">Thống kê nguyên liệu</a></li>
        </ul>
    </div>
</body>
</html>