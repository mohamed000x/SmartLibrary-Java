package com.tp.servlets;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.tp.beans.Member;

@WebServlet("/EmpruntServlet")
public class EmpruntServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Member membre = (Member) session.getAttribute("user");
        int idLivre = Integer.parseInt(request.getParameter("idLivre"));
        String dateRetour = request.getParameter("dateRetour");

        if (membre == null) { response.sendRedirect("login.jsp"); return; }

        try (Connection conn = DBConnector.getConnection()) {
            // 1. Créer la demande en statut 'EN_ATTENTE'
            String sql = "INSERT INTO borrow_record (member_id, book_id, borrow_date, date_retour_prevue, status) VALUES (?, ?, CURRENT_DATE, ?, 'EN_ATTENTE')";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, membre.getId());
            ps.setInt(2, idLivre);
            ps.setDate(3, java.sql.Date.valueOf(dateRetour));
            ps.executeUpdate();

            // 2. Marquer le livre comme 'RESERVE' (pour que personne d'autre ne le demande)
            PreparedStatement psBook = conn.prepareStatement("UPDATE book SET status = 'RESERVE' WHERE id = ?");
            psBook.setInt(1, idLivre);
            psBook.executeUpdate();

            request.setAttribute("msgSucces", "Demande d'emprunt envoyée à l'admin !");
        } catch (SQLException e) { e.printStackTrace(); }
        
        request.getRequestDispatcher("LivreServlet").forward(request, response);
    }
}