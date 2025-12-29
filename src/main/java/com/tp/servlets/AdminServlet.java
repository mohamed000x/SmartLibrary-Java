package com.tp.servlets;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Map<String, String>> listeDemandes = new ArrayList<>();
        List<Map<String, Object>> listeMembresComplet = new ArrayList<>();

        try (Connection conn = DBConnector.getConnection()) {
            String sqlMembres = "SELECT m.id, m.name, m.email, m.username, m.password, " +
                                "b.title as livre_titre, br.date_retour_prevue " +
                                "FROM member m " +
                                "LEFT JOIN borrow_record br ON m.id = br.member_id AND br.status = 'ACCEPTE' " +
                                "LEFT JOIN book b ON br.book_id = b.id";
            
            Statement stM = conn.createStatement();
            ResultSet rsMembre = stM.executeQuery(sqlMembres);
            java.util.Date aujourdhui = new java.util.Date();

            while (rsMembre.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("id", rsMembre.getInt("id"));
                m.put("name", rsMembre.getString("name"));
                m.put("email", rsMembre.getString("email"));
                m.put("username", rsMembre.getString("username"));
                m.put("password", rsMembre.getString("password"));
                String titre = rsMembre.getString("livre_titre");
                m.put("livre", (titre != null) ? titre : "");
                
                java.sql.Date dateRetour = rsMembre.getDate("date_retour_prevue");
                if (dateRetour != null) {
                    m.put("dateRetour", dateRetour.toString());
                    m.put("retard", dateRetour.before(aujourdhui) ? "OUI" : "NON");
                }
                listeMembresComplet.add(m);
            }

            String sqlDemandes = "SELECT br.id, m.name as m_nom, b.title as b_titre, br.date_retour_prevue " +
                                 "FROM borrow_record br " +
                                 "JOIN member m ON br.member_id = m.id " +
                                 "JOIN book b ON br.book_id = b.id " +
                                 "WHERE br.status = 'EN_ATTENTE'";
            
            ResultSet rsDem = conn.createStatement().executeQuery(sqlDemandes);
            while (rsDem.next()) {
                Map<String, String> dem = new HashMap<>();
                dem.put("id", String.valueOf(rsDem.getInt("id")));
                dem.put("membre", rsDem.getString("m_nom"));
                dem.put("livre", rsDem.getString("b_titre"));
                dem.put("date_retour", String.valueOf(rsDem.getDate("date_retour_prevue")));
                listeDemandes.add(dem);
            }

            request.setAttribute("listeMembres", listeMembresComplet);
            request.setAttribute("listeDemandes", listeDemandes);
            request.getRequestDispatcher("liste_membres.jsp").forward(request, response);
        } catch (Exception e) { 
            e.printStackTrace();
            response.getWriter().println("Erreur : " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        try (Connection conn = DBConnector.getConnection()) {
            if ("ajouterMembre".equals(action)) {
                String sql = "INSERT INTO member (name, email, username, password) VALUES (?, ?, ?, ?)";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, request.getParameter("nom"));
                ps.setString(2, request.getParameter("email"));
                ps.setString(3, request.getParameter("username"));
                ps.setString(4, request.getParameter("password"));
                ps.executeUpdate();
            } 
            else if ("decider".equals(action)) {
                String id = request.getParameter("idEmprunt");
                String decision = request.getParameter("decision");
                PreparedStatement ps = conn.prepareStatement("UPDATE borrow_record SET status = ? WHERE id = ?");
                ps.setString(1, decision);
                ps.setInt(2, Integer.parseInt(id));
                ps.executeUpdate();

                String nvStatut = "ACCEPTE".equals(decision) ? "EMPRUNTE" : "DISPONIBLE";
                String sqlLivre = "UPDATE book SET status = ? WHERE id = (SELECT book_id FROM borrow_record WHERE id = ?)";
                PreparedStatement psL = conn.prepareStatement(sqlLivre);
                psL.setString(1, nvStatut);
                psL.setInt(2, Integer.parseInt(id));
                psL.executeUpdate();
            }
            else if ("rendre".equals(action)) {
                int idMembre = Integer.parseInt(request.getParameter("idMembre"));
                // 1. Remettre le livre en DISPONIBLE
                String sqlBack = "UPDATE book SET status = 'DISPONIBLE' WHERE id = (SELECT book_id FROM borrow_record WHERE member_id = ? AND status = 'ACCEPTE')";
                PreparedStatement ps1 = conn.prepareStatement(sqlBack);
                ps1.setInt(1, idMembre);
                ps1.executeUpdate();
                // 2. Supprimer l'emprunt actif
                PreparedStatement ps2 = conn.prepareStatement("DELETE FROM borrow_record WHERE member_id = ? AND status = 'ACCEPTE'");
                ps2.setInt(1, idMembre);
                ps2.executeUpdate();
            }
        } catch (SQLException e) { e.printStackTrace(); }
        response.sendRedirect("AdminServlet"); 
    }
}