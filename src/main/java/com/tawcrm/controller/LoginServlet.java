package com.tawcrm.controller;

import com.tawcrm.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        try {

            Connection conn =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM employees " +
                    "WHERE email=? " +
                    "AND password=? " +
                    "AND status='ACTIVE'";

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1, email);

            ps.setString(2, password);

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()) {

                HttpSession session =
                        request.getSession();

                session.setAttribute(
                        "userId",
                        rs.getLong("id"));

                session.setAttribute(
                        "userName",
                        rs.getString("name"));

                session.setAttribute(
                        "roleId",
                        rs.getString("role_id"));

                response.sendRedirect(
                        "views/dashboard/dashboard.jsp");

            } else {

                response.sendRedirect(
                        "views/auth/login.jsp?error=1");

            }

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}