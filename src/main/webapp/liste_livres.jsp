<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Catalogue | SmartLibrary</title>
    <style>
        :root {
            --primary: #2c3e50;
            --accent: #3498db;
            --glass-bg: rgba(255, 255, 255, 0.95);
            --white: #ffffff;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --text-main: #1e293b;
        }

        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            background: linear-gradient(135deg, #1e293b 0%, #334155 100%);
            margin: 0;
            padding: 40px;
            color: var(--white);
            min-height: 100vh;
        }

        .container { max-width: 1100px; margin: 0 auto; }

        .header-area {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        h2 {
            margin: 0;
            font-size: 2rem;
            color: var(--white);
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .card-table {
            background: var(--glass-bg);
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            color: var(--text-main);
        }

        th {
            background: #f1f5f9;
            padding: 20px;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: #475569;
            border-bottom: 2px solid #e2e8f0;
        }

        td {
            padding: 18px 20px;
            border-bottom: 1px solid #f1f5f9;
            font-size: 1rem;
        }

        tr:hover { background-color: #f8fafc; }

        /* Status Badges */
        .badge {
            padding: 8px 14px;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: 700;
            display: inline-block;
            text-transform: uppercase;
        }
        .status-ok { background: #d1fae5; color: #065f46; border: 1px solid #34d399; }
        .status-no { background: #fee2e2; color: #991b1b; border: 1px solid #f87171; }

        /* Bouton Supprimer (RESTURÉ) */
        .btn-delete {
            background: #fee2e2;
            color: var(--danger);
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 8px;
            transition: 0.2s;
            font-weight: 700;
            border: 1px solid #f87171;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .btn-delete:hover { 
            background: var(--danger); 
            color: white; 
            transform: scale(1.05);
        }

        .btn-demander {
            background: var(--accent);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
        }

        .back-link {
            text-decoration: none;
            color: var(--accent);
            background: rgba(255, 255, 255, 0.1);
            padding: 10px 20px;
            border-radius: 10px;
            font-weight: 600;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header-area">
        <h2>📖 Catalogue Royal</h2>
        <a href="${role == 'ADMIN' ? 'admin_dashboard.jsp' : 'member_dashboard.jsp'}" class="back-link">
            ⬅ Retour Dashboard
        </a>
    </div>

    <div class="card-table">
        <table>
            <thead>
                <tr>
                    <th>Ref</th>
                    <th>Titre du Livre</th>
                    <th>Auteur</th>
                    <th>État</th>
                    <th style="text-align: right;">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${livres}" var="l">
                    <tr>
                        <td style="color: #64748b; font-weight: bold;">#${l.id}</td>
                        <td style="font-weight: 700; color: var(--primary);">${l.titre}</td>
                        <td style="color: #475569;">${l.auteur}</td>
                        <td>
                            <c:choose>
                                <c:when test="${l.statut == 'DISPONIBLE'}">
                                    <span class="badge status-ok">En Stock</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge status-no">Emprunté</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td style="text-align: right;">
                            <%-- SECTION ADMIN : BOUTON SUPPRIMER RÉTABLI --%>
                            <c:if test="${role == 'ADMIN'}">
                                <a href="LivreServlet?action=supprimer&id=${l.id}" 
                                   class="btn-delete" 
                                   onclick="return confirm('Voulez-vous vraiment supprimer ce livre ?')">
                                   🗑 Retirer
                                </a>
                            </c:if>
                            
                            <%-- SECTION MEMBER : EMPRUNT --%>
                            <c:if test="${role == 'MEMBER' && l.statut == 'DISPONIBLE'}">
                                <form action="EmpruntServlet" method="post" style="display: inline-flex; align-items: center;">
                                    <input type="hidden" name="idLivre" value="${l.id}">
                                    <input type="date" name="dateRetour" required style="padding:8px; border-radius:8px; border:1px solid #ccc; margin-right:5px;">
                                    <button type="submit" class="btn-demander">Emprunter</button>
                                </form>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>