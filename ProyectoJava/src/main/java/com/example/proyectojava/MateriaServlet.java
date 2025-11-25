package com.example.proyectojava;

import com.example.proyectojava.dao.MateriaDAO;
import com.example.proyectojava.model.Materia;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "materiaServlet", value = "/materias")
public class MateriaServlet extends HttpServlet {

    private MateriaDAO materiaDAO;

    @Override
    public void init() {
        materiaDAO = new MateriaDAO();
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

        String action = request.getParameter("action");

        if ("eliminar".equals(action)) {
            int idMateria = Integer.parseInt(request.getParameter("id"));
            materiaDAO.eliminarMateria(idMateria);
            response.sendRedirect("materias");
            return;
        }

        List<Materia> materias = materiaDAO.obtenerMateriasPorUsuario(idUsuario);
        request.setAttribute("materias", materias);
        request.getRequestDispatcher("materias.jsp").forward(request, response);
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
        String nombreMateria = request.getParameter("nombreMateria");
        String color = request.getParameter("color");

        if (nombreMateria == null || nombreMateria.trim().isEmpty()) {
            request.setAttribute("error", "El nombre de la materia es obligatorio");
            doGet(request, response);
            return;
        }

        Materia nuevaMateria = new Materia(idUsuario, nombreMateria, color);
        boolean creada = materiaDAO.crearMateria(nuevaMateria);

        if (creada) {
            request.setAttribute("success", "Materia creada exitosamente");
        } else {
            request.setAttribute("error", "Error al crear la materia");
        }

        doGet(request, response);
    }
}