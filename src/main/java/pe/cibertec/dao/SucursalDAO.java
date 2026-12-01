package pe.cibertec.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import pe.cibertec.conexion.Conexion;
import pe.cibertec.interfaces.ISucursalDAO;
import pe.cibertec.modelo.Sucursal;

/**
 * Implementacion del patron DAO para la tabla sucursales.
 */
public class SucursalDAO implements ISucursalDAO {

    private static final String SQL_LISTAR =
            "SELECT id_sucursal, nombre, region, provincia, distrito, direccion, "
          + "fecha_registro, gerente, dni_gerente, estado "
          + "FROM sucursales ORDER BY id_sucursal DESC";

    private static final String SQL_REGISTRAR =
            "INSERT INTO sucursales "
          + "(nombre, region, provincia, distrito, direccion, fecha_registro, gerente, dni_gerente, estado) "
          + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    @Override
    public List<Sucursal> listar() {
        List<Sucursal> sucursales = new ArrayList<>();

        try (Connection conexion = Conexion.getConnection();
             PreparedStatement sentencia = conexion.prepareStatement(SQL_LISTAR);
             ResultSet resultado = sentencia.executeQuery()) {

            while (resultado.next()) {
                sucursales.add(mapearSucursal(resultado));
            }

        } catch (Exception e) {
            throw new RuntimeException("Error al listar las sucursales: " + e.getMessage(), e);
        }

        return sucursales;
    }

    @Override
    public int registrar(Sucursal sucursal) {
        try (Connection conexion = Conexion.getConnection();
             PreparedStatement sentencia = conexion.prepareStatement(SQL_REGISTRAR)) {

            sentencia.setString(1, sucursal.getNombre());
            sentencia.setString(2, sucursal.getRegion());
            sentencia.setString(3, sucursal.getProvincia());
            sentencia.setString(4, sucursal.getDistrito());
            sentencia.setString(5, sucursal.getDireccion());
            sentencia.setDate(6, Date.valueOf(sucursal.getFechaRegistro()));
            sentencia.setString(7, sucursal.getGerente());
            sentencia.setString(8, sucursal.getDniGerente());
            sentencia.setBoolean(9, sucursal.isEstado());

            return sentencia.executeUpdate();

        } catch (Exception e) {
            throw new RuntimeException("Error al registrar la sucursal: " + e.getMessage(), e);
        }
    }

    private Sucursal mapearSucursal(ResultSet resultado) throws Exception {
        Sucursal sucursal = new Sucursal();
        sucursal.setIdSucursal(resultado.getInt("id_sucursal"));
        sucursal.setNombre(resultado.getString("nombre"));
        sucursal.setRegion(resultado.getString("region"));
        sucursal.setProvincia(resultado.getString("provincia"));
        sucursal.setDistrito(resultado.getString("distrito"));
        sucursal.setDireccion(resultado.getString("direccion"));

        Date fecha = resultado.getDate("fecha_registro");
        sucursal.setFechaRegistro(fecha == null ? null : fecha.toLocalDate());

        sucursal.setGerente(resultado.getString("gerente"));
        sucursal.setDniGerente(resultado.getString("dni_gerente"));
        sucursal.setEstado(resultado.getBoolean("estado"));
        return sucursal;
    }
}
