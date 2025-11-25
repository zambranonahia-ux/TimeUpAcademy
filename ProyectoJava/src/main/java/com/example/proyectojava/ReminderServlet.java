package com.example.proyectojava;

import com.example.proyectojava.dao.TareaDAO;
import com.example.proyectojava.model.Tarea;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "reminderServlet", value = "/recordatorios")
public class ReminderServlet extends HttpServlet {

    private TareaDAO tareaDAO;

    @Override
    public void init() {
        tareaDAO = new TareaDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        int idUsuario = (Integer) session.getAttribute("idUsuario");

        // Obtener parámetro de horas (por defecto 24 horas)
        String horasParam = request.getParameter("horas");
        int horas = 24; // Por defecto 24 horas

        if (horasParam != null && !horasParam.isEmpty()) {
            try {
                horas = Integer.parseInt(horasParam);
            } catch (NumberFormatException e) {
                horas = 24;
            }
        }

        System.out.println("\n🔔 ===== ReminderServlet =====");
        System.out.println("Usuario ID: " + idUsuario);
        System.out.println("Buscando tareas que vencen en: " + horas + " horas");

        // Obtener tareas próximas a vencer
        List<Tarea> tareasProximas = tareaDAO.obtenerTareasProximasAVencer(horas);

        System.out.println("Tareas próximas encontradas: " +
                (tareasProximas != null ? tareasProximas.size() : 0));

        // Filtrar solo las del usuario actual (seguridad adicional)
        if (tareasProximas != null) {
            tareasProximas.removeIf(t -> t.getIdUsuario() != idUsuario);
        }

        request.setAttribute("tareasProximas", tareasProximas);
        request.setAttribute("horasSeleccionadas", horas);

        System.out.println("🔔 ===== Fin ReminderServlet =====\n");

        request.getRequestDispatcher("recordatorios.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Por ahora, redirigir al GET
        // Aquí se pueden agregar funcionalidades como marcar recordatorios como vistos
        doGet(request, response);
    }
}