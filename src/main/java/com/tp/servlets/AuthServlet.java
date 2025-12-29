package com.tp.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/hellouser") // 
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Cette méthode gère l'envoi du formulaire (méthode="post")
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
                          throws ServletException, IOException {
        
        // 1. Récupérer le nom envoyé par le formulaire
        String nomSaisi = request.getParameter("nom"); 
        
        // 2. Définir le contenu de la réponse
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        // 3. Afficher le message requis : "Bonjour + nom de l’utilisateur"
        out.println("<!DOCTYPE html><html><head><title>Salutation</title></head><body>");
        out.println("<h1>Bonjour, " + nomSaisi + "</h1>"); 
        out.println("<p><a href=\"auth_form.html\">Retour au formulaire</a></p>");
        out.println("</body></html>");
    }
    
    // Ajouté pour éviter l'erreur 405 si l'utilisateur tape l'URL directement
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Redirige l'utilisateur vers le formulaire si la Servlet est appelée directement
        response.sendRedirect("auth_form.html");
    }
}