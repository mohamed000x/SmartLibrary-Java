<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion | SmartLibrary</title>
    <style>
        :root {
            --primary-color: #2c3e50;
            --accent-color: #3498db;
            --gold: #f1c40f;
            --text-light: #ecf0f1;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(rgba(44, 62, 80, 0.8), rgba(44, 62, 80, 0.8)), 
                        url('https://images.unsplash.com/photo-1507842217343-583bb7270b66?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
            width: 100%;
            max-width: 400px;
            text-align: center;
            color: white;
        }

        .logo-area {
            margin-bottom: 30px;
        }

        .logo-area h1 {
            margin: 0;
            font-size: 2.5em;
            letter-spacing: 2px;
            color: var(--text-light);
        }

        .logo-area p {
            margin: 5px 0 0;
            font-style: italic;
            color: var(--gold);
            font-size: 0.9em;
        }

        .input-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .input-group label {
            display: block;
            margin-bottom: 8px;
            font-size: 0.9em;
            color: var(--text-light);
        }

        .input-group input {
            width: 100%;
            padding: 12px 15px;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 8px;
            color: white;
            font-size: 1em;
            box-sizing: border-box;
            transition: 0.3s;
        }

        .input-group input:focus {
            outline: none;
            border-color: var(--accent-color);
            background: rgba(255, 255, 255, 0.2);
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: var(--accent-color);
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: bold;
            font-size: 1.1em;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
            box-shadow: 0 4px 15px rgba(52, 152, 219, 0.3);
        }

        .btn-login:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(52, 152, 219, 0.5);
        }

        .error-msg {
            background: rgba(231, 76, 60, 0.2);
            color: #ff7675;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 0.9em;
            border-left: 4px solid #e74c3c;
        }

        .footer-info {
            margin-top: 25px;
            font-size: 0.8em;
            color: rgba(255, 255, 255, 0.6);
        }
    </style>
</head>
<body>

    <div class="login-container">
        <div class="logo-area">
            <h1>📖</h1>
            <h1>SmartLibrary</h1>
            <p>Le portail du savoir universel</p>
        </div>

        <c:if test="${not empty error}">
            <div class="error-msg">
                ⚠️ ${error}
            </div>
        </c:if>

        <form action="LoginServlet" method="post">
            <div class="input-group">
                <label>Nom d'utilisateur ou Email</label>
                <input type="text" name="login" placeholder="Entrez votre identifiant" required>
            </div>

            <div class="input-group">
                <label>Mot de passe</label>
                <input type="password" name="password" placeholder="••••••••" required>
            </div>

            <button type="submit" class="btn-login">S'AUTHENTIFIER</button>
        </form>

        <div class="footer-info">
            &copy; 2025 SmartLibrary System v2.0
        </div>
    </div>

</body>
</html>