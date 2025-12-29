<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Reçu d'Emprunt - SmartLibrary</title>
    <style>
        body { font-family: 'Courier New', Courier, monospace; padding: 50px; }
        .receipt-box { border: 2px solid #000; padding: 20px; width: 500px; margin: auto; }
        .header { text-align: center; border-bottom: 2px dashed #000; margin-bottom: 20px; padding-bottom: 10px; }
        .row { margin: 10px 0; font-size: 1.2em; }
        .label { font-weight: bold; }
        .footer { margin-top: 30px; text-align: center; font-size: 0.9em; }
        @media print { .no-print { display: none; } } /* Cache le bouton imprimer sur le papier */
    </style>
</head>
<body onload="window.print()"> <div class="receipt-box">
        <div class="header">
            <h1>SmartLibrary</h1>
            <p>Ticket de Prêt Officiel</p>
        </div>

        <div class="row"><span class="label">Livre ID:</span> #<%= request.getParameter("bookId") %></div>
        <div class="row"><span class="label">Titre:</span> <%= request.getParameter("title") %></div>
        <div class="row"><span class="label">Membre (Email):</span> <%= request.getParameter("email") %></div>
        <div class="row"><span class="label">Date de Prêt:</span> <%= new java.util.Date() %></div>
        <div class="row" style="color: red;"><span class="label">RETOUR PRÉVU LE:</span> <%= request.getParameter("dateRetour") %></div>

        <div class="footer">
            <p>Merci de prendre soin de cet ouvrage.<br>Tout retard sera sanctionné.</p>
            <p>__________________________<br>Signature de l'Admin</p>
        </div>
    </div>

    <div style="text-align:center; margin-top:20px;" class="no-print">
        <button onclick="window.close()">Fermer cette fenêtre</button>
    </div>
</body>
</html>