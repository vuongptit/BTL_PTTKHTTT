<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Menu Quản lý</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 50px auto; background: #fff; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .header { background-color: #28a745; color: white; padding: 20px; text-align: center; border-radius: 8px 8px 0 0; }
        .menu-list { list-style-type: none; padding: 0; margin: 0; }
        .menu-list li a { display: block; padding: 20px; text-decoration: none; color: #333; border-bottom: 1px solid #eee; transition: background-color 0.2s; font-size: 1.1em; text-align: center; }
        .menu-list li a:hover { background-color: #e2f0e6; }
        .menu-list li:last-child a { border-bottom: none; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header"><h1>Quản lý hệ thống</h1></div>
        <ul class="menu-list">
            <li><a href="#">Quản lý món ăn</a></li>
            <li><a href="#">Lên combo</a></li>
            <li><a href="${pageContext.request.contextPath}/manager/StatView.jsp">Thống kê</a></li>
            <li><a href="${pageContext.request.contextPath}/index.jsp">Đăng xuất</a></li>
        </ul>
    </div>
</body>
</html>