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
            /* Fond dégradé sombre pour faire ressortir le tableau */
            background: linear-gradient(135deg, #1e293b 0%, #334155 100%);
            margin: 0;
            padding: 40px;
            color: var(--white);
            min-height: 100vh;
        }

        .container {
            max-width: 1100px;
            margin: 0 auto;
        }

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
            text-shadow: 0 2px 4px rgba(0,0,0,0.2);
            display: flex;
            align-items: center;
            gap: 15px;
        }

        /* Amélioration visuelle du tableau */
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

        tr:last-child td { border-bottom: none; }
        
        /* Effet de surbrillance sur les lignes */
        tr:hover { background-color: #f8fafc; }

        /* Status Badges - Plus vibrants */
        .badge {
            padding: 8px 14px;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: 700;
            display: inline-block;
            text-transform: uppercase;
        }
        .status-ok { background: #d1fae5; color: #065f46; border: 1px solid #34d399; }
        .status-wait { background: #fef3c7; color: #92400e; border: 1px solid #fbbf24; }
        .status-no { background: #fee2e2; color: #991b1b; border: 1px solid #f87171; }

        /* Actions */
        .btn-delete {
            color: var(--danger);
            text-decoration: none;
            padding: 8px 12px;
            border-radius: 6px;
            transition: 0.2s;
            font-weight: 600;
            border: 1px solid #fecaca;
        }
        .btn-delete:hover { background: var(--danger); color: white; border-color: var(--danger); }

        .btn-demander {
            background: var(--accent);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: 0.3s;
            box-shadow: 0 4px 10px rgba(52, 152, 219, 0.3);
        }
        .btn-demander:hover { 
            background: #2980b9; 
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(52, 152, 219, 0.4);
        }

        .back-link {
            text-decoration: none;
            color: var(--accent);
            background: rgba(255, 255, 255, 0.1);
            padding: 10px 20px;
            border-radius: 10px;
            font-weight: 600;
            transition: 0.3s;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        .back-link:hover {
            background: var(--accent);
            color: white;
        }

        .alert-success {
            background: #10b981;
            color: white;
            padding: 15px 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            font-weight: 600;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
        }
        
        input[type="date"] {
            padding: 8px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            margin-right: 10px;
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
    
    <c:if test="${not empty msgSucces}">
        <div class="alert-success">🚀 Succès : ${msgSucces}</div>
    </c:if>

    <div class="card-table">
        <table>
            <thead>
                <tr>
                    <th>Ref</th>
                    <th>Titre du Livre</th>
                    <th>Auteur</th>
                    <th>État</th>
                    <th style="text-align: right;">Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${livres}" var="l">
                    <tr>
                        <td style="color: #64748b; font-family: monospace; font-weight: bold;">#${l.id}</td>
                        <td style="font-weight: 700; color: var(--primary); font-size: 1.1rem;">${l.titre}</td>
                        <td style="color: #475569;">${l.auteur}</td>
                        <td>
                            <c:choose>
                                <c:when test="${l.statut == 'DISPONIBLE'}">
                                    <span class="badge status-ok">En Stock</span>
                                </c:when>
                                <c:when test="${l.statut == 'RESERVE'}">
                                    <span class="badge status-wait">En Attente</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge status-no">Emprunté</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td style="text-align: right;">
                            <c:if test="${role == 'ADMIN'}">
                                <a href="LivreServlet?action=supprimer&id=${l.id}" class="btn-delete" onclick="return confirm('Supprimer définitivement ?')">
                                    Retirer
                                </a>
                            </c:if>
                            
                            <c:if test="${role == 'MEMBER' && l.statut == 'DISPONIBLE'}">
                                <form action="EmpruntServlet" method="post" style="display: inline-flex; align-items: center;">
                                    <input type="hidden" name="idLivre" value="${l.id}">
                                    <input type="date" name="dateRetour" required>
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