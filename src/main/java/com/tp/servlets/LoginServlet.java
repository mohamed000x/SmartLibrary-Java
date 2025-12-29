package com.tp.servlets;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.tp.beans.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String login = request.getParameter("login");
        String pass = request.getParameter("password");
        HttpSession session = request.getSession();

        try (Connection conn = DBConnector.getConnection()) {
            // 1. Vérification Table Admin
            PreparedStatement psAdmin = conn.prepareStatement("SELECT * FROM admin WHERE username=? AND password=?");
            psAdmin.setString(1, login);
            psAdmin.setString(2, pass);
            ResultSet rsA = psAdmin.executeQuery();

            if (rsA.next()) {
                Admin admin = new Admin();
                admin.setId(rsA.getInt("id"));
                admin.setUsername(rsA.getString("username"));
                
                // IMPORTANT : On utilise "role" et "user" pour correspondre aux JSP
                session.setAttribute("role", "ADMIN");
                session.setAttribute("user", admin);
                
                response.sendRedirect("admin_dashboard.jsp");
                return;
            }

            // 2. Vérification Table Member
            PreparedStatement psMember = conn.prepareStatement("SELECT * FROM member WHERE email=? AND password=?");
            psMember.setString(1, login);
            psMember.setString(2, pass);
            ResultSet rsM = psMember.executeQuery();

            if (rsM.next()) {
                Member member = new Member();
                member.setId(rsM.getInt("id"));
                member.setName(rsM.getString("name"));
                member.setEmail(rsM.getString("email"));
                
                // IMPORTANT : On utilise "role" et "user" pour correspondre aux JSP
                session.setAttribute("role", "MEMBER");
                session.setAttribute("user", member);
                
                response.sendRedirect("member_dashboard.jsp");
                return;
            }

            request.setAttribute("error", "Identifiants invalides !");
            request.getRequestDispatcher("login.jsp").forward(request, response);

        } catch (SQLException e) { e.printStackTrace(); }
    }
}