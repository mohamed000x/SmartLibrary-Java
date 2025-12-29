<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head><title>Liste des Étudiants</title></head>
<body>
    <c:if test="${not empty successMsg}">
        <p style="color:green; font-weight:bold;">${successMsg}</p>
    </c:if>

    <h2>Liste des Étudiants</h2>

    <c:choose>
        <c:when test="${empty maListe}">
            <p>Aucun étudiant enregistré</p>
        </c:when>
        <c:otherwise>
            <table border="1" cellpadding="10">
                <tr>
                    <th>Nom</th>
                    <th>Âge</th>
                    <th>Statut</th>
                </tr>
                <c:forEach items="${maListe}" var="std">
                    <tr>
                        <td>${std.nom}</td>
                        <td>${std.age}</td>
                        <td>
                            <c:choose>
                                <c:when test="${std.age >= 18}">Majeur</c:when>
                                <c:otherwise>Mineur</c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>

    <br>
    <a href="accueil.jsp">Ajouter un autre étudiant</a>
</body>
</html>