package pe.cibertec.modelo;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

/**
 * Entidad que representa una sucursal de Bembos a nivel nacional.
 */
public class Sucursal {

    private static final DateTimeFormatter FORMATO_VISTA = DateTimeFormatter.ofPattern("dd/MM/yyyy");

    private int idSucursal;
    private String nombre;
    private String region;
    private String provincia;
    private String distrito;
    private String direccion;
    private LocalDate fechaRegistro;
    private String gerente;
    private String dniGerente;
    private boolean estado;

    public Sucursal() {
    }

    public Sucursal(int idSucursal, String nombre, String region, String provincia, String distrito,
                    String direccion, LocalDate fechaRegistro, String gerente, String dniGerente, boolean estado) {
        this.idSucursal = idSucursal;
        this.nombre = nombre;
        this.region = region;
        this.provincia = provincia;
        this.distrito = distrito;
        this.direccion = direccion;
        this.fechaRegistro = fechaRegistro;
        this.gerente = gerente;
        this.dniGerente = dniGerente;
        this.estado = estado;
    }

    public int getIdSucursal() {
        return idSucursal;
    }

    public void setIdSucursal(int idSucursal) {
        this.idSucursal = idSucursal;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }

    public String getProvincia() {
        return provincia;
    }

    public void setProvincia(String provincia) {
        this.provincia = provincia;
    }

    public String getDistrito() {
        return distrito;
    }

    public void setDistrito(String distrito) {
        this.distrito = distrito;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public LocalDate getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(LocalDate fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public String getGerente() {
        return gerente;
    }

    public void setGerente(String gerente) {
        this.gerente = gerente;
    }

    public String getDniGerente() {
        return dniGerente;
    }

    public void setDniGerente(String dniGerente) {
        this.dniGerente = dniGerente;
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }

    /* ---------- Apoyo para la vista JSP ---------- */

    public String getFechaRegistroTexto() {
        return fechaRegistro == null ? "" : fechaRegistro.format(FORMATO_VISTA);
    }

    public String getEstadoTexto() {
        return estado ? "Abierto" : "Cerrado";
    }

    public String getEstadoValor() {
        return Boolean.toString(estado);
    }

    public String getUbicacion() {
        return (region == null ? "" : region)
                + " / " + (provincia == null ? "" : provincia)
                + " / " + (distrito == null ? "" : distrito);
    }
}
