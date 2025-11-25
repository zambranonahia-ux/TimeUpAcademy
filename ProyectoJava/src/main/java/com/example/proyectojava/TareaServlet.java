package com.example.proyectojava;

import com.example.proyectojava.dao.TareaDAO;
import com.example.proyectojava.dao.MateriaDAO;
import com.example.proyectojava.model.Tarea;
import com.example.proyectojava.model.Materia;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

@WebServlet(name = "tareaServlet", value = "/tareas")
public class TareaServlet extends HttpServlet {

    private TareaDAO tareaDAO;
    private MateriaDAO materiaDAO;

    @Override
    public void init() {
        tareaDAO = new TareaDAO();
        materiaDAO = new MateriaDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            System.out.println("❌ No hay sesión o idUsuario es null - redirigiendo a index.jsp");
            response.sendRedirect("index.jsp");
            return;
        }

        // 🔍 DEBUG - Ver qué hay en la sesión
        System.out.println("\n========================================");
        System.out.println("🔍 DEBUG SESIÓN COMPLETA");
        System.out.println("Session ID: " + session.getId());
        System.out.println("Atributos en sesión:");
        System.out.println("  - usuario: " + session.getAttribute("usuario"));
        System.out.println("  - idUsuario: " + session.getAttribute("idUsuario"));
        System.out.println("  - nombreUsuario: " + session.getAttribute("nombreUsuario"));

        int idUsuario = (Integer) session.getAttribute("idUsuario");

        System.out.println("\n🔍 DEBUG TAREAS SERVLET");
        System.out.println("Usuario ID que se usará: " + idUsuario);
        System.out.println("Tipo de dato: " + session.getAttribute("idUsuario").getClass().getName());

        String action = request.getParameter("action");
        System.out.println("Action: " + (action != null ? action : "listar tareas"));

        if ("eliminar".equals(action)) {
            int idTarea = Integer.parseInt(request.getParameter("id"));
            System.out.println("Eliminando tarea ID: " + idTarea);
            tareaDAO.eliminarTarea(idTarea);
            response.sendRedirect("tareas");
            return;
        }

        if ("completar".equals(action)) {
            int idTarea = Integer.parseInt(request.getParameter("id"));
            String completada = request.getParameter("completada");
            System.out.println("Marcando tarea ID: " + idTarea + " como completada: " + completada);
            tareaDAO.marcarCompletada(idTarea, "true".equals(completada));
            response.sendRedirect("tareas");
            return;
        }

        if ("editar".equals(action)) {
            int idTarea = Integer.parseInt(request.getParameter("id"));
            System.out.println("Editando tarea ID: " + idTarea);
            Tarea tarea = tareaDAO.obtenerTareaPorId(idTarea);
            List<Materia> materias = materiaDAO.obtenerMateriasPorUsuario(idUsuario);
            request.setAttribute("tarea", tarea);
            request.setAttribute("materias", materias);
            request.getRequestDispatcher("editarTarea.jsp").forward(request, response);
            return;
        }

        if ("nueva".equals(action)) {
            System.out.println("Mostrando formulario de nueva tarea");
            List<Materia> materias = materiaDAO.obtenerMateriasPorUsuario(idUsuario);
            request.setAttribute("materias", materias);
            request.getRequestDispatcher("nuevaTarea.jsp").forward(request, response);
            return;
        }

        // Obtener filtros
        String filtroMateria = request.getParameter("materia");
        String filtroPrioridad = request.getParameter("prioridad");
        String filtroFecha = request.getParameter("fecha");

        System.out.println("Filtros aplicados:");
        System.out.println("  - Materia: " + filtroMateria);
        System.out.println("  - Prioridad: " + filtroPrioridad);
        System.out.println("  - Fecha: " + filtroFecha);

        List<Tarea> tareas;

        if (filtroMateria != null || filtroPrioridad != null || filtroFecha != null) {
            Integer idMateria = (filtroMateria != null && !filtroMateria.isEmpty()) ? Integer.parseInt(filtroMateria) : null;
            Date fecha = (filtroFecha != null && !filtroFecha.isEmpty()) ? Date.valueOf(filtroFecha) : null;
            System.out.println("Obteniendo tareas FILTRADAS...");
            tareas = tareaDAO.obtenerTareasFiltradas(idUsuario, idMateria, filtroPrioridad, fecha, fecha);
        } else {
            System.out.println("Obteniendo TODAS las tareas del usuario...");
            tareas = tareaDAO.obtenerTareasPorUsuario(idUsuario);
        }

