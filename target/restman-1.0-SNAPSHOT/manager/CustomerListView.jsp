<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Thống kê doanh thu khách hàng</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        
        .container { 
            max-width: 600px; 
            margin: auto; 
            background: #fff; 
            padding: 30px; 
            border-radius: 8px; 
            box-shadow: 0 2px 10px rgba(0,0,0,0.1); 
        }

        h1, h2 { text-align: center; color: #333; }
        h2 { font-size: 1.2em; color: #666; font-weight: normal; }
        
        /* 1. THÊM table-layout: fixed; */
        .results-table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-top: 20px; 
            table-layout: fixed; /* <-- THÊM DÒNG NÀY */
        }
        
        .results-table th, .results-table td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        .results-table th { background-color: #343a40; color: white; }
        .results-table tr:nth-child(even) { background-color: #f2f2f2; }
        .results-table tr:hover { background-color: #e9ecef; }
        .results-table a { color: #0056b3; text-decoration: none; font-weight: bold; }
        .results-table a:hover { text-decoration: underline; }
        .back-link { display: inline-block; margin-top: 20px; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 5px; }
        .no-data { text-align: center; padding: 20px; font-style: italic; color: #777; }
        
        .results-table tfoot .total-row td {
            font-weight: bold;
            font-size: 1.1em;
            text-align: right; 
            color: #dc3545;
            background-color: #f8f9fa;
        }

        /* 2. Sửa cột 3 (tiền) */
        .results-table th:nth-child(3),
        .results-table tbody td:nth-child(3) {
            text-align: right;
            width: calc((100% - 50px) / 2); /* <-- THÊM DÒNG NÀY */
        }
        
        /* 3. Thêm CSS cho cột 2 (Tên) để cân bằng */
        .results-table th:nth-child(2),
        .results-table tbody td:nth-child(2) {
            text-align: left;
            width: calc((100% - 50px) / 2); /* <-- THÊM KHỐI NÀY */
        }

        /* 4. Cột 1 (ID) giữ nguyên */
        .results-table th:nth-child(1),
        .results-table tbody td:nth-child(1) {
            text-align: center;
            width: 50px; 
        }

        .results-table tfoot .total-row td:first-child {
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Danh sách khách hàng</h1>
        <h2>Thống kê từ ${startDate} đến ${endDate}</h2>

        <c:set var="grandTotal" value="0" />

        <c:if test="${not empty statsList}">
            <table class="results-table">
                <thead><tr><th>ID</th><th>Tên khách hàng</th><th>Tổng hóa đơn (VNĐ)</th></tr></thead>
                <tbody>
                    <c:forEach var="stat" items="${statsList}">
                        <c:set var="grandTotal" value="${grandTotal + stat.totalBill}" />
                        
                        <tr>
                            <td>${stat.customerId}</td>
                            
                            <td><a href="${pageContext.request.contextPath}/viewOrders?action=list&customerId=${stat.customerId}">${stat.customerName}</a></td>
                            
                            <td><fmt:formatNumber value="${stat.totalBill}" type="number" groupingUsed="true" /></td>
                        </tr>
                    </c:forEach>
                </tbody>
                <tfoot>
                    <tr class="total-row">
                        <td colspan="2">TỔNG DOANH THU</td>
                        <td><fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true" /></td>
                    </tr>
                </tfoot>
            </table>
        </c:if>

        <c:if test="${empty statsList}"><p class="no-data">Không có dữ liệu trong khoảng thời gian đã chọn.</p></c:if>
        <a href="javascript:history.back()" class="back-link">Trở về</a>
    </div>
</body>
</html>