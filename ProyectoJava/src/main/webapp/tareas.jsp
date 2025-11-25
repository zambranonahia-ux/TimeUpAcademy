<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.proyectojava.model.Tarea" %>
<%@ page import="com.example.proyectojava.model.Materia" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.temporal.ChronoUnit" %>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String nombreUsuario = (String) session.getAttribute("nombreUsuario");
    List<Tarea> tareas = (List<Tarea>) request.getAttribute("tareas");
    List<Materia> materias = (List<Materia>) request.getAttribute("materias");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Mis Tareas</title>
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
            max-width: 1400px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .page-header {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .btn-primary {
            background: #3AB397;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary:hover {
            background: #2F8E78;
        }

        .filters {
            background: white;
            padding: 1.5rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }

        .filters h3 {
            margin-bottom: 1rem;
            color: #3AB397;
        }

        .filter-group {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }

        .filter-group select,
        .filter-group input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        .tareas-grid {
            display: grid;
            gap: 1.5rem;
        }

        .tarea-card {
            background: white;
            border-radius: 10px;
            padding: 1.5rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border-left: 5px solid;
            display: grid;
            grid-template-columns: auto 1fr auto;
            gap: 1rem;
            align-items: start;
        }

        .tarea-card.completada {
            opacity: 0.7;
            background: #f8f9fa;
        }

        .tarea-checkbox {
            width: 24px;
            height: 24px;
            cursor: pointer;
            margin-top: 5px;
        }

        .tarea-content h3 {
            margin-bottom: 0.5rem;
            color: #333;
        }

        .tarea-content.completada h3 {
            text-decoration: line-through;
        }

        .tarea-info {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-top: 10px;
            font-size: 14px;
            color: #666;
        }

        .tarea-info span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .badge-baja {
            background: #d4edda;
            color: #155724;
        }

        .badge-media {
            background: #fff3cd;
            color: #856404;
        }

        .badge-alta {
            background: #f8d7da;
            color: #721c24;
        }

        .badge-urgente {
            background: #721c24;
            color: white;
        }

        .tarea-actions {
            display: flex;
            gap: 10px;
            flex-direction: column;
        }

        .btn-edit, .btn-delete {
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 12px;
            text-decoration: none;
            text-align: center;
        }

        .btn-edit {
            background: #ffc107;
            color: #000;
        }

        .btn-delete {
            background: #dc3545;
            color: white;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .empty-state ion-icon {
            font-size: 64px;
            color: #3AB397;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
<nav class="navbar">
    <h1>📝 Mis Tareas</h1>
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
        <div>
            <h2>Gestión de Tareas</h2>
            <p>Organiza y administra tus tareas académicas</p>
        </div>
        <a href="tareas?action=nueva" class="btn-primary">+ Nueva Tarea</a>
    </div>

    <div class="filters">
        <h3>Filtros</h3>
        <form method="get" action="tareas">
            <div class="filter-group">
                <select name="materia">
                    <option value="">Todas las materias</option>
                    <% if (materias != null) {
                        for (Materia m : materias) { %>
                    <option value="<%= m.getIdMateria() %>"><%= m.getNombreMateria() %></option>
                    <%  }
                    } %>
                </select>

                <select name="prioridad">
                    <option value="">Todas las prioridades</option>
                    <option value="BAJA">Baja</option>
                    <option value="MEDIA">Media</option>
                    <option value="ALTA">Alta</option>
                    <option value="URGENTE">Urgente</option>
                </select>

                <input type="date" name="fecha" placeholder="Fecha">

                <button type="submit" class="btn-primary">Filtrar</button>
                <a href="tareas" class="btn-primary" style="background: #6c757d;">Limpiar</a>
            </div>
        </form>
    </div>

    <% if (tareas == null || tareas.isEmpty()) { %>
    <div class="empty-state">
        <ion-icon name="clipboard-outline"></ion-icon>
        <h3>No tienes tareas registradas</h3>
        <p>Comienza agregando tu primera tarea</p>
    </div>
    <% } else { %>
    <div class="tareas-grid">
        <%
            LocalDate hoy = LocalDate.now();
            for (Tarea tarea : tareas) {
                LocalDate fechaEntrega = tarea.getFechaEntrega().toLocalDate();
                long diasRestantes = ChronoUnit.DAYS.between(hoy, fechaEntrega);

                String colorBorde = "#3AB397";
                if (diasRestantes < 0) {
                    colorBorde = "#dc3545"; // Rojo - vencida
                } else if (diasRestantes == 0) {
                    colorBorde = "#ffc107"; // Amarillo - hoy
                } else if (diasRestantes <= 2) {
                    colorBorde = "#ff6b6b"; // Naranja - próxima
                }

                if (tarea.getNombreMateria() != null && tarea.getColorMateria() != null) {
                    colorBorde = tarea.getColorMateria();
                }
        %>
        <div class="tarea-card <%= tarea.isCompletada() ? "completada" : "" %>"
             style="border-left-color: <%= colorBorde %>;">

            <input type="checkbox"
                   class="tarea-checkbox"
                <%= tarea.isCompletada() ? "checked" : "" %>
                   onchange="window.location.href='tareas?action=completar&id=<%= tarea.getIdTarea() %>&completada=<%= !tarea.isCompletada() %>'">

            <div class="tarea-content <%= tarea.isCompletada() ? "completada" : "" %>">
                <h3><%= tarea.getTitulo() %></h3>
                <% if (tarea.getDescripcion() != null && !tarea.getDescripcion().isEmpty()) { %>
                <p><%= tarea.getDescripcion() %></p>
                <% } %>

                <div class="tarea-info">
                    <% if (tarea.getNombreMateria() != null) { %>
                    <span>
                                        <ion-icon name="book-outline"></ion-icon>
                                        <%= tarea.getNombreMateria() %>
                                    </span>
                    <% } %>

                    <span>
                                    <ion-icon name="calendar-outline"></ion-icon>
                                    <%= tarea.getFechaEntrega() %>
                                </span>

                    <span>
                                    <ion-icon name="time-outline"></ion-icon>
                                    <%= tarea.getHoraEntrega() %>
                                </span>

                    <span class="badge badge-<%= tarea.getPrioridad().toLowerCase() %>">
                                    <%= tarea.getPrioridad() %>
                                </span>

                    <% if (diasRestantes >= 0) { %>
                    <span style="color: <%= diasRestantes <= 2 ? "#dc3545" : "#28a745" %>;">
                                        <ion-icon name="hourglass-outline"></ion-icon>
                                        <%= diasRestantes == 0 ? "¡Hoy!" : diasRestantes + " días" %>
                                    </span>
                    <% } else { %>
                    <span style="color: #dc3545;">
                                        <ion-icon name="alert-circle-outline"></ion-icon>
                                        Vencida
                                    </span>
                    <% } %>
                </div>
            </div>

            <div class="tarea-actions">
                <a href="tareas?action=editar&id=<%= tarea.getIdTarea() %>" class="btn-edit">Editar</a>
                <a href="tareas?action=eliminar&id=<%= tarea.getIdTarea() %>"
                   class="btn-delete"
                   onclick="return confirm('¿Estás seguro de eliminar esta tarea?')">Eliminar</a>
            </div>
        </div>
        <% } %>
    </div>
    <% } %>
</div>
</body>
</html>