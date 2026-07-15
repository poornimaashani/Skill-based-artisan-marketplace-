package com.artisan.controller;

import com.artisan.config.DBConnection;

import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String email = request.getParameter("txtEmail");
        String password = request.getParameter("txtPassword");

        if (isBlank(email) || isBlank(password)) {
            response.sendRedirect("login.jsp?error=missingfields");
            return;
        }

        // Join users -> roles so we get the role name back, not just role_id
        String query = "SELECT u.name, u.email, u.password, r.role_name "
                     + "FROM users u JOIN roles r ON u.role_id = r.id "
                     + "WHERE u.email = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pst = conn.prepareStatement(query)) {

            pst.setString(1, email);

            try (ResultSet rs = pst.executeQuery()) {
                if (!rs.next()) {
                    // No user with that email
                    response.sendRedirect("login.jsp?error=invalid");
                    return;
                }

                String storedHash = rs.getString("password");
                String enteredHash = hashPassword(password);

                if (!storedHash.equals(enteredHash)) {
                    // Password doesn't match
                    response.sendRedirect("login.jsp?error=invalid");
                    return;
                }

                // Login success - start session and store user info
                HttpSession session = request.getSession();
                session.setAttribute("userName", rs.getString("name"));
                session.setAttribute("userRole", rs.getString("role_name"));

                String role = rs.getString("role_name");
                if ("artisan".equalsIgnoreCase(role)) {
                    response.sendRedirect("artisan_dashboard.jsp");
                } else {
                    response.sendRedirect("home.jsp");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=dberror");
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=servererror");
        }
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    // Must use the exact same hashing method as RegisterServlet, or hashes will never match
    private String hashPassword(String password) throws NoSuchAlgorithmException {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        byte[] hashBytes = digest.digest(password.getBytes());
        StringBuilder sb = new StringBuilder();
        for (byte b : hashBytes) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    }
}
