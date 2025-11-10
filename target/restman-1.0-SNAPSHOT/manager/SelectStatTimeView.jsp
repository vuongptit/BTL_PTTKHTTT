<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chọn thời gian thống kê</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 500px; margin: 50px auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #333; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: bold; color: #555; }
        .form-group input[type="date"] { width: 95%; padding: 10px; font-size: 1em; border: 1px solid #ccc; border-radius: 4px; }
        .submit-btn { width: 100%; padding: 15px; font-size: 1.1em; background-color: #5867dd; color: white; border: none; border-radius: 5px; cursor: pointer; transition: background-color 0.2s; }
        .submit-btn:hover { background-color: #4d59b8; }
        .error-message { color: red; text-align: center; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Chọn thời gian thống kê</h1>
        <c:if test="${not empty error}"><p class="error-message">${error}</p></c:if>
        <form action="${pageContext.request.contextPath}/viewCustomerStat" method="POST">
            <div class="form-group">
                <label for="startDate">Chọn thời gian bắt đầu:</label>
                <input type="date" id="startDate" name="startDate" value="${startDate}" required>
            </div>
            <div class="form-group">
                <label for="endDate">Chọn thời gian kết thúc:</label>
                <input type="date" id="endDate" name="endDate" value="${endDate}" required>
            </div>
            <button type="submit" class="submit-btn">Xem thống kê khách hàng</button>
        </form>
    </div>
</body>
</html>