package com.onlinecourse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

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

        // Get the logged-in student's session
        HttpSession session = request.getSession();

        String studentEmail =
                (String) session.getAttribute("email");

        // Get selected course
        String courseName =
                request.getParameter("courseName");

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO course_enrollment "
                    + "(student_email, course_name) "
                    + "VALUES (?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, studentEmail);
            ps.setString(2, courseName);

            int result = ps.executeUpdate();

            if (result > 0) {

                response.sendRedirect("enrollmentSuccess.jsp");

            } else {

                response.sendRedirect("error.jsp");

            }

            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                    "<h2>Enrollment Failed</h2>");

            response.getWriter().println(
                    "<p>Error: " + e.getMessage() + "</p>");
        }
    }
}