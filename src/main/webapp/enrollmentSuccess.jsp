package com.onlinecourse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EnrollServlet")
public class EnrollServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String studentEmail = (String) session.getAttribute("email");
        String courseName = request.getParameter("courseName");

        Connection con = null;
        PreparedStatement checkPs = null;
        PreparedStatement insertPs = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            // Check if already enrolled
            String checkQuery = "SELECT * FROM course_enrollment WHERE student_email=? AND course_name=?";

            checkPs = con.prepareStatement(checkQuery);
            checkPs.setString(1, studentEmail);
            checkPs.setString(2, courseName);

            rs = checkPs.executeQuery();

            if (rs.next()) {

                response.setContentType("text/html");
                response.getWriter().println(
                        "<script>alert('You are already enrolled in this course!');location='courses.jsp';</script>");

                return;
            }

            // Insert enrollment
            String insertQuery = "INSERT INTO course_enrollment(student_email,course_name) VALUES(?,?)";

            insertPs = con.prepareStatement(insertQuery);

            insertPs.setString(1, studentEmail);
            insertPs.setString(2, courseName);

            int result = insertPs.executeUpdate();

            if (result > 0) {

                response.sendRedirect("enrollmentSuccess.jsp");

            } else {

                response.sendRedirect("error.jsp");

            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("error.jsp");

        } finally {

            try {

                if(rs!=null) rs.close();
                if(checkPs!=null) checkPs.close();
                if(insertPs!=null) insertPs.close();
                if(con!=null) con.close();

            } catch(Exception e){}

        }
    }
}