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

@WebServlet(name = "RegisterServlet", urlPatterns = {"/RegisterServlet"})
public class Register extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read values coming from the JSP form fields
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("txtName");
        String email = request.getParameter("txtEmail");
        String password = request.getParameter("txtPassword");
        String role = request.getParameter("cmbRole");

        // Basic validation before touching the database
        if (isBlank(name) || isBlank(email) || isBlank(password) || isBlank(role)) {
            response.sendRedirect("register.jsp?error=missingfields");
            return;
        }

        String roleQuery = "SELECT id FROM roles WHERE role_name = ?";
        String checkQuery = "SELECT id FROM users WHERE email = ?";
        String insertQuery = "INSERT INTO users (name, email, password, role_id) VALUES (?, ?, ?, ?)";

        // try-with-resources closes the connection automatically, even if an exception is thrown
        try (Connection conn = DBConnection.getConnection()) {

            // Step 1: look up the role id from the roles table
            int roleId;
            try (PreparedStatement rolePst = conn.prepareStatement(roleQuery)) {
                rolePst.setString(1, role);
                try (ResultSet rs = rolePst.executeQuery()) {
                    if (!rs.next()) {
                        response.sendRedirect("register.jsp?error=invalidrole");
                        return;
                    }
                    roleId = rs.getInt("id");
                }
            }

            // Step 2: check if the email is already registered
            try (PreparedStatement checkPst = conn.prepareStatement(checkQuery)) {
                checkPst.setString(1, email);
                try (ResultSet rs = checkPst.executeQuery()) {
                    if (rs.next()) {
                        response.sendRedirect("register.jsp?error=emailexists");
                        return;
                    }
                }
            }

            // Step 3: insert the new user with the resolved role_id
            try (PreparedStatement pst = conn.prepareStatement(insertQuery)) {
                pst.setString(1, name);
                pst.setString(2, email);
                pst.setString(3, hashPassword(password)); // never store plain text passwords
                pst.setInt(4, roleId);

                int rowCount = pst.executeUpdate();
                if (rowCount > 0) {
                    // Registration succeeded, go to the login page
                    response.sendRedirect("login.jsp");
                } else {
                    response.sendRedirect("register.jsp?error=failed");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=dberror");
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=servererror");
        }
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    // Simple SHA-256 hash - for production use, prefer BCrypt/Argon2 with a salt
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