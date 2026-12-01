package pe.cibertec.servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import pe.cibertec.dao.SucursalDAO;
import pe.cibertec.interfaces.ISucursalDAO;
import pe.cibertec.modelo.Sucursal;
import pe.cibertec.validacion.ValidadorSucursal;

/**
 * Servlet que atiende el listado (GET) y el registro (POST) de sucursales.
 */
@WebServlet(name = "SucursalServlet", urlPatterns = { "/SucursalServlet" })
public class SucursalServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String VISTA = "/sucursales.jsp";
    private static final DateTimeFormatter FORMATO_FECHA = DateTimeFormatter.ofPattern("dd/MM/yyyy");

    private final ISucursalDAO sucursalDAO = new SucursalDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        request.setAttribute("valores", new HashMap<String, String>());
        mostrarVista(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        Map<String, String> valores = new HashMap<>();
        valores.put("nombre", request.getParameter("nombre"));
        valores.put("region", request.getParameter("region"));
        valores.put("provincia", request.getParameter("provincia"));
        valores.put("distrito", request.getParameter("distrito"));
        valores.put("direccion", request.getParameter("direccion"));
        valores.put("gerente", request.getParameter("gerente"));
        valores.put("dniGerente", request.getParameter("dniGerente"));
        valores.put("estado", request.getParameter("estado"));

        Sucursal sucursal = new Sucursal();
        Map<String, String> errores = ValidadorSucursal.validar(valores, sucursal);

        if (errores.isEmpty()) {
            try {
                if (sucursalDAO.registrar(sucursal) == 1) {
                    request.setAttribute("exito",
                            "La sucursal \"" + sucursal.getNombre() + "\" se registró correctamente.");
                    valores.clear();
                } else {
                    request.setAttribute("errorGeneral",
                            "No se pudo registrar la sucursal. Intente nuevamente.");
                }
            } catch (RuntimeException e) {
                request.setAttribute("errorGeneral", "Ocurrió un problema al guardar en la base de datos.");
                log("Error al registrar sucursal", e);
            }
        } else {
            request.setAttribute("errorGeneral", "Revise los datos marcados en rojo antes de registrar.");
        }

        request.setAttribute("valores", valores);
        request.setAttribute("errores", errores);
        mostrarVista(request, response);
    }

    private void mostrarVista(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getAttribute("errores") == null) {
            request.setAttribute("errores", Collections.emptyMap());
        }

        request.setAttribute("fechaHoy", LocalDate.now().format(FORMATO_FECHA));

        try {
            request.setAttribute("sucursales", sucursalDAO.listar());
        } catch (RuntimeException e) {
            request.setAttribute("sucursales", Collections.emptyList());
            if (request.getAttribute("errorGeneral") == null) {
                request.setAttribute("errorGeneral",
                        "No se pudo obtener el listado de sucursales: " + e.getMessage());
            }
            log("Error al listar sucursales", e);
        }

        request.getRequestDispatcher(VISTA).forward(request, response);
    }
}
