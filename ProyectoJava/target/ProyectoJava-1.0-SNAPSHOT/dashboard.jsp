<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Verificar que el usuario esté logueado
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String nombreUsuario = (String) session.getAttribute("nombreUsuario");
    Integer idUsuario = (Integer) session.getAttribute("idUsuario");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Sistema de Tareas</title>
    <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap');
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Montserrat", sans-serif;
        }

        body {
            background: #f0f4f3;
            min-height: 100vh;
        }

        .navbar {
            background: #3AB397;
            padding: 1rem 2rem;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .navbar h1 {
            font-size: 24px;
        }

        .nav-links {
            display: flex;
            gap: 20px;
            align-items: center;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 5px;
            transition: background 0.3s;
        }

        .nav-links a:hover {
            background: rgba(255,255,255,0.2);
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .logout-btn {
            background: white;
            color: #3AB397;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
        }

        .logout-btn:hover {
            background: #f0f0f0;
        }

        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .welcome-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }

        .welcome-card h2 {
            color: #3AB397;
            margin-bottom: 1rem;
        }

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-top: 2rem;
        }

        .action-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
            cursor: pointer;
            transition: transform 0.3s;
            text-decoration: none;
            color: inherit;
        }

        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .action-card ion-icon {
            font-size: 48px;
            color: #3AB397;
            margin-bottom: 1rem;
        }

        .action-card h3 {
            color: #333;
            margin-bottom: 0.5rem;
        }

        .action-card p {
            color: #666;
            font-size: 14px;
        }
    </style>
</head>
<body>
<nav class="navbar">
    <h1>📚 Sistema de Tareas Académicas</h1>
    <div class="user-info">
        <div class="nav-links">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="tareas">Tareas</a>
            <a href="materias">Materias</a>
            <a href="recordatorios">Recordatorios</a>
        </div>
        <span>👤 <%= nombreUsuario %></span>
        <form action="logout" method="post" style="margin: 0;">
            <button type="submit" class="logout-btn">Cerrar Sesión</button>
        </form>
    </div>
</nav>

<div class="container">
    <div class="welcome-card">
        <h2>¡Bienvenido, <%= nombreUsuario %>!</h2>
        <p>Gestiona tus tareas académicas de manera eficiente</p>
    </div>

    <div class="quick-actions">
        <a href="tareas?action=nueva" class="action-card">
            <ion-icon name="add-circle-outline"></ion-icon>
            <h3>Nueva Tarea</h3>
            <p>Registra una nueva tarea académica</p>
        </a>

        <a href="tareas" class="action-card">
            <ion-icon name="list-outline"></ion-icon>
            <h3>Mis Tareas</h3>
            <p>Ver todas tus tareas pendientes</p>
        </a>

        <a href="materias" class="action-card">
            <ion-icon name="book-outline"></ion-icon>
            <h3>Materias</h3>
            <p>Administra tus materias</p>
        </a>

        <a href="recordatorios" class="action-card">
            <ion-icon name="notifications-outline"></ion-icon>
            <h3>Recordatorios</h3>
            <p>Ver alertas de tareas próximas</p>
        </a>
    </div>
</div>
</body>
</html>