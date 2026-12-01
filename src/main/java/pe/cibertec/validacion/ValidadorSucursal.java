package pe.cibertec.validacion;

import java.time.LocalDate;
import java.util.LinkedHashMap;
import java.util.Map;

import pe.cibertec.modelo.Sucursal;

/**
 * Validaciones del lado del servidor para el registro de sucursales.
 */
public final class ValidadorSucursal {

    private ValidadorSucursal() {
    }

    /**
     * Valida los datos del formulario y completa la sucursal si todo esta correcto.
     * Devuelve un mapa con los mensajes de error por campo.
     */
    public static Map<String, String> validar(Map<String, String> valores, Sucursal sucursal) {
        Map<String, String> errores = new LinkedHashMap<>();

        // La fecha de registro siempre se toma del sistema, nunca del formulario.
        sucursal.setFechaRegistro(LocalDate.now());

        // 1. Nombre de la sucursal: requerido, entre 3 y 80 caracteres
        String nombre = limpiar(valores.get("nombre"));
        if (nombre.isEmpty()) {
            errores.put("nombre", "El nombre de la sucursal es obligatorio.");
        } else if (nombre.length() < 3 || nombre.length() > 80) {
            errores.put("nombre", "El nombre debe tener entre 3 y 80 caracteres.");
        } else {
            sucursal.setNombre(nombre);
        }

        // 2. Region: requerida, maximo 60 caracteres
        String region = limpiar(valores.get("region"));
        if (region.isEmpty()) {
            errores.put("region", "La región es obligatoria.");
        } else if (region.length() > 60) {
            errores.put("region", "La región no debe superar los 60 caracteres.");
        } else {
            sucursal.setRegion(region);
        }

        // 3. Provincia: requerida, maximo 60 caracteres
        String provincia = limpiar(valores.get("provincia"));
        if (provincia.isEmpty()) {
            errores.put("provincia", "La provincia es obligatoria.");
        } else if (provincia.length() > 60) {
            errores.put("provincia", "La provincia no debe superar los 60 caracteres.");
        } else {
            sucursal.setProvincia(provincia);
        }

        // 4. Distrito: requerido, maximo 60 caracteres
        String distrito = limpiar(valores.get("distrito"));
        if (distrito.isEmpty()) {
            errores.put("distrito", "El distrito es obligatorio.");
        } else if (distrito.length() > 60) {
            errores.put("distrito", "El distrito no debe superar los 60 caracteres.");
        } else {
            sucursal.setDistrito(distrito);
        }

        // 5. Direccion: requerida, entre 5 y 150 caracteres
        String direccion = limpiar(valores.get("direccion"));
        if (direccion.isEmpty()) {
            errores.put("direccion", "La dirección es obligatoria.");
        } else if (direccion.length() < 5 || direccion.length() > 150) {
            errores.put("direccion", "La dirección debe tener entre 5 y 150 caracteres.");
        } else {
            sucursal.setDireccion(direccion);
        }

        // 6. Gerente asignado: requerido, entre 3 y 80 caracteres
        String gerente = limpiar(valores.get("gerente"));
        if (gerente.isEmpty()) {
            errores.put("gerente", "El gerente asignado es obligatorio.");
        } else if (gerente.length() < 3 || gerente.length() > 80) {
            errores.put("gerente", "El nombre del gerente debe tener entre 3 y 80 caracteres.");
        } else {
            sucursal.setGerente(gerente);
        }

        // 7. DNI del gerente: requerido, exactamente 8 digitos
        String dni = limpiar(valores.get("dniGerente"));
        if (dni.isEmpty()) {
            errores.put("dniGerente", "El DNI del gerente es obligatorio.");
        } else if (!dni.matches("\\d{8}")) {
            errores.put("dniGerente", "El DNI debe tener exactamente 8 dígitos numéricos.");
        } else {
            sucursal.setDniGerente(dni);
        }

        // 8. Estado de la sucursal: true = abierto, false = cerrado
        String estado = limpiar(valores.get("estado"));
        if (estado.isEmpty()) {
            sucursal.setEstado(true);
        } else if (estado.equalsIgnoreCase("true") || estado.equals("1")
                || estado.equalsIgnoreCase("abierto") || estado.equalsIgnoreCase("on")) {
            sucursal.setEstado(true);
        } else if (estado.equalsIgnoreCase("false") || estado.equals("0")
                || estado.equalsIgnoreCase("cerrado")) {
            sucursal.setEstado(false);
        } else {
            errores.put("estado", "El estado debe ser Abierto o Cerrado.");
        }

        return errores;
    }

    private static String limpiar(String valor) {
        return valor == null ? "" : valor.trim();
    }
}
