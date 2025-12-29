<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Espace Membre | SmartLibrary</title>
    <style>
        :root {
            --primary: #2c3e50;
            --accent: #3498db;
            --white: #ffffff;
            --glass-bg: rgba(255, 255, 255, 0.98);
            --gold: #f1c40f;
        }

        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            /* Fond dégradé sombre cohérent avec le catalogue et l'admin */
            background: linear-gradient(135deg, #1e293b 0%, #334155 100%);
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: var(--white);
        }

        .nav {
            background: rgba(44, 62, 80, 0.6);
            backdrop-filter: blur(10px);
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .nav strong { font-size: 1.4rem; letter-spacing: 1px; }

        .nav .logout {
            color: var(--white);
            text-decoration: none;
            padding: 8px 16px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 8px;
            font-size: 0.9rem;
            transition: 0.3s;
        }

        .nav .logout:hover {
            background: rgba(231, 76, 60, 0.8);
            border-color: transparent;
        }

        .container {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .welcome-card {
            background: var(--glass-bg);
            color: #1e293b; /* Texte sombre sur carte claire pour lisibilité */
            padding: 50px;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
            max-width: 600px;
            width: 100%;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        /* Décoration subtile */
        .welcome-card::before {
            content: "📖";
            position: absolute;
            top: -20px;
            right: -20px;
            font-size: 8rem;
            opacity: 0.05;
        }

        h2 {
            font-size: 2.2rem;
            margin-bottom: 10px;
            color: var(--primary);
        }

        p {
            font-size: 1.1rem;
            color: #64748b;
            line-height: 1.6;
        }

        .user-name {
            color: var(--accent);
            font-weight: 800;
        }

        .action-area {
            margin-top: 40px;
        }

        .btn-catalog {
            background: var(--accent);
            color: white;
            text-decoration: none;
            padding: 18px 35px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: bold;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            transition: 0.3s;
            box-shadow: 0 8px 20px rgba(52, 152, 219, 0.3);
        }

        .btn-catalog:hover {
            background: #2980b9;
            transform: translateY(-3px);
            box-shadow: 0 12px 25px rgba(52, 152, 219, 0.4);
        }

        .footer-quote {
            margin-top: 30px;
            font-style: italic;
            font-size: 0.9rem;
            color: #94a3b8;
        }
    </style>
</head>
<body>
    <div class="nav">
        <strong>📚 SmartLibrary</strong>
        <div>
            Connecté en tant que <span style="font-weight: bold; color: var(--gold);">${user.name}</span> | 
            <a href="login.jsp" class="logout">Déconnexion</a>
        </div>
    </div>

    <div class="container">
        <div class="welcome-card">
            <h2>Espace Lecteur</h2>
            <p>Heureux de vous revoir, <span class="user-name">${user.name}</span> !<br> 
            Des milliers de livres vous attendent. Quelle sera votre prochaine aventure ?</p>
            
            <div class="action-area">
                <a href="LivreServlet" class="btn-catalog">
                    <span>📖</span> Explorer le Catalogue
                </a>
            </div>

            <div class="footer-quote">
                "La lecture est une amitié." — Marcel Proust
            </div>
        </div>
    </div>
</body>
</html>