<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.proyectojava.model.Tarea" %>
<%@ page import="com.example.proyectojava.model.Materia" %>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String nombreUsuario = (String) session.getAttribute("nombreUsuario");
    Tarea tarea = (Tarea) request.getAttribute("tarea");
    List<Materia> materias = (List<Materia>) request.getAttribute("materias");

    if (tarea == null) {
        response.sendRedirect("tareas");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Tarea</title>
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
            max-width: 800px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .form-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .form-card h2 {
            color: #3AB397;
            margin-bottom: 1.5rem;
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

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        .form-actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }

        .btn-primary {
            background: #3AB397;
            color: white;
        }

        .btn-primary:hover {
            background: #2F8E78;
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #5a6268;
        }

        .required {
            color: #dc3545;
        }
    </style>
</head>
<body>
<nav class="navbar">
    <h1>✏️ Editar Tarea</h1>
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
    <div class="form-card">
        <h2>Editar Tarea</h2>

        <form action="tareas" method="post">
            <input type="hidden" name="action" value="actualizar">
            <input type="hidden" name="idTarea" value="<%= tarea.getIdTarea() %>">

            <div class="form-group">
                <label>Título <span class="required">*</span></label>
                <input type="text" name="titulo" required value="<%= tarea.getTitulo() %>">
            </div>

            <div class="form-group">
                <label>Descripción</label>
                <textarea name="descripcion"><%= tarea.getDescripcion() != null ? tarea.getDescripcion() : "" %></textarea>
            </div>

            <div class="form-group">
                <label>Materia</label>
                <select name="materia">
                    <option value="">Sin materia</option>
                    <% if (materias != null) {
                        for (Materia m : materias) { %>
                    <option value="<%= m.getIdMateria() %>"
                            <%= (tarea.getIdMateria() != null && tarea.getIdMateria() == m.getIdMateria()) ? "selected" : "" %>>
                        <%= m.getNombreMateria() %>
                    </option>
                    <%  }
                    } %>
                </select>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Fecha de Entrega <span class="required">*</span></label>
                    <input type="date" name="fechaEntrega" required value="<%= tarea.getFechaEntrega() %>">
                </div>

                <div class="form-group">
                    <label>Hora de Entrega <span class="required">*</span></label>
                    <input type="time" name="horaEntrega" required value="<%= tarea.getHoraEntrega().toString().substring(0, 5) %>">
                </div>
            </div>

            <div class="form-group">
                <label>Prioridad <span class="required">*</span></label>
                <select name="prioridad" required>
                    <option value="BAJA" <%= "BAJA".equals(tarea.getPrioridad()) ? "selected" : "" %>>Baja</option>
                    <option value="MEDIA" <%= "MEDIA".equals(tarea.getPrioridad()) ? "selected" : "" %>>Media</option>
                    <option value="ALTA" <%= "ALTA".equals(tarea.getPrioridad()) ? "selected" : "" %>>Alta</option>
                    <option value="URGENTE" <%= "URGENTE".equals(tarea.getPrioridad()) ? "selected" : "" %>>Urgente</option>
                </select>
            </div>

            <div class="form-group">
                <label>Tiempo Invertido (minutos)</label>
                <input type="number" name="tiempoInvertido" value="<%= tarea.getTiempoInvertido() %>" min="0">
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Guardar Cambios</button>
                <a href="tareas" class="btn btn-secondary">Cancelar</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>