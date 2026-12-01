package pe.cibertec.interfaces;

import java.util.List;

import pe.cibertec.modelo.Sucursal;

/**
 * Contrato del patron DAO para la tabla sucursales.
 */
public interface ISucursalDAO {

    List<Sucursal> listar();

    int registrar(Sucursal sucursal);
}
