package com.example.proyectojava;

import com.example.proyectojava.dao.UsuarioDAO;
import com.example.proyectojava.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet(name = "registroServlet", value = "/registro")
public class RegistroServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        System.out.println("\n🔍 ===== RegistroServlet.doPost =====");

        // Obtener parámetros del formulario
        String numeroIdentificacion = request.getParameter("identificacion");
        String nombre = request.getParameter("nombre");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        String contrasena = request.getParameter("contrasena");

        System.out.println("Datos recibidos del formulario:");
        System.out.println("  - Identificación: " + numeroIdentificacion);
        System.out.println("  - Nombre: " + nombre);
        System.out.println("  - Teléfono: " + telefono);
        System.out.println("  - Correo: " + correo);
        System.out.println("  - Contraseña: " + (contrasena != null ? "***" : "null"));

        // Validar campos vacíos
        if (numeroIdentificacion == null || numeroIdentificacion.trim().isEmpty() ||
                nombre == null || nombre.trim().isEmpty() ||
                telefono == null || telefono.trim().isEmpty() ||
                correo == null || correo.trim().isEmpty() ||
                contrasena == null || contrasena.trim().isEmpty()) {

            System.out.println("❌ Error: Campos vacíos detectados");
            request.setAttribute("errorRegistro", "Por favor complete todos los campos");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        // Verificar SOLO si el número de identificación ya existe
        System.out.println("Verificando si la identificación existe...");
        if (usuarioDAO.existeUsuario(numeroIdentificacion)) {
            System.out.println("❌ Error: Identificación ya registrada");
            request.setAttribute("errorRegistro", "El número de identificación ya está registrado");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        System.out.println("✅ Identificación disponible, procediendo con el registro...");

        // Crear nuevo usuario
        Usuario nuevoUsuario = new Usuario();
        nuevoUsuario.setNumeroIdentificacion(numeroIdentificacion);
        nuevoUsuario.setNombre(nombre);
        nuevoUsuario.setTelefono(telefono);
        nuevoUsuario.setCorreo(correo);
        nuevoUsuario.setContrasena(contrasena);

        System.out.println("Intentando registrar usuario en la base de datos...");
        boolean registrado = usuarioDAO.registrarUsuario(nuevoUsuario);

        if (registrado) {
            System.out.println("✅ Usuario registrado exitosamente!");
            System.out.println("🔍 ===== Fin RegistroServlet =====\n");
            request.setAttribute("success", "¡Registro exitoso! Por favor inicia sesión");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        } else {
            System.out.println("❌ Error: No se pudo registrar en la base de datos");
            System.out.println("🔍 ===== Fin RegistroServlet =====\n");
            request.setAttribute("errorRegistro", "Error al registrar. Por favor intente nuevamente");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}