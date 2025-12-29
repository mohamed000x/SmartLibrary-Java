package com.tp.servlets;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.tp.beans.Livre;

@WebServlet("/LivreServlet")
public class LivreServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest requete, HttpServletResponse reponse) throws ServletException, IOException {
        String titre = requete.getParameter("titre");
        String auteur = requete.getParameter("auteur");

        try (Connection conn = DBConnector.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("INSERT INTO book (title, author, status) VALUES (?, ?, 'DISPONIBLE')");
            ps.setString(1, titre);
            ps.setString(2, auteur);
            ps.executeUpdate();
            
            requete.setAttribute("msgSucces", "Le livre '" + titre + "' a été ajouté !");
        } catch (SQLException e) { e.printStackTrace(); }

        doGet(requete, reponse); 
    }

    protected void doGet(HttpServletRequest requete, HttpServletResponse reponse) throws ServletException, IOException {
        String action = requete.getParameter("action");
        String idParam = requete.getParameter("id");

        try (Connection conn = DBConnector.getConnection()) {
            
            // --- NOUVELLE LOGIQUE DE SUPPRESSION ---
            if ("supprimer".equals(action) && idParam != null) {
                int id = Integer.parseInt(idParam);
                
                // 1. Supprimer d'abord les records d'emprunt liés (Clé étrangère)
                PreparedStatement ps1 = conn.prepareStatement("DELETE FROM borrow_record WHERE book_id = ?");
                ps1.setInt(1, id);
                ps1.executeUpdate();

                // 2. Supprimer le livre
                PreparedStatement ps2 = conn.prepareStatement("DELETE FROM book WHERE id = ?");
                ps2.setInt(1, id);
                ps2.executeUpdate();
                
                requete.setAttribute("msgSucces", "Livre supprimé avec succès !");
            }

            // --- AFFICHAGE DE LA LISTE ---
            List<Livre> listeLivres = new ArrayList<>();
            ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM book ORDER BY id DESC");
            while (rs.next()) {
                Livre l = new Livre();
                l.setId(rs.getInt("id"));
                l.setTitre(rs.getString("title")); // On garde title car ta DB est en anglais
                l.setAuteur(rs.getString("author"));
                l.setStatut(rs.getString("status"));
                listeLivres.add(l);
            }
            requete.setAttribute("livres", listeLivres);

        } catch (SQLException e) { 
            e.printStackTrace(); 
        }

        requete.getRequestDispatcher("liste_livres.jsp").forward(requete, reponse);
    }
}