<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Supervision Membres | SmartLibrary</title>
    <style>
        :root {
            --primary: #2c3e50;
            --accent: #3498db;
            --glass-bg: rgba(255, 255, 255, 0.98);
            --white: #ffffff;
            --success: #10b981;
            --danger: #ef4444;
            --warning: #f59e0b;
            --purple: #8e44ad;
            --text-dark: #1e293b;
            --text-muted: #64748b;
        }

        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            background: linear-gradient(135deg, #1e293b 0%, #334155 100%);
            margin: 0;
            padding: 30px;
            color: var(--white);
            min-height: 100vh;
        }

        .container { max-width: 1200px; margin: 0 auto; }

        .header-nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .back-link {
            text-decoration: none;
            color: var(--accent);
            background: rgba(255, 255, 255, 0.1);
            padding: 10px 20px;
            border-radius: 10px;
            font-weight: 600;
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: 0.3s;
        }
        .back-link:hover { background: var(--accent); color: white; }

        .section {
            background: var(--glass-bg);
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
            margin-bottom: 35px;
            color: var(--text-dark);
        }

        h3 {
            margin: 0 0 20px 0;
            color: var(--primary);
            font-size: 1.4rem;
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f1f5f9;
        }

        table { width: 100%; border-collapse: collapse; }
        th {
            text-align: left;
            padding: 15px;
            background: #f8fafc;
            color: var(--text-muted);
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        td { padding: 15px; border-bottom: 1px solid #f1f5f9; vertical-align: middle; }

        /* Badges et Boutons */
        .badge { padding: 6px 12px; border-radius: 8px; font-size: 0.75rem; font-weight: 800; }
        .late { background: #fee2e2; color: var(--danger); border: 1px solid #f87171; }
        .on-time { background: #d1fae5; color: var(--success); border: 1px solid #34d399; }

        .btn {
            border: none; padding: 10px 16px; border-radius: 8px; font-weight: 700;
            cursor: pointer; transition: 0.2s; text-decoration: none; display: inline-flex; align-items: center; gap: 8px;
        }
        .btn-rendre { background: var(--accent); color: white; }
        .btn-print { background: var(--purple); color: white; }
        .btn-accept { background: var(--success); color: white; }
        .btn-refuse { background: white; color: var(--danger); border: 1px solid var(--danger); }
        .btn:hover { transform: translateY(-2px); opacity: 0.9; }

        .action-group { display: flex; gap: 10px; }
        code { background: #e2e8f0; padding: 4px 8px; border-radius: 6px; color: var(--primary); }
    </style>
</head>
<body>

<div class="container">
    <div class="header-nav">
        <h2>Supervision des Membres</h2>
        <a href="admin_dashboard.jsp" class="back-link">⬅ Dashboard</a>
    </div>

    <div class="section">
        <h3>📋 Livres en circulation</h3>
        <table>
            <thead>
                <tr>
                    <th>Membre</th>
                    <th>Identifiant</th>
                    <th>Ouvrage</th>
                    <th>Retour</th>
                    <th>Statut</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${listeMembres}" var="m">
                    <tr>
                        <td>
                            <strong style="display:block;"><c:out value="${m.name}"/></strong>
                            <small style="color:var(--text-muted);"><c:out value="${m.email}"/></small>
                        </td>
                        <td><code><c:out value="${m.username}"/></code></td>
                        <td>
                            <c:choose>
                                <c:when test="${not empty m.livre}">
                                    <span style="font-weight:700;">📖 <c:out value="${m.livre}"/></span>
                                </c:when>
                                <c:otherwise><span style="color:#cbd5e1; font-style:italic;">Aucun prêt</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td><b><c:out value="${not empty m.dateRetour ? m.dateRetour : '--'}"/></b></td>
                        <td>
                            <c:if test="${not empty m.livre}">
                                <span class="badge ${m.retard == 'OUI' ? 'late' : 'on-time'}">
                                    <c:out value="${m.retard == 'OUI' ? '⚠️ RETARD' : '✅ À TEMPS'}"/>
                                </span>
                            </c:if>
                        </td>
                        <td>
                            <c:if test="${not empty m.livre}">
                                <div class="action-group">
                                    <form action="AdminServlet" method="post" style="margin:0;">
                                        <input type="hidden" name="action" value="rendre">
                                        <input type="hidden" name="idMembre" value="${m.id}">
                                        <button type="submit" class="btn btn-rendre">Rendu</button>
                                    </form>
                                    <a href="recu_emprunt.jsp?name=${m.name}&email=${m.email}&title=${m.livre}&dateRetour=${m.dateRetour}" target="_blank" class="btn btn-print">Reçu</a>
                                </div>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="section" style="border-top: 5px solid var(--warning);">
        <h3>⏳ Demandes d'Emprunt en attente</h3>
        <c:choose>
            <c:when test="${empty listeDemandes}">
                <p style="text-align:center; padding:20px; color:var(--text-muted); font-style:italic;">Aucune demande à valider pour le moment.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Candidat</th>
                            <th>Livre demandé</th>
                            <th>Retour prévu</th>
                            <th>Décision</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${listeDemandes}" var="d">
                            <tr>
                                <td><strong><c:out value="${d.membre}"/></strong></td>
                                <td>📖 <c:out value="${d.livre}"/></td>
                                <td><b style="color:var(--warning);"><c:out value="${d.date_retour}"/></b></td>
                                <td>
                                    <form action="AdminServlet" method="post" class="action-group">
                                        <input type="hidden" name="action" value="decider">
                                        <input type="hidden" name="idEmprunt" value="${d.id}">
                                        <button type="submit" name="decision" value="ACCEPTE" class="btn btn-accept">Accepter</button>
                                        <button type="submit" name="decision" value="REFUSE" class="btn btn-refuse" onclick="return confirm('Refuser ?')">Refuser</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>

</div>

</body>
</html>