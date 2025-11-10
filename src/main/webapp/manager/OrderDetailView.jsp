<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %> <%-- THÊM DÒNG NÀY --%>

<!DOCTYPE html>
<html>
<head>
    <title>Chi tiết đơn hàng</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        
        /* Giữ nguyên độ rộng 800px */
        .container { max-width: 800px; margin: auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        
        h1 { text-align: center; color: #333; }
        .order-info { margin-bottom: 20px; padding-bottom: 20px; border-bottom: 1px solid #eee; }
        .order-info table { width: 100%; }
        .order-info td { padding: 5px; }
        .order-info td:first-child { font-weight: bold; width: 150px; }
        .results-table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .results-table th, .results-table td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        .results-table th { background-color: #343a40; color: white; }
        
        /* Chuyển style của tfoot lên đây */
        .results-table tfoot tr { 
            font-weight: bold; 
            background-color: #f8f9fa; /* <-- Đổi màu nền cho đẹp hơn */
            font-size: 1.1em;
            color: #dc3545;
        }

        /* Căn phải các cột số (cột 2, 3, 4) */
        .results-table th:nth-child(2),
        .results-table td:nth-child(2),
        .results-table th:nth-child(3),
        .results-table td:nth-child(3),
        .results-table th:nth-child(4),
        .results-table td:nth-child(4) {
            text-align: right;
        }

        /* SỬA LẠI CSS CHO DÒNG TỔNG CỘNG */
        .results-table tfoot td[colspan="3"] {
            text-align: center; /* <-- Căn giữa chữ "Tổng cộng" */
        }
        
        .back-link { display: inline-block; margin-top: 20px; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Chi tiết đơn hàng</h1>
        <c:if test="${not empty bill}">
            <div class="order-info">
                <table>
                    <tr><td>Tên khách hàng:</td><td>${bill.customer.name}</td></tr>
                    <tr><td>Ngày:</td><td>${bill.date}</td></tr>
                    <tr><td>Thời gian:</td><td>${bill.time}</td></tr>
                </table>
            </div>
            <table class="results-table">
                <thead>
                    <tr><th>Tên món ăn/Combo</th><th>Đơn giá (VNĐ)</th><th>Số lượng</th><th>Tạm tính (VNĐ)</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${bill.orderedDishes}">
                        <tr>
                            <td>${item.dish.dishname}</td>
                            
                            <%-- Sửa lại cách format số --%>
                            <td><fmt:formatNumber value="${item.price}" type="number" groupingUsed="true" /></td>
                            <td>${item.quantity}</td>
                            <td><fmt:formatNumber value="${item.price * item.quantity}" type="number" groupingUsed="true" /></td>
                        </tr>
                    </c:forEach>
                </tbody>
                <tfoot>
                    <tr>
                        <%-- Xóa inline style, căn giữa bằng CSS ở trên --%>
                        <td colspan="3">Tổng cộng:</td>
                        
                        <%-- Sửa lại cách format số --%>
                        <td><fmt:formatNumber value="${bill.totalbill}" type="number" groupingUsed="true" /></td>
                    </tr>
                </tfoot>
            </table>
        </c:if>
        <a href="javascript:history.back()" class="back-link">Trở về</a>
    </div>
</body>
</html>