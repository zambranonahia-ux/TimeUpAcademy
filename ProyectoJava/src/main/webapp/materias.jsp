<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.proyectojava.model.Materia" %>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String nombreUsuario = (String) session.getAttribute("nombreUsuario");
    List<Materia> materias = (List<Materia>) request.getAttribute("materias");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Mis Materias</title>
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

        .logout-btn {
            background: white;
            color: #3AB397;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
        }

        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .page-header {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }

        .page-header h2 {
            color: #3AB397;
            margin-bottom: 0.5rem;
        }

        .message {
            padding: 1rem;
            border-radius: 5px;
            margin-bottom: 1rem;
        }

        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .form-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #333;
            font-weight: 600;
        }

        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }

        .color-picker-container {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .color-picker-container input[type="color"] {
            width: 60px;
            height: 40px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn {
            background: #3AB397;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
        }

        .btn:hover {
            background: #2F8E78;
        }

        .materias-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 1.5rem;
        }

        .materia-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: relative;
            border-left: 5px solid;
        }

        .materia-card h3 {
            margin-bottom: 1rem;
            color: #333;
        }

        .materia-actions {
            display: flex;
            gap: 10px;
        }

        .btn-delete {
            background: #dc3545;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
        }

        .btn-delete:hover {
            background: #c82333;
        }
    </style>
</head>
<body>
<nav class="navbar">
    <h1>📚 Mis Materias</h1>
    <div class="nav-links">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="materias">Materias</a>
        <a href="tareas">Tareas</a>
        <span>👤 <%= nombreUsuario %></span>
        <form action="logout" method="post" style="margin: 0;">
            <button type="submit" class="logout-btn">Cerrar Sesión</button>
        </form>
    </div>
</nav>

<div class="container">
    <div class="page-header">
        <h2>Gestión de Materias</h2>
        <p>Administra las materias de tus tareas académicas</p>
    </div>

    <% if (request.getAttribute("success") != null) { %>
    <div class="message success">
        <%= request.getAttribute("success") %>
    </div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    <div class="message error">
        <%= request.getAttribute("error") %>
    </div>
    <% } %>

    <div class="form-card">
        <h3>Agregar Nueva Materia</h3>
        <form action="materias" method="post">
            <div class="form-group">
                <label>Nombre de la Materia:</label>
                <input type="text" name="nombreMateria" placeholder="Ej: Matemáticas" required>
            </div>
            <div class="form-group">
                <label>Color:</label>
                <div class="color-picker-container">
                    <input type="color" name="color" value="#3AB397">
                    <span>Selecciona un color para identificar la materia</span>
                </div>
            </div>
            <button type="submit" class="btn">Agregar Materia</button>
        </form>
    </div>

    <h3 style="margin-bottom: 1rem;">Mis Materias</h3>

    <% if (materias == null || materias.isEmpty()) { %>
    <div class="form-card">
        <p>No tienes materias registradas. Agrega tu primera materia arriba.</p>
    </div>
    <% } else { %>
    <div class="materias-grid">
        <% for (Materia materia : materias) { %>
        <div class="materia-card" style="border-left-color: <%= materia.getColor() %>;">
            <h3><%= materia.getNombreMateria() %></h3>
            <div class="materia-actions">
                <a href="materias?action=eliminar&id=<%= materia.getIdMateria() %>"
                   onclick="return confirm('¿Estás seguro de eliminar esta materia?')">
                    <button class="btn-delete">Eliminar</button>
                </a>
            </div>
        </div>
        <% } %>
    </div>
    <% } %>
</div>
</body>
</html>