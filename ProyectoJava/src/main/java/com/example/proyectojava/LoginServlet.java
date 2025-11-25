package com.example.proyectojava;

import com.example.proyectojava.dao.UsuarioDAO;
import com.example.proyectojava.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(name = "loginServlet", value = "/login")
public class LoginServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String numeroIdentificacion = request.getParameter("identificacion");
        String contrasena = request.getParameter("contrasena");

        if (numeroIdentificacion == null || numeroIdentificacion.trim().isEmpty() ||
                contrasena == null || contrasena.trim().isEmpty()) {

            request.setAttribute("error", "Por favor complete todos los campos");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        Usuario usuario = usuarioDAO.validarLogin(numeroIdentificacion, contrasena);

        if (usuario != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);
            session.setAttribute("idUsuario", usuario.getIdUsuario());
            session.setAttribute("nombreUsuario", usuario.getNombre());
            session.setMaxInactiveInterval(30 * 60);

            response.sendRedirect("dashboard.jsp");
        } else {
            request.setAttribute("error", "Número de identificación o contraseña incorrectos");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}