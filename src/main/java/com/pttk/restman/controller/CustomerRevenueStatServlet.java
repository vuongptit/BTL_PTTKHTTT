package com.pttk.restman.controller;

import com.pttk.restman.dao.CustomerRevenueStatDao;
import com.pttk.restman.model.ViewCustomerRevenueStatistics;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewCustomerStat")
public class CustomerRevenueStatServlet extends HttpServlet {

    private CustomerRevenueStatDao statDao = new CustomerRevenueStatDao();

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
           // 1. Lấy ngày bắt đầu và kết thúc từ form [cite: 106]
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");

            // 2. Chuyển đổi từ String (yyyy-MM-dd) sang java.sql.Date
            Date startDate = Date.valueOf(startDateStr);
            Date endDate = Date.valueOf(endDateStr);

            // 3. Gọi DAO để lấy dữ liệu thống kê [cite: 110, 111]
            List<ViewCustomerRevenueStatistics> statsList = statDao.getCustomerRevenueStat(startDate, endDate);

            // 4. Đặt kết quả vào request attribute
            request.setAttribute("statsList", statsList);
            request.setAttribute("startDate", startDateStr);
            request.setAttribute("endDate", endDateStr);

            // 5. Chuyển tiếp đến trang JSP hiển thị danh sách khách hàng [cite: 116]
            request.getRequestDispatcher("/manager/CustomerListView.jsp").forward(request, response);

        } catch (IllegalArgumentException e) {
            // Xử lý nếu ngày tháng nhập vào không hợp lệ
            e.printStackTrace();
            request.setAttribute("error", "Định dạng ngày không hợp lệ. Vui lòng chọn lại.");
            request.getRequestDispatcher("/manager/SelectStatTimeView.jsp").forward(request, response);
        }
    }
}