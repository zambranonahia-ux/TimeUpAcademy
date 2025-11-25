package com.example.proyectojava.model;

import java.sql.Date;
import java.sql.Time;

public class Tarea {
    private int idTarea;
    private int idUsuario;
    private Integer idMateria;
    private String titulo;
    private String descripcion;
    private Date fechaEntrega;
    private Time horaEntrega;
    private String prioridad;
    private boolean completada;
    private int tiempoInvertido; // en minutos

    // Campos adicionales para joins
    private String nombreMateria;
    private String colorMateria;
    private String emailUsuario;

    // Constructor vacío
    public Tarea() {
    }

    // Constructor para crear nueva tarea
    public Tarea(int idUsuario, Integer idMateria, String titulo, String descripcion,
                 Date fechaEntrega, Time horaEntrega, String prioridad) {
        this.idUsuario = idUsuario;
        this.idMateria = idMateria;
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.fechaEntrega = fechaEntrega;
        this.horaEntrega = horaEntrega;
        this.prioridad = prioridad;
        this.completada = false;
        this.tiempoInvertido = 0;
    }

    // Constructor completo
    public Tarea(int idTarea, int idUsuario, Integer idMateria, String titulo, String descripcion,
                 Date fechaEntrega, Time horaEntrega, String prioridad, boolean completada, int tiempoInvertido) {
        this.idTarea = idTarea;
        this.idUsuario = idUsuario;
        this.idMateria = idMateria;
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.fechaEntrega = fechaEntrega;
        this.horaEntrega = horaEntrega;
        this.prioridad = prioridad;
        this.completada = completada;
        this.tiempoInvertido = tiempoInvertido;
    }

    // Getters y Setters
    public int getIdTarea() {
        return idTarea;
    }

    public void setIdTarea(int idTarea) {
        this.idTarea = idTarea;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public Integer getIdMateria() {
        return idMateria;
    }

    public void setIdMateria(Integer idMateria) {
        this.idMateria = idMateria;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Date getFechaEntrega() {
        return fechaEntrega;
    }

    public void setFechaEntrega(Date fechaEntrega) {
        this.fechaEntrega = fechaEntrega;
    }

    public Time getHoraEntrega() {
        return horaEntrega;
    }

    public void setHoraEntrega(Time horaEntrega) {
        this.horaEntrega = horaEntrega;
    }

    public String getPrioridad() {
        return prioridad;
    }

    public void setPrioridad(String prioridad) {
        this.prioridad = prioridad;
    }

    public boolean isCompletada() {
        return completada;
    }

    public void setCompletada(boolean completada) {
        this.completada = completada;
    }

    public int getTiempoInvertido() {
        return tiempoInvertido;
    }

    public void setTiempoInvertido(int tiempoInvertido) {
        this.tiempoInvertido = tiempoInvertido;
    }

    public String getNombreMateria() {
        return nombreMateria;
    }

    public void setNombreMateria(String nombreMateria) {
        this.nombreMateria = nombreMateria;
    }

    public String getColorMateria() {
        return colorMateria;
    }

    public void setColorMateria(String colorMateria) {
        this.colorMateria = colorMateria;
    }

    public String getEmailUsuario() {
        return emailUsuario;
    }

    public void setEmailUsuario(String emailUsuario) {
        this.emailUsuario = emailUsuario;
    }

    /**
     * Calcula el color de urgencia basado en la fecha de entrega
     * @return String con clase CSS o código de color
     */
    public String getColorUrgencia() {
        if (fechaEntrega == null) return "normal";

        long diasRestantes = (fechaEntrega.getTime() - System.currentTimeMillis()) / (1000 * 60 * 60 * 24);

        if (diasRestantes < 0) {
            return "vencida"; // rojo - ya pasó la fecha
        } else if (diasRestantes == 0) {
            return "urgente"; // naranja - es hoy
        } else if (diasRestantes <= 2) {
            return "proximo"; // amarillo - faltan 1-2 días
        } else {
            return "normal"; // verde - hay tiempo
        }
    }

    @Override
    public String toString() {
        return "Tarea{" +
                "idTarea=" + idTarea +
                ", titulo='" + titulo + '\'' +
                ", fechaEntrega=" + fechaEntrega +
                ", prioridad='" + prioridad + '\'' +
                ", completada=" + completada +
                '}';
    }
}