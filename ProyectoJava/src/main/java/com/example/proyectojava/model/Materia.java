package com.example.proyectojava.model;

public class Materia {
    private int idMateria;
    private int idUsuario;
    private String nombreMateria;
    private String color;

    public Materia() {
    }

    public Materia(int idUsuario, String nombreMateria, String color) {
        this.idUsuario = idUsuario;
        this.nombreMateria = nombreMateria;
        this.color = color;
    }

    public int getIdMateria() {
        return idMateria;
    }

    public void setIdMateria(int idMateria) {
        this.idMateria = idMateria;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombreMateria() {
        return nombreMateria;
    }

    public void setNombreMateria(String nombreMateria) {
        this.nombreMateria = nombreMateria;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }
}