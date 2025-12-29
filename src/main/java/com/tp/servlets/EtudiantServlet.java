package com.tp.servlets;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.tp.beans.Etudiant;

@WebServlet("/EtudiantServlet")
public class EtudiantServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nom = request.getParameter("nom");
        String ageStr = request.getParameter("age");

        // Tâche 1: Validation
        if (nom == null || nom.trim().isEmpty() || ageStr == null || ageStr.isEmpty() || Integer.parseInt(ageStr) <= 0) {
            request.setAttribute("errorMsg", "Erreur : Le nom est requis et l'âge doit être positif.");
            request.getRequestDispatcher("accueil.jsp").forward(request, response);
            return;
        }

        int age = Integer.parseInt(ageStr);

        try (Connection conn = DBConnector.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("INSERT INTO students (name, age) VALUES (?, ?)");
            ps.setString(1, nom);
            ps.setInt(2, age);
            ps.executeUpdate();
            
            // Tâche 2: Message de Confirmation
            request.setAttribute("successMsg", "Étudiant ajouté avec succès");
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Etudiant> maListe = new ArrayList<>();
        try (Connection conn = DBConnector.getConnection()) {
            ResultSet rs = conn.createStatement().executeQuery("SELECT name, age FROM students");
            while (rs.next()) {
                Etudiant e = new Etudiant();
                e.setNom(rs.getString("name"));
                e.setAge(rs.getInt("age"));
                maListe.add(e);
            }
        } catch (SQLException e) { e.printStackTrace(); }

        request.setAttribute("maListe", maListe);
        request.getRequestDispatcher("liste.jsp").forward(request, response);
    }
}