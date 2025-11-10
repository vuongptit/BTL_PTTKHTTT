package com.pttk.restman.controller;

import com.pttk.restman.dao.BillDao;
import com.pttk.restman.model.Bill;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewOrders")
public class BillServlet extends HttpServlet {

    private BillDao billDao = new BillDao();

   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if (action == null) {
            // Xử lý trường hợp không có action, có thể chuyển về trang lỗi hoặc trang chính
            response.sendRedirect(request.getContextPath() + "/manager/MainManagerView.jsp");
            return;
        }

        try {
            switch (action) {
                case "list":
                    viewOrderList(request, response);
                    break;
                case "detail":
                    viewOrderDetail(request, response);
                    break;
                default:
                    response.sendRedirect(request.getContextPath() + "/manager/MainManagerView.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }

    
    private void viewOrderList(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int customerId = Integer.parseInt(request.getParameter("customerId"));
        
        // Gọi DAO để lấy danh sách hóa đơn [cite: 122, 123]
        List<Bill> orderList = billDao.getOrderList(customerId);
        
        request.setAttribute("orderList", orderList);
        // Lấy tên khách hàng để hiển thị (tạm lấy từ hóa đơn đầu tiên nếu có)
        if (orderList != null && !orderList.isEmpty()) {
            request.setAttribute("customerName", orderList.get(0).getCustomer().getName());
        }
        
        request.getRequestDispatcher("/manager/OrderListView.jsp").forward(request, response);
    }

    /**
     * [cite_start]Fetches and displays the details of a single order. [cite: 132]
     */
    private void viewOrderDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int billId = Integer.parseInt(request.getParameter("billId"));
        
        // Gọi DAO để lấy chi tiết hóa đơn [cite: 134, 135]
        Bill billDetail = billDao.getOrderDetail(billId);
        
        request.setAttribute("bill", billDetail);
        
        request.getRequestDispatcher("/manager/OrderDetailView.jsp").forward(request, response);
    }
}