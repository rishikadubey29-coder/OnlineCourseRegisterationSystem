package com.onlinecourse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "SELECT * FROM students WHERE student_name LIKE ? OR email LIKE ?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

            ResultSet rs = ps.executeQuery();

            request.setAttribute("result", rs);

            RequestDispatcher rd =
            request.getRequestDispatcher("search.jsp");

            rd.forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}