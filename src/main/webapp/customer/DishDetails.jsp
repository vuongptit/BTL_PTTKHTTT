<%@ page import="com.pttk.restman.dao.DishDao, com.pttk.restman.model.Dish" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    int dishId = 0;
    Dish dish = null;
    try {
        dishId = Integer.parseInt(request.getParameter("id"));
        if (dishId > 0) {
            dish = new DishDao().getDishById(dishId);
        }
    } catch (NumberFormatException e) {
        // ID không hợp lệ, dish sẽ vẫn là null
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Thông tin chi tiết món ăn</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 700px; margin: 50px auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #333; border-bottom: 2px solid #eee; padding-bottom: 10px; }
        .dish-name { text-align: center; font-size: 2em; color: #0056b3; margin: 20px 0; }
        .details-table { width: 100%; border-collapse: collapse; }
        .details-table td { padding: 15px 5px; font-size: 1.1em; border-bottom: 1px solid #f0f0f0; }
        .details-table td:first-child { font-weight: bold; width: 100px; color: #555; }
        .back-link { display: inline-block; margin-top: 30px; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 5px; }
        .error-msg { text-align:center; color:red; font-size: 1.2em; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Thông tin chi tiết món ăn</h1>
        <% if(dish != null) { %>
            <h2 class="dish-name"><%= dish.getDishname() %></h2>
            <table class="details-table">
                <tr><td>Giá:</td><td><%= String.format("%,.0f", dish.getDishprice()) %> VNĐ</td></tr>
                <tr><td>Mô tả:</td><td><%= dish.getDescription() %></td></tr>
            </table>
        <% } else { %>
            <p class="error-msg">Không tìm thấy thông tin món ăn hoặc ID không hợp lệ.</p>
        <% } %>
        <a href="javascript:history.back()" class="back-link">Trở về</a>
    </div>
</body>
</html>