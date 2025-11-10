<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Danh sách đơn hàng</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        
        .container { 
            max-width: 800px;
            margin: auto; 
            background: #fff; 
            padding: 30px; 
            border-radius: 8px; 
            box-shadow: 0 2px 10px rgba(0,0,0,0.1); 
        }

        h1, h2 { text-align: center; color: #333; }
        h2 { font-size: 1.2em; color: #666; font-weight: normal; }
        .results-table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .results-table th, .results-table td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        .results-table th { background-color: #343a40; color: white; }
        .results-table tr:nth-child(even) { background-color: #f2f2f2; }
        .results-table tr:hover { background-color: #e9ecef; }
        .results-table a { color: #0056b3; text-decoration: none; font-weight: bold; }
        .results-table a:hover { text-decoration: underline; }
        .back-link { display: inline-block; margin-top: 20px; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 5px; }

        .results-table tfoot .total-row td {
            font-weight: bold;
            font-size: 1.1em;
            text-align: right; 
            color: #dc3545;
            background-color: #f8f9fa;
        }

        /* 1. Sửa lại: Căn phải cột 4 (cột tiền) */
        .results-table th:nth-child(4),
        .results-table tbody td:nth-child(4) {
            text-align: right;
        }

        /* 2. Thêm: Căn giữa cột 1 (ID) */
        .results-table th:nth-child(1),
        .results-table tbody td:nth-child(1) {
            text-align: center;
            width: 50px; /* Cho cột ID nhỏ lại */
        }
        
        .results-table tfoot .total-row td:first-child {
            text-align: center; 
        }

    </style>
</head>
<body>
    <div class="container">
        <h1>Danh sách đơn hàng</h1>
        <h2>Khách hàng: ${customerName}</h2>

        <c:set var="grandTotal" value="0" />

        <table class="results-table">
            <%-- 3. Thêm cột ID Đơn Hàng --%>
            <thead><tr><th>ID</th><th>Ngày</th><th>Thời gian</th><th>Hóa đơn (VNĐ)</th></tr></thead>
            <tbody>
                <c:forEach var="order" items="${orderList}">
                    <c:set var="grandTotal" value="${grandTotal + order.totalbill}" />

                    <tr>
                        <%-- 4. Thêm ô hiển thị ID --%>
                        <td>${order.id}</td>
                        
                        <td>${order.date}</td>
                        <td>${order.time}</td>
                        <td><a href="${pageContext.request.contextPath}/viewOrders?action=detail&billId=${order.id}">
                            <fmt:formatNumber value="${order.totalbill}" type="number" groupingUsed="true" />
                        </a></td>
                    </tr>
                </c:forEach>
            </tbody>
            <tfoot>
                <tr class="total-row">
                    <%-- 5. Sửa colspan từ 2 thành 3 --%>
                    <td colspan="3">TỔNG CỘNG</td>
                    <td><fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true" /></td>
                </tr>
            </tfoot>
        </table>
        <a href="javascript:history.back()" class="back-link">Trở về</a>
    </div>
</body>
</html>