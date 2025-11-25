<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.proyectojava.model.Tarea" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.util.concurrent.TimeUnit" %>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String nombreUsuario = (String) session.getAttribute("nombreUsuario");
    List<Tarea> tareasProximas = (List<Tarea>) request.getAttribute("tareasProximas");
    Integer horasSeleccionadas = (Integer) request.getAttribute("horasSeleccionadas");
    if (horasSeleccionadas == null) horasSeleccionadas = 24;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Recordatorios - Sistema de Tareas</title>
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

        .header-section {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header-section h2 {
            color: #3AB397;
        }

        .filter-section {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .filter-section select {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            cursor: pointer;
        }

        .btn {
            padding: 10px 20px;
            background: #3AB397;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
        }

        .btn:hover {
            background: #2F8E78;
        }

        .alert-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            padding: 1.5rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .stat-card ion-icon {
            font-size: 48px;
            color: #3AB397;
        }

        .stat-card.urgent ion-icon {
            color: #dc3545;
        }

        .stat-card.warning ion-icon {
            color: #ffc107;
        }

        .stat-info h3 {
            font-size: 32px;
            color: #333;
            margin-bottom: 0.25rem;
        }

        .stat-info p {
            color: #666;
            font-size: 14px;
        }

        .reminders-grid {
            display: grid;
            gap: 1rem;
        }

        .reminder-card {
            background: white;
            padding: 1.5rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border-left: 4px solid #3AB397;
            transition: transform 0.2s;
        }

        .reminder-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        }

        .reminder-card.urgente {
            border-left-color: #dc3545;
            background: #fff5f5;
        }

        .reminder-card.alta {
            border-left-color: #ff6b6b;
            background: #fff9f9;
        }

        .reminder-card.media {
            border-left-color: #ffc107;
        }

        .reminder-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 1rem;
        }

        .reminder-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .reminder-meta {
            display: flex;
            gap: 1.5rem;
            flex-wrap: wrap;
            color: #666;
            font-size: 14px;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .meta-item ion-icon {
            font-size: 20px;
        }

        .priority-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .priority-urgente {
            background: #dc3545;
            color: white;
        }

        .priority-alta {
            background: #ff6b6b;
            color: white;
        }

        .priority-media {
            background: #ffc107;
            color: #333;
        }

        .priority-baja {
            background: #28a745;
            color: white;
        }

        .time-remaining {
            font-size: 16px;
            font-weight: 600;
            padding: 8px 15px;
            border-radius: 5px;
            background: #f8f9fa;
        }

        .time-remaining.urgent {
            background: #dc3545;
            color: white;
        }

        .time-remaining.warning {
            background: #ffc107;
            color: #333;
        }

        .empty-state {
            background: white;
            padding: 3rem;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }

        .empty-state ion-icon {
            font-size: 64px;
            color: #3AB397;
            margin-bottom: 1rem;
        }

        .empty-state h3 {
            color: #333;
            margin-bottom: 0.5rem;
        }

        .empty-state p {
            color: #666;
        }

        .actions {
            margin-top: 1rem;
            display: flex;
            gap: 0.5rem;
        }

        .btn-small {
            padding: 5px 10px;
            font-size: 12px;
            border-radius: 5px;
            text-decoration: none;
            border: none;
            cursor: pointer;
        }

        .btn-view {
            background: #3AB397;
            color: white;
        }

        .btn-view:hover {
            background: #2F8E78;
        }
    </style>
</head>
<body>
<nav class="navbar">
    <h1>🔔 Recordatorios y Alertas</h1>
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
    <div class="header-section">
        <div>
            <h2>Tareas Próximas a Vencer</h2>
            <p style="color: #666; margin-top: 0.5rem;">
                Mostrando tareas que vencen en las próximas <%= horasSeleccionadas %> horas
            </p>
        </div>
        <div class="filter-section">
            <form method="get" action="recordatorios" style="display: flex; gap: 1rem; align-items: center;">
                <label for="horas" style="color: #666;">Ver tareas que vencen en:</label>
                <select name="horas" id="horas" onchange="this.form.submit()">
                    <option value="6" <%= horasSeleccionadas == 6 ? "selected" : "" %>>6 horas</option>
                    <option value="12" <%= horasSeleccionadas == 12 ? "selected" : "" %>>12 horas</option>
                    <option value="24" <%= horasSeleccionadas == 24 ? "selected" : "" %>>24 horas</option>
                    <option value="48" <%= horasSeleccionadas == 48 ? "selected" : "" %>>48 horas</option>
                    <option value="72" <%= horasSeleccionadas == 72 ? "selected" : "" %>>3 días</option>
                    <option value="168" <%= horasSeleccionadas == 168 ? "selected" : "" %>>1 semana</option>
                </select>
            </form>
        </div>
    </div>

    <%
        int totalTareas = (tareasProximas != null) ? tareasProximas.size() : 0;
        int tareasUrgentes = 0;
        int tareasAlta = 0;

        if (tareasProximas != null) {
            for (Tarea t : tareasProximas) {
                if ("URGENTE".equals(t.getPrioridad())) {
                    tareasUrgentes++;
                } else if ("ALTA".equals(t.getPrioridad())) {
                    tareasAlta++;
                }
            }
        }
    %>

    <div class="alert-stats">
        <div class="stat-card">
            <ion-icon name="notifications-outline"></ion-icon>
            <div class="stat-info">
                <h3><%= totalTareas %></h3>
                <p>Tareas próximas</p>
            </div>
        </div>

        <div class="stat-card urgent">
            <ion-icon name="alert-circle-outline"></ion-icon>
            <div class="stat-info">
                <h3><%= tareasUrgentes %></h3>
                <p>Urgentes</p>
            </div>
        </div>

        <div class="stat-card warning">
            <ion-icon name="warning-outline"></ion-icon>
            <div class="stat-info">
                <h3><%= tareasAlta %></h3>
                <p>Prioridad Alta</p>
            </div>
        </div>
    </div>

    <div class="reminders-grid">
        <%
            if (tareasProximas != null && !tareasProximas.isEmpty()) {
                SimpleDateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
                SimpleDateFormat timeFormat = new SimpleDateFormat("HH:mm");
                Date ahora = new Date();

                for (Tarea tarea : tareasProximas) {
                    // Calcular tiempo restante - CORREGIDO
                    java.util.Calendar cal = java.util.Calendar.getInstance();
                    cal.setTime(tarea.getFechaEntrega());

                    // Extraer horas y minutos del Time
                    String[] horaPartes = tarea.getHoraEntrega().toString().split(":");
                    int horas = Integer.parseInt(horaPartes[0]);
                    int minutos = Integer.parseInt(horaPartes[1]);

                    cal.set(java.util.Calendar.HOUR_OF_DAY, horas);
                    cal.set(java.util.Calendar.MINUTE, minutos);
                    cal.set(java.util.Calendar.SECOND, 0);

                    Date fechaEntrega = cal.getTime();
                    long diffMillis = fechaEntrega.getTime() - ahora.getTime();
                    long horasRestantes = TimeUnit.MILLISECONDS.toHours(diffMillis);
                    long minutosRestantes = TimeUnit.MILLISECONDS.toMinutes(diffMillis) % 60;

                    String tiempoRestante;
                    String claseUrgencia = "";

                    if (diffMillis < 0) {
                        claseUrgencia = "urgent";
                        tiempoRestante = "🚨 ¡VENCIDA!";
                    } else if (horasRestantes < 6) {
                        claseUrgencia = "urgent";
                        tiempoRestante = "⚠️ Vence en " + horasRestantes + "h " + minutosRestantes + "m";
                    } else if (horasRestantes < 24) {
                        claseUrgencia = "warning";
                        tiempoRestante = "⏰ Vence en " + horasRestantes + " horas";
                    } else {
                        tiempoRestante = "📅 Vence en " + (horasRestantes / 24) + " día(s)";
                    }

                    String clasePrioridad = tarea.getPrioridad().toLowerCase();
        %>
        <div class="reminder-card <%= clasePrioridad %>">
            <div class="reminder-header">
                <div>
                    <div class="reminder-title"><%= tarea.getTitulo() %></div>
                    <% if (tarea.getDescripcion() != null && !tarea.getDescripcion().isEmpty()) { %>
                    <p style="color: #666; margin-top: 0.5rem;"><%= tarea.getDescripcion() %></p>
                    <% } %>
                </div>
                <div class="time-remaining <%= claseUrgencia %>">
                    <%= tiempoRestante %>
                </div>
            </div>

            <div class="reminder-meta">
                <div class="meta-item">
                    <ion-icon name="calendar-outline"></ion-icon>
                    <span><%= dateFormat.format(tarea.getFechaEntrega()) %></span>
                </div>
                <div class="meta-item">
                    <ion-icon name="time-outline"></ion-icon>
                    <span><%= timeFormat.format(tarea.getHoraEntrega()) %></span>
                </div>
                <% if (tarea.getNombreMateria() != null) { %>
                <div class="meta-item">
                    <ion-icon name="book-outline"></ion-icon>
                    <span><%= tarea.getNombreMateria() %></span>
                </div>
                <% } %>
                <div class="meta-item">
                    <span class="priority-badge priority-<%= clasePrioridad %>">
                        <%= tarea.getPrioridad() %>
                    </span>
                </div>
            </div>

            <div class="actions">
                <a href="tareas?action=editar&id=<%= tarea.getIdTarea() %>" class="btn-small btn-view">
                    Ver Detalles
                </a>
                <form method="post" action="tareas?action=completar&id=<%= tarea.getIdTarea() %>&completada=true"
                      style="display: inline;">
                    <button type="submit" class="btn-small" style="background: #28a745; color: white;">
                        Marcar Completada
                    </button>
                </form>
            </div>
        </div>
        <%
            }
        } else {
        %>
        <div class="empty-state">
            <ion-icon name="checkmark-circle-outline"></ion-icon>
            <h3>¡Todo bajo control!</h3>
            <p>No tienes tareas próximas a vencer en las próximas <%= horasSeleccionadas %> horas.</p>
            <a href="tareas" class="btn" style="margin-top: 1rem;">Ver Todas las Tareas</a>
        </div>
        <%
            }
        %>
    </div>
</div>

<script>
    // Auto-refresh cada 5 minutos
    setTimeout(function() {
        location.reload();
    }, 300000); // 5 minutos
</script>
</body>
</html>