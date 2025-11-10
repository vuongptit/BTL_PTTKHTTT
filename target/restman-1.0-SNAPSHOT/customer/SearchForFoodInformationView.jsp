<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>

<html>

<head>

    <title>Tìm kiếm món ăn</title>

    <style>

        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }

        .container { max-width: 800px; margin: auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }

        h1 { text-align: center; color: #333; }

        .nav-links { text-align: center; margin-bottom: 20px; padding-bottom: 20px; border-bottom: 1px solid #eee; }

        .nav-links a { margin: 0 15px; text-decoration: none; color: #007bff; font-weight: bold; }

        .search-form { display: flex; justify-content: center; margin: 20px 0 30px; }

        .search-form input[type="text"] { width: 70%; padding: 12px; font-size: 1em; border: 1px solid #ccc; border-radius: 4px 0 0 4px; }

        .search-form button { padding: 12px 20px; background-color: #007bff; color: white; border: none; cursor: pointer; border-radius: 0 4px 4px 0; font-size: 1em; }

        .results-table { width: 100%; border-collapse: collapse; margin-top: 20px; }

        .results-table th, .results-table td { border: 1px solid #ddd; padding: 12px; text-align: left; }

        .results-table th { background-color: #343a40; color: white; }

        .results-table tr:nth-child(even) { background-color: #f2f2f2; }

        .results-table tr:hover { background-color: #e9ecef; }

        .results-table a { color: #0056b3; text-decoration: none; font-weight: bold; }

        .results-table a:hover { text-decoration: underline; }

        /* === BẮT ĐẦU SỬA ĐỔI CSS === */
        
        /* Thêm CSS cho thông báo "Không tìm thấy" */
        .no-results {
            text-align: center; 
            padding: 20px; 
            font-style: italic; 
            color: #777; 
        }

        /* Thêm CSS để căn phải cột 3 (Giá) */
        .results-table th:nth-child(3),
        .results-table tbody td:nth-child(3) {
            text-align: right;
        }

        /* === KẾT THÚC SỬA ĐỔI CSS === */

    </style>

</head>

<body>

    <div class="container">

        <h1>Tìm kiếm món ăn của nhà hàng</h1>

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/customer/MainCustomerView.jsp">Trang chủ</a>

            <a href="#">Đặt bàn</a>

            <a href="#">Đặt món trực tuyến</a>

            <a href="${pageContext.request.contextPath}/index.jsp">Đăng xuất</a>

        </div>

        <form class="search-form" action="${pageContext.request.contextPath}/searchDish" method="GET">

            <input type="text" name="keyword" value="<c:out value='${keyword}'/>" placeholder="Vui lòng nhập từ khóa món ăn...">

            <button type="submit">Tìm kiếm</button>

        </form>

        <c:if test="${not empty listDishes}">

            <h2>Kết quả tìm kiếm</h2>

            <table class="results-table">

                <thead><tr><th>ID</th><th>Tên món ăn</th><th>Giá (VNĐ)</th></tr></thead>

                <tbody>

                    <c:forEach var="dish" items="${listDishes}">

                        <tr>

                            <td>${dish.id}</td>

                            <td><a href="${pageContext.request.contextPath}/customer/DishDetails.jsp?id=${dish.id}">${dish.dishname}</a></td>

                            <td><c:out value="${String.format('%,.0f', dish.dishprice)}"/></td>

                        </tr>

                    </c:forEach>

                </tbody>

            </table>

        </c:if>
        
        <c:if test="${not empty keyword and empty listDishes}">
            <p class="no-results">
                Không tìm thấy kết quả nào phù hợp với từ khóa: "<strong><c:out value="${keyword}"/></strong>"
            </p>
        </c:if>    
    </div>

</body>

</html>