        // 🔍 DEBUG - Resultados
        System.out.println("\n📊 RESULTADOS:");
        System.out.println("Número de tareas obtenidas: " + (tareas != null ? tareas.size() : "NULL"));

        if (tareas != null && !tareas.isEmpty()) {
            System.out.println("\n📝 Lista de tareas:");
            for (Tarea t : tareas) {
                System.out.println("  - ID: " + t.getIdTarea() +
                        " | Título: " + t.getTitulo() +
                        " | Fecha: " + t.getFechaEntrega() +
                        " | Completada: " + t.isCompletada());
            }
        } else {
            System.out.println("⚠️ No se encontraron tareas");
        }

        List<Materia> materias = materiaDAO.obtenerMateriasPorUsuario(idUsuario);
        System.out.println("Materias obtenidas: " + (materias != null ? materias.size() : "NULL"));

        request.setAttribute("tareas", tareas);
        request.setAttribute("materias", materias);

        System.out.println("\n➡️ Redirigiendo a tareas.jsp");
        System.out.println("========================================\n");

        request.getRequestDispatcher("tareas.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        int idUsuario = (Integer) session.getAttribute("idUsuario");
        String action = request.getParameter("action");

        System.out.println("\n========================================");
        System.out.println("🔍 DEBUG TAREAS POST");
        System.out.println("Usuario ID: " + idUsuario);
        System.out.println("Action: " + action);

        if ("actualizar".equals(action)) {
            int idTarea = Integer.parseInt(request.getParameter("idTarea"));
            String titulo = request.getParameter("titulo");
            String descripcion = request.getParameter("descripcion");
            String materiaId = request.getParameter("materia");
            String fechaEntrega = request.getParameter("fechaEntrega");
            String horaEntrega = request.getParameter("horaEntrega");
            String prioridad = request.getParameter("prioridad");
            String tiempoInvertido = request.getParameter("tiempoInvertido");

            System.out.println("Actualizando tarea ID: " + idTarea);
            System.out.println("Título: " + titulo);

            Tarea tarea = tareaDAO.obtenerTareaPorId(idTarea);
            tarea.setTitulo(titulo);
            tarea.setDescripcion(descripcion);
            tarea.setIdMateria(materiaId != null && !materiaId.isEmpty() ? Integer.parseInt(materiaId) : null);
            tarea.setFechaEntrega(Date.valueOf(fechaEntrega));
            tarea.setHoraEntrega(Time.valueOf(horaEntrega + ":00"));
            tarea.setPrioridad(prioridad);
            tarea.setTiempoInvertido(tiempoInvertido != null && !tiempoInvertido.isEmpty() ? Integer.parseInt(tiempoInvertido) : 0);

            boolean actualizada = tareaDAO.actualizarTarea(tarea);

            System.out.println("¿Actualizada? " + actualizada);
            System.out.println("========================================\n");

            if (actualizada) {
                response.sendRedirect("tareas");
            } else {
                request.setAttribute("error", "Error al actualizar la tarea");
                doGet(request, response);
            }
            return;
        }

        // Crear nueva tarea
        String titulo = request.getParameter("titulo");
        String descripcion = request.getParameter("descripcion");
        String materiaId = request.getParameter("materia");
        String fechaEntrega = request.getParameter("fechaEntrega");
        String horaEntrega = request.getParameter("horaEntrega");
        String prioridad = request.getParameter("prioridad");

        System.out.println("Creando nueva tarea:");
        System.out.println("Título: " + titulo);
        System.out.println("Fecha: " + fechaEntrega);
        System.out.println("Hora: " + horaEntrega);
        System.out.println("Prioridad: " + prioridad);

        if (titulo == null || titulo.trim().isEmpty() || fechaEntrega == null || horaEntrega == null) {
            System.out.println("❌ Error: Faltan campos obligatorios");
            System.out.println("========================================\n");
            request.setAttribute("error", "Título, fecha y hora son obligatorios");
            doGet(request, response);
            return;
        }

        Integer idMateria = (materiaId != null && !materiaId.isEmpty()) ? Integer.parseInt(materiaId) : null;

        Tarea nuevaTarea = new Tarea(
                idUsuario,
                idMateria,
                titulo,
                descripcion,
                Date.valueOf(fechaEntrega),
                Time.valueOf(horaEntrega + ":00"),
                prioridad
        );

        boolean creada = tareaDAO.crearTarea(nuevaTarea);

        System.out.println("¿Tarea creada? " + creada);
        System.out.println("========================================\n");

        if (creada) {
            response.sendRedirect("tareas");
        } else {
            request.setAttribute("error", "Error al crear la tarea");
            doGet(request, response);
        }
    }
}