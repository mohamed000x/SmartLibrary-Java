package com.tp.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime; 
import java.time.format.DateTimeFormatter; 
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/dateheure") 
public class DateHeureServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
                         throws ServletException, IOException {
        
        // 1. Obtenir la date et l'heure
        LocalDateTime maintenant = LocalDateTime.now();
        
        // 2. Définir un format
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMMM yyyy à HH:mm:ss");
        String dateFormatee = maintenant.format(formatter);
        
        // 3. Afficher la réponse
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html><html><head><title>Date du Serveur</title></head><body>");
        out.println("<h1>Exercice 4 : Affichage de la Date et de l'Heure</h1>");
        out.println("<p>Il est actuellement : <b>" + dateFormatee + "</b></p>");
        out.println("</body></html>");
    }
    
    // Vous pouvez laisser doPost() appeler doGet()
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}