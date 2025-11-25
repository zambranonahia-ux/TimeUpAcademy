package com.example.proyectojava.dao;

import com.example.proyectojava.model.Tarea;
import com.example.proyectojava.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TareaDAO {

    /**
     * Crea una nueva tarea en la base de datos
     */
    public boolean crearTarea(Tarea tarea) {
        String sql = "INSERT INTO tareas (id_usuario, id_materia, titulo, descripcion, " +
                "fecha_entrega, hora_entrega, prioridad, completada, tiempo_invertido) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, false, 0)";

        System.out.println("\n🔍 ===== TareaDAO.crearTarea =====");
        System.out.println("Título: " + tarea.getTitulo());
        System.out.println("Usuario ID: " + tarea.getIdUsuario());

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, tarea.getIdUsuario());

            if (tarea.getIdMateria() != null) {
                stmt.setInt(2, tarea.getIdMateria());
            } else {
                stmt.setNull(2, Types.INTEGER);
            }

            stmt.setString(3, tarea.getTitulo());
            stmt.setString(4, tarea.getDescripcion());
            stmt.setDate(5, tarea.getFechaEntrega());
            stmt.setTime(6, tarea.getHoraEntrega());
            stmt.setString(7, tarea.getPrioridad());

            int rowsAffected = stmt.executeUpdate();
            boolean creada = rowsAffected > 0;

            System.out.println(creada ? "✅ Tarea creada exitosamente" : "❌ No se creó la tarea");
            System.out.println("🔍 ===== Fin crearTarea =====\n");

            return creada;

        } catch (SQLException e) {
            System.err.println("❌ ERROR en crearTarea:");
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Obtiene todas las tareas de un usuario
     */
    public List<Tarea> obtenerTareasPorUsuario(int idUsuario) {
        List<Tarea> tareas = new ArrayList<>();
        String sql = "SELECT t.*, m.nombre_materia, m.color as color_materia " +
                "FROM tareas t " +
                "LEFT JOIN materias m ON t.id_materia = m.id_materia " +
                "WHERE t.id_usuario = ? " +
                "ORDER BY t.fecha_entrega ASC, t.hora_entrega ASC";

        System.out.println("\n🔍 ===== TareaDAO.obtenerTareasPorUsuario =====");
        System.out.println("SQL: " + sql);
        System.out.println("Buscando tareas para usuario ID: " + idUsuario);

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DatabaseConnection.getConnection();
            System.out.println("✅ Conexión establecida correctamente");

            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, idUsuario);

            System.out.println("✅ PreparedStatement creado");

            rs = stmt.executeQuery();
            System.out.println("✅ Query ejecutado");

            int contador = 0;
            while (rs.next()) {
                contador++;
                try {
                    Tarea tarea = mapResultSetToTarea(rs);
                    tareas.add(tarea);
                    System.out.println("  ✅ Tarea " + contador + ":");
                    System.out.println("     - ID: " + tarea.getIdTarea());
                    System.out.println("     - Título: " + tarea.getTitulo());
                    System.out.println("     - Fecha: " + tarea.getFechaEntrega());
                    System.out.println("     - Usuario ID: " + tarea.getIdUsuario());
                } catch (Exception e) {
                    System.err.println("  ❌ Error al mapear tarea " + contador);
                    e.printStackTrace();
                }
            }

            System.out.println("📊 Total de tareas encontradas: " + contador);
            System.out.println("📊 Tamaño de lista retornada: " + tareas.size());

        } catch (SQLException e) {
            System.err.println("❌ ERROR SQL en TareaDAO.obtenerTareasPorUsuario:");
            System.err.println("Código de error: " + e.getErrorCode());
            System.err.println("Estado SQL: " + e.getSQLState());
            System.err.println("Mensaje: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        System.out.println("🔍 ===== Fin TareaDAO.obtenerTareasPorUsuario =====\n");

        return tareas;
    }

    /**
     * Obtiene una tarea específica por su ID
     */
    public Tarea obtenerTareaPorId(int idTarea) {
        String sql = "SELECT t.*, m.nombre_materia as nombre_materia, m.color as color_materia " +
                "FROM tareas t " +
                "LEFT JOIN materias m ON t.id_materia = m.id_materia " +
                "WHERE t.id_tarea = ?";

        System.out.println("\n🔍 ===== TareaDAO.obtenerTareaPorId =====");
        System.out.println("Buscando tarea ID: " + idTarea);

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idTarea);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Tarea tarea = mapResultSetToTarea(rs);
                System.out.println("✅ Tarea encontrada: " + tarea.getTitulo());
                System.out.println("🔍 ===== Fin obtenerTareaPorId =====\n");
                return tarea;
            } else {
                System.out.println("❌ No se encontró tarea con ID: " + idTarea);
                System.out.println("🔍 ===== Fin obtenerTareaPorId =====\n");
            }

        } catch (SQLException e) {
            System.err.println("❌ ERROR en obtenerTareaPorId:");
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Obtiene tareas filtradas por materia, prioridad y/o fecha
     */
    public List<Tarea> obtenerTareasFiltradas(int idUsuario, Integer idMateria,
                                              String prioridad, Date fechaInicio, Date fechaFin) {
        List<Tarea> tareas = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT t.*, m.nombre_materia as nombre_materia, m.color as color_materia " +
                        "FROM tareas t " +
                        "LEFT JOIN materias m ON t.id_materia = m.id_materia " +
                        "WHERE t.id_usuario = ?"
        );

        List<Object> parametros = new ArrayList<>();
        parametros.add(idUsuario);

        if (idMateria != null) {
            sql.append(" AND t.id_materia = ?");
            parametros.add(idMateria);
        }

        if (prioridad != null && !prioridad.isEmpty()) {
            sql.append(" AND t.prioridad = ?");
            parametros.add(prioridad);
        }

        if (fechaInicio != null) {
            sql.append(" AND t.fecha_entrega >= ?");
            parametros.add(fechaInicio);
        }

        if (fechaFin != null) {
            sql.append(" AND t.fecha_entrega <= ?");
            parametros.add(fechaFin);
        }

        sql.append(" ORDER BY t.fecha_entrega ASC, t.hora_entrega ASC");

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < parametros.size(); i++) {
                Object param = parametros.get(i);
                if (param instanceof Integer) {
                    stmt.setInt(i + 1, (Integer) param);
                } else if (param instanceof String) {
                    stmt.setString(i + 1, (String) param);
                } else if (param instanceof Date) {
                    stmt.setDate(i + 1, (Date) param);
                }
            }

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                tareas.add(mapResultSetToTarea(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return tareas;
    }

    /**
     * Actualiza una tarea existente
     */
    public boolean actualizarTarea(Tarea tarea) {
        String sql = "UPDATE tareas SET titulo = ?, descripcion = ?, id_materia = ?, " +
                "fecha_entrega = ?, hora_entrega = ?, prioridad = ?, tiempo_invertido = ? " +
                "WHERE id_tarea = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, tarea.getTitulo());
            stmt.setString(2, tarea.getDescripcion());

            if (tarea.getIdMateria() != null) {
                stmt.setInt(3, tarea.getIdMateria());
            } else {
                stmt.setNull(3, Types.INTEGER);
            }

            stmt.setDate(4, tarea.getFechaEntrega());
            stmt.setTime(5, tarea.getHoraEntrega());
            stmt.setString(6, tarea.getPrioridad());
            stmt.setInt(7, tarea.getTiempoInvertido());
            stmt.setInt(8, tarea.getIdTarea());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Marca una tarea como completada o no completada
     */
    public boolean marcarCompletada(int idTarea, boolean completada) {
        String sql = "UPDATE tareas SET completada = ? WHERE id_tarea = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setBoolean(1, completada);
            stmt.setInt(2, idTarea);

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Elimina una tarea de la base de datos
     */
    public boolean eliminarTarea(int idTarea) {
        String sql = "DELETE FROM tareas WHERE id_tarea = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idTarea);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Obtiene tareas próximas a vencer (para recordatorios)
     * @param horasAntes Número de horas antes de la entrega
     */
    public List<Tarea> obtenerTareasProximasAVencer(int horasAntes) {
        List<Tarea> tareas = new ArrayList<>();
        String sql = "SELECT t.*, m.nombre_materia as nombre_materia, m.color as color_materia " +
                "FROM tareas t " +
                "LEFT JOIN materias m ON t.id_materia = m.id_materia " +
                "WHERE t.completada = false " +
                "AND STR_TO_DATE(CONCAT(t.fecha_entrega, ' ', t.hora_entrega), '%Y-%m-%d %H:%i:%s') " +
                "BETWEEN NOW() AND DATE_ADD(NOW(), INTERVAL ? HOUR) " +
                "ORDER BY t.fecha_entrega ASC, t.hora_entrega ASC";

        System.out.println("\n🔔 ===== obtenerTareasProximasAVencer =====");
        System.out.println("Buscando tareas que vencen en las próximas " + horasAntes + " horas");
        System.out.println("SQL: " + sql);

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, horasAntes);

            System.out.println("Ejecutando query...");
            ResultSet rs = stmt.executeQuery();

            int contador = 0;
            while (rs.next()) {
                contador++;
                Tarea tarea = mapResultSetToTarea(rs);
                tareas.add(tarea);
                System.out.println("  ✅ Tarea " + contador + ": " + tarea.getTitulo() +
                        " - Vence: " + tarea.getFechaEntrega() + " " + tarea.getHoraEntrega());
            }

            System.out.println("📊 Total tareas encontradas: " + contador);
            System.out.println("🔔 ===== Fin obtenerTareasProximasAVencer =====\n");

        } catch (SQLException e) {
            System.err.println("❌ ERROR en obtenerTareasProximasAVencer:");
            e.printStackTrace();
        }

        return tareas;
    }

    /**
     * Actualiza el tiempo invertido en una tarea
     */
    public boolean actualizarTiempoInvertido(int idTarea, int tiempoMinutos) {
        String sql = "UPDATE tareas SET tiempo_invertido = tiempo_invertido + ? WHERE id_tarea = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, tiempoMinutos);
            stmt.setInt(2, idTarea);

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Obtiene estadísticas de tareas completadas por usuario
     */
    public int obtenerTareasCompletadas(int idUsuario) {
        String sql = "SELECT COUNT(*) as total FROM tareas WHERE id_usuario = ? AND completada = true";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idUsuario);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("total");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    /**
     * Mapea un ResultSet a un objeto Tarea
     */
    private Tarea mapResultSetToTarea(ResultSet rs) throws SQLException {
        System.out.println("    🔄 Mapeando ResultSet a Tarea...");

        Tarea tarea = new Tarea();

        try {
            tarea.setIdTarea(rs.getInt("id_tarea"));
            System.out.println("      ✓ id_tarea: " + rs.getInt("id_tarea"));

            tarea.setIdUsuario(rs.getInt("id_usuario"));
            System.out.println("      ✓ id_usuario: " + rs.getInt("id_usuario"));

            int idMateria = rs.getInt("id_materia");
            if (!rs.wasNull()) {
                tarea.setIdMateria(idMateria);
                System.out.println("      ✓ id_materia: " + idMateria);
            } else {
                System.out.println("      ✓ id_materia: null");
            }

            tarea.setTitulo(rs.getString("titulo"));
            System.out.println("      ✓ titulo: " + rs.getString("titulo"));

            tarea.setDescripcion(rs.getString("descripcion"));

            tarea.setFechaEntrega(rs.getDate("fecha_entrega"));
            System.out.println("      ✓ fecha_entrega: " + rs.getDate("fecha_entrega"));

            tarea.setHoraEntrega(rs.getTime("hora_entrega"));
            System.out.println("      ✓ hora_entrega: " + rs.getTime("hora_entrega"));

            tarea.setPrioridad(rs.getString("prioridad"));
            System.out.println("      ✓ prioridad: " + rs.getString("prioridad"));

            tarea.setCompletada(rs.getBoolean("completada"));
            System.out.println("      ✓ completada: " + rs.getBoolean("completada"));

            tarea.setTiempoInvertido(rs.getInt("tiempo_invertido"));
            System.out.println("      ✓ tiempo_invertido: " + rs.getInt("tiempo_invertido"));

            // Datos de la materia (si existe)
            String nombreMateria = rs.getString("nombre_materia");
            if (nombreMateria != null) {
                tarea.setNombreMateria(nombreMateria);
                tarea.setColorMateria(rs.getString("color_materia"));
                System.out.println("      ✓ nombre_materia: " + nombreMateria);
            }

            System.out.println("    ✅ Tarea mapeada correctamente");

        } catch (SQLException e) {
            System.err.println("    ❌ Error al mapear campo:");
            System.err.println("       Mensaje: " + e.getMessage());
            throw e;
        }

        return tarea;
    }
}