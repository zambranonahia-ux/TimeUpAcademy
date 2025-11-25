package com.example.proyectojava.dao;

import com.example.proyectojava.model.Usuario;
import com.example.proyectojava.util.DatabaseConnection;

import java.sql.*;

public class UsuarioDAO {

    public boolean registrarUsuario(Usuario usuario) {
        String sql = "INSERT INTO usuarios (document, nombrexx, tellusux, correoxx, contrase) VALUES (?, ?, ?, ?, ?)";

        System.out.println("\n🔍 ===== UsuarioDAO.registrarUsuario =====");
        System.out.println("SQL: " + sql);
        System.out.println("Datos a insertar:");
        System.out.println("  - document: " + usuario.getNumeroIdentificacion());
        System.out.println("  - nombrexx: " + usuario.getNombre());
        System.out.println("  - tellusux: " + usuario.getTelefono());
        System.out.println("  - correoxx: " + usuario.getCorreo());
        System.out.println("  - contrase: ***");

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            System.out.println("✅ Conexión establecida");

            stmt.setString(1, usuario.getNumeroIdentificacion());
            stmt.setString(2, usuario.getNombre());
            stmt.setString(3, usuario.getTelefono());
            stmt.setString(4, usuario.getCorreo());
            stmt.setString(5, usuario.getContrasena());

            System.out.println("✅ Parámetros establecidos");
            System.out.println("Ejecutando INSERT...");

            int filasAfectadas = stmt.executeUpdate();

            System.out.println("Filas afectadas: " + filasAfectadas);

            boolean resultado = filasAfectadas > 0;

            if (resultado) {
                System.out.println("✅ Usuario registrado exitosamente en la BD");
            } else {
                System.out.println("❌ No se insertó ninguna fila");
            }

            System.out.println("🔍 ===== Fin registrarUsuario =====\n");

            return resultado;

        } catch (SQLException e) {
            System.err.println("❌ ERROR SQL en registrarUsuario:");
            System.err.println("Código de error: " + e.getErrorCode());
            System.err.println("Estado SQL: " + e.getSQLState());
            System.err.println("Mensaje: " + e.getMessage());
            e.printStackTrace();
            System.out.println("🔍 ===== Fin registrarUsuario (con error) =====\n");
            return false;
        }
    }

    public Usuario validarLogin(String numeroIdentificacion, String contrasena) {
        String sql = "SELECT * FROM usuarios WHERE document = ? AND contrase = ?";

        System.out.println("\n🔍 ===== UsuarioDAO.validarLogin =====");
        System.out.println("Intentando login con:");
        System.out.println("  - document: " + numeroIdentificacion);
        System.out.println("  - contrase: ***");

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, numeroIdentificacion);
            stmt.setString(2, contrasena);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Usuario usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("idxxxxxx"));
                usuario.setNumeroIdentificacion(rs.getString("document"));
                usuario.setNombre(rs.getString("nombrexx"));
                usuario.setTelefono(rs.getString("tellusux"));
                usuario.setCorreo(rs.getString("correoxx"));

                System.out.println("✅ Login exitoso para: " + usuario.getNombre());
                System.out.println("🔍 ===== Fin validarLogin =====\n");

                return usuario;
            } else {
                System.out.println("❌ No se encontró usuario con esas credenciales");
                System.out.println("🔍 ===== Fin validarLogin =====\n");
            }

        } catch (SQLException e) {
            System.err.println("❌ ERROR SQL en validarLogin:");
            e.printStackTrace();
            System.out.println("🔍 ===== Fin validarLogin (con error) =====\n");
        }

        return null;
    }

    public boolean existeUsuario(String numeroIdentificacion) {
        String sql = "SELECT COUNT(*) FROM usuarios WHERE document = ?";

        System.out.println("\n🔍 Verificando si existe documento: " + numeroIdentificacion);

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, numeroIdentificacion);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                boolean existe = rs.getInt(1) > 0;
                System.out.println(existe ? "⚠️ Documento ya existe" : "✅ Documento disponible");
                return existe;
            }

        } catch (SQLException e) {
            System.err.println("❌ ERROR en existeUsuario:");
            e.printStackTrace();
        }

        return false;
    }

    public boolean existeCorreo(String correo) {
        String sql = "SELECT COUNT(*) FROM usuarios WHERE correoxx = ?";

        System.out.println("🔍 Verificando si existe correo: " + correo);

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, correo);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                boolean existe = rs.getInt(1) > 0;
                System.out.println(existe ? "⚠️ Correo ya existe" : "✅ Correo disponible");
                return existe;
            }

        } catch (SQLException e) {
            System.err.println("❌ ERROR en existeCorreo:");
            e.printStackTrace();
        }

        return false;
    }
}