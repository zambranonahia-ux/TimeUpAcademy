package com.example.proyectojava.dao;

import com.example.proyectojava.model.Materia;
import com.example.proyectojava.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MateriaDAO {

    public boolean crearMateria(Materia materia) {
        String sql = "INSERT INTO materias (id_usuario, nombre_materia, color) VALUES (?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, materia.getIdUsuario());
            stmt.setString(2, materia.getNombreMateria());
            stmt.setString(3, materia.getColor());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Materia> obtenerMateriasPorUsuario(int idUsuario) {
        List<Materia> materias = new ArrayList<>();
        String sql = "SELECT * FROM materias WHERE id_usuario = ? ORDER BY nombre_materia";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idUsuario);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Materia materia = new Materia();
                materia.setIdMateria(rs.getInt("id_materia"));
                materia.setIdUsuario(rs.getInt("id_usuario"));
                materia.setNombreMateria(rs.getString("nombre_materia"));
                materia.setColor(rs.getString("color"));
                materias.add(materia);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return materias;
    }

    public Materia obtenerMateriaPorId(int idMateria) {
        String sql = "SELECT * FROM materias WHERE id_materia = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idMateria);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Materia materia = new Materia();
                materia.setIdMateria(rs.getInt("id_materia"));
                materia.setIdUsuario(rs.getInt("id_usuario"));
                materia.setNombreMateria(rs.getString("nombre_materia"));
                materia.setColor(rs.getString("color"));
                return materia;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean eliminarMateria(int idMateria) {
        String sql = "DELETE FROM materias WHERE id_materia = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idMateria);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}