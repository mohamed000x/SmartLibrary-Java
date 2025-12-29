<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin | SmartLibrary</title>
    <style>
        :root {
            --sidebar-width: 260px;
            --primary: #2c3e50;
            --secondary: #34495e;
            --accent: #3498db;
            --success: #27ae60;
            --warning: #e67e22;
            --bg-body: #f8fafc;
            --white: #ffffff;
        }

        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            margin: 0;
            background-color: var(--bg-body);
            display: flex;
        }

        /* Barre latérale */
        .sidebar {
            width: var(--sidebar-width);
            background-color: var(--primary);
            height: 100vh;
            color: white;
            position: fixed;
            padding: 20px;
            box-sizing: border-box;
            display: flex;
            flex-direction: column;
        }

        .sidebar h1 {
            font-size: 1.5rem;
            margin-bottom: 40px;
            text-align: center;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            padding-bottom: 20px;
        }

        .sidebar nav a {
            color: #bdc3c7;
            text-decoration: none;
            padding: 12px 15px;
            display: block;
            border-radius: 8px;
            margin-bottom: 10px;
            transition: 0.3s;
        }

        .sidebar nav a:hover, .sidebar nav a.active {
            background-color: var(--accent);
            color: white;
        }

        .logout-btn {
            margin-top: auto;
            background: rgba(231, 76, 60, 0.2);
            color: #e74c3c;
            text-align: center;
            padding: 10px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
        }

        /* Contenu principal */
        .main-content {
            margin-left: var(--sidebar-width);
            flex: 1;
            padding: 40px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .user-welcome h2 { margin: 0; color: var(--primary); }
        .user-welcome p { margin: 5px 0 0; color: #64748b; }

        /* Grille des formulaires */
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .card {
            background: var(--white);
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
        }

        .card h3 {
            margin-top: 0;
            font-size: 1.2rem;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* Formulaires */
        label { display: block; margin-bottom: 8px; font-weight: 500; color: #475569; font-size: 0.9rem; }
        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            box-sizing: border-box;
            background: #f1f5f9;
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .btn-add-book { background-color: var(--success); }
        .btn-add-member { background-color: var(--accent); }
        button:hover { opacity: 0.9; transform: translateY(-1px); }

        /* Alertes */
        .alert {
            background: #dcfce7;
            color: #166534;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
            border-left: 5px solid var(--success);
        }

        /* Quick Links */
        .quick-actions {
            display: flex;
            gap: 15px;
        }

        .action-card {
            flex: 1;
            background: var(--white);
            padding: 20px;
            border-radius: 12px;
            text-decoration: none;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 15px;
            transition: 0.3s;
            border: 1px solid transparent;
        }

        .action-card:hover {
            border-color: var(--accent);
            transform: translateY(-3px);
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
        }

        .icon-box {
            width: 45px;
            height: 45px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <h1>SmartLibrary</h1>
        <nav>
            <a href="admin_dashboard.jsp" class="active">🏠 Dashboard</a>
            <a href="LivreServlet">📚 Catalogue Livres</a>
            <a href="AdminServlet">👥 Membres & Demandes</a>
        </nav>
        <a href="login.jsp" class="logout-btn">Déconnexion</a>
    </div>

    <div class="main-content">
        <div class="header">
            <div class="user-welcome">
                <h2>Bonjour, ${user.username} </h2>
                <p>Voici ce qui se passe dans votre bibliothèque aujourd'hui.</p>
            </div>
        </div>

        <c:if test="${not empty msgSucces or not empty msg}">
            <div class="alert">
                ✨ ${msgSucces} ${msg}
            </div>
        </c:if>

        <div class="grid">
            <div class="card">
                <h3>📖 Nouveau Livre</h3>
                <form action="LivreServlet" method="post">
                    <label>Titre de l'ouvrage</label>
                    <input type="text" name="titre" placeholder="L'Art de la Guerre" required>
                    
                    <label>Auteur</label>
                    <input type="text" name="auteur" placeholder="Sun Tzu" required>
                    
                    <button type="submit" class="btn-add-book">Ajouter au stock</button>
                </form>
            </div>

            <div class="card">
                <h3>👤 Inscrire un Membre</h3>
                <form action="AdminServlet" method="post">
                    <input type="hidden" name="action" value="ajouterMembre">
                    <label>Nom complet</label>
                    <input type="text" name="nom" required>
                    
                    <label>Email</label>
                    <input type="email" name="email" required>
                    
                    <label>Username</label>
                    <input type="text" name="username" required>
                    
                    <label>Mot de passe</label>
                    <input type="text" name="password" required>
                    
                    <button type="submit" class="btn-add-member">Créer le profil</button>
                </form>
            </div>
        </div>

        <h3>⚡ Actions Rapides</h3>
        <div class="quick-actions">
            <a href="LivreServlet" class="action-card">
                <div class="icon-box" style="background: #e0f2fe; color: #0369a1;">📂</div>
                <div>
                    <strong style="display:block">Inventaire</strong>
                    <small style="color: #64748b">Voir tous les livres</small>
                </div>
            </a>

            <a href="AdminServlet" class="action-card">
                <div class="icon-box" style="background: #ffedd5; color: #9a3412;">⏳</div>
                <div>
                    <strong style="display:block">Demandes</strong>
                    <small style="color: #64748b">Gérer les emprunts</small>
                </div>
            </a>
        </div>
    </div>

</body>
</html>