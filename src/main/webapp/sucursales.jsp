<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="pe.cibertec.modelo.Sucursal" %>
<%@ page import="pe.cibertec.util.Texto" %>
<%!
    private String v(Map<String, String> valores, String campo) {
        String valor = valores.get(campo);
        return valor == null ? "" : Texto.escape(valor);
    }
%>
<%
    List<Sucursal> sucursales = (List<Sucursal>) request.getAttribute("sucursales");
    if (sucursales == null) {
        sucursales = Collections.emptyList();
    }

    Map<String, String> errores = (Map<String, String>) request.getAttribute("errores");
    if (errores == null) {
        errores = Collections.emptyMap();
    }

    Map<String, String> valores = (Map<String, String>) request.getAttribute("valores");
    if (valores == null) {
        valores = Collections.emptyMap();
    }

    String exito = (String) request.getAttribute("exito");
    String errorGeneral = (String) request.getAttribute("errorGeneral");
    String fechaHoy = (String) request.getAttribute("fechaHoy");
    String contexto = request.getContextPath();

    String estadoSeleccionado = valores.get("estado");
    boolean abierto = estadoSeleccionado == null || "true".equalsIgnoreCase(estadoSeleccionado)
            || "1".equals(estadoSeleccionado) || "abierto".equalsIgnoreCase(estadoSeleccionado);
    long abiertas = sucursales.stream().filter(Sucursal::isEstado).count();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sucursales Bembos | Gestión Nacional</title>
    <link href="<%= contexto %>/assets/css/bootstrap.min.css" rel="stylesheet">
    <link href="<%= contexto %>/assets/css/estilos.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bembos-navbar shadow-sm">
    <div class="container-fluid px-4">
        <a class="navbar-brand d-flex align-items-center gap-2" href="<%= contexto %>/SucursalServlet">
            <span class="logo-bembos">BEMBOS</span>
            <span class="logo-punto"></span>
        </a>
        <span class="navbar-text text-white-50 d-none d-lg-inline">
            Sistema de gestión de sucursales a nivel nacional
        </span>
        <a class="btn btn-sm btn-light fw-semibold d-none d-md-inline-flex ms-auto"
           href="<%= contexto %>/SucursalServlet">
            Actualizar listado
        </a>
    </div>
</nav>

<header class="hero-bembos">
    <div class="container-fluid px-4">
        <div class="d-flex flex-wrap justify-content-between align-items-end gap-3">
            <div>
                <p class="hero-etiqueta mb-1">Evaluación de Laboratorio Nro 2</p>
                <h1 class="hero-titulo mb-1">Nuestras sucursales</h1>
                <p class="hero-texto mb-0">Registra y controla la operación de cada local a nivel nacional.</p>
            </div>
            <div class="d-flex gap-2">
                <div class="hero-stat">
                    <span class="hero-stat-numero"><%= sucursales.size() %></span>
                    <span class="hero-stat-texto">Sucursales</span>
                </div>
                <div class="hero-stat">
                    <span class="hero-stat-numero"><%= abiertas %></span>
                    <span class="hero-stat-texto">Abiertas</span>
                </div>
            </div>
        </div>
    </div>
</header>

<main class="container-fluid px-4 py-4">

    <% if (exito != null) { %>
    <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
        <strong>Registro correcto.</strong> <%= Texto.escape(exito) %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
    </div>
    <% } %>

    <% if (errorGeneral != null) { %>
    <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
        <strong>No se pudo completar la operación.</strong> <%= Texto.escape(errorGeneral) %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
    </div>
    <% } %>

    <div class="row g-4">

        <!-- ================= FORMULARIO ================= -->
        <div class="col-xl-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header card-header-bembos">
                    <h2 class="h5 mb-0">Registrar sucursal</h2>
                    <p class="mb-0 small text-white-50">Los campos con <span class="text-warning">*</span> son obligatorios.</p>
                </div>
                <div class="card-body p-4">
                    <form id="formSucursal" method="post" action="<%= contexto %>/SucursalServlet" novalidate>

                        <div class="mb-3">
                            <label class="form-label" for="nombre">Nombre de la sucursal <span class="text-danger">*</span></label>
                            <input type="text" class="form-control <%= errores.containsKey("nombre") ? "is-invalid" : "" %>"
                                   id="nombre" name="nombre" value="<%= v(valores, "nombre") %>"
                                   minlength="3" maxlength="80" required
                                   placeholder="Ej: Bembos Plaza San Miguel" autocomplete="off">
                            <div class="invalid-feedback">
                                <%= errores.containsKey("nombre") ? Texto.escape(errores.get("nombre")) : "Ingrese el nombre de la sucursal." %>
                            </div>
                        </div>

                        <div class="row g-2">
                            <div class="col-6 mb-3">
                                <label class="form-label" for="region">Región <span class="text-danger">*</span></label>
                                <input type="text" class="form-control <%= errores.containsKey("region") ? "is-invalid" : "" %>"
                                       id="region" name="region" value="<%= v(valores, "region") %>"
                                       maxlength="60" required placeholder="Lima" autocomplete="off">
                                <div class="invalid-feedback">
                                    <%= errores.containsKey("region") ? Texto.escape(errores.get("region")) : "La región es obligatoria." %>
                                </div>
                            </div>
                            <div class="col-6 mb-3">
                                <label class="form-label" for="provincia">Provincia <span class="text-danger">*</span></label>
                                <input type="text" class="form-control <%= errores.containsKey("provincia") ? "is-invalid" : "" %>"
                                       id="provincia" name="provincia" value="<%= v(valores, "provincia") %>"
                                       maxlength="60" required placeholder="Lima" autocomplete="off">
                                <div class="invalid-feedback">
                                    <%= errores.containsKey("provincia") ? Texto.escape(errores.get("provincia")) : "La provincia es obligatoria." %>
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label" for="distrito">Distrito <span class="text-danger">*</span></label>
                            <input type="text" class="form-control <%= errores.containsKey("distrito") ? "is-invalid" : "" %>"
                                   id="distrito" name="distrito" value="<%= v(valores, "distrito") %>"
                                   maxlength="60" required placeholder="San Miguel" autocomplete="off">
                            <div class="invalid-feedback">
                                <%= errores.containsKey("distrito") ? Texto.escape(errores.get("distrito")) : "El distrito es obligatorio." %>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label" for="direccion">Dirección <span class="text-danger">*</span></label>
                            <input type="text" class="form-control <%= errores.containsKey("direccion") ? "is-invalid" : "" %>"
                                   id="direccion" name="direccion" value="<%= v(valores, "direccion") %>"
                                   minlength="5" maxlength="150" required
                                   placeholder="Av. La Marina 2355" autocomplete="off">
                            <div class="invalid-feedback">
                                <%= errores.containsKey("direccion") ? Texto.escape(errores.get("direccion")) : "Ingrese la dirección del local." %>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label" for="gerente">Gerente asignado <span class="text-danger">*</span></label>
                            <input type="text" class="form-control <%= errores.containsKey("gerente") ? "is-invalid" : "" %>"
                                   id="gerente" name="gerente" value="<%= v(valores, "gerente") %>"
                                   minlength="3" maxlength="80" required
                                   placeholder="Nombres y apellidos" autocomplete="off">
                            <div class="invalid-feedback">
                                <%= errores.containsKey("gerente") ? Texto.escape(errores.get("gerente")) : "Ingrese el nombre del gerente." %>
                            </div>
                        </div>

                        <div class="row g-2">
                            <div class="col-6 mb-3">
                                <label class="form-label" for="dniGerente">DNI del gerente <span class="text-danger">*</span></label>
                                <input type="text" class="form-control <%= errores.containsKey("dniGerente") ? "is-invalid" : "" %>"
                                       id="dniGerente" name="dniGerente" value="<%= v(valores, "dniGerente") %>"
                                       inputmode="numeric" pattern="\d{8}" maxlength="8" required
                                       placeholder="8 dígitos" autocomplete="off">
                                <div class="invalid-feedback">
                                    <%= errores.containsKey("dniGerente") ? Texto.escape(errores.get("dniGerente")) : "El DNI debe tener 8 dígitos." %>
                                </div>
                            </div>
                            <div class="col-6 mb-3">
                                <label class="form-label" for="estado">Estado <span class="text-danger">*</span></label>
                                <select class="form-select <%= errores.containsKey("estado") ? "is-invalid" : "" %>"
                                        id="estado" name="estado" required>
                                    <option value="true" <%= abierto ? "selected" : "" %>>Abierto</option>
                                    <option value="false" <%= !abierto ? "selected" : "" %>>Cerrado</option>
                                </select>
                                <div class="invalid-feedback">
                                    <%= errores.containsKey("estado") ? Texto.escape(errores.get("estado")) : "Seleccione el estado." %>
                                </div>
                            </div>
                        </div>

                        <div class="fecha-sistema mb-4">
                            <span class="fecha-sistema-icono">📅</span>
                            <div>
                                <span class="fecha-sistema-etiqueta">Fecha de registro</span>
                                <span class="fecha-sistema-valor"><%= fechaHoy %> (tomada del sistema)</span>
                            </div>
                        </div>

                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-bembos px-4">Registrar sucursal</button>
                            <button type="reset" class="btn btn-outline-secondary">Limpiar</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- ================= LISTADO ================= -->
        <div class="col-xl-8">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-white border-0 pt-4 px-4 pb-0">
                    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2">
                        <div>
                            <h2 class="h5 mb-1">Sucursales registradas</h2>
                            <p class="text-secondary small mb-0">Información consolidada de todos los locales.</p>
                        </div>
                        <span class="badge rounded-pill text-bg-dark px-3 py-2">
                            <%= sucursales.size() %> registro<%= sucursales.size() == 1 ? "" : "s" %>
                        </span>
                    </div>
                </div>
                <div class="card-body p-4 d-flex flex-column">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle tabla-sucursales mb-0">
                            <thead>
                                <tr>
                                    <th>Id</th>
                                    <th>Sucursal</th>
                                    <th>Ubicación</th>
                                    <th>Fecha reg.</th>
                                    <th>Gerente</th>
                                    <th>Estado</th>
                                    <th class="text-center"></th>
                                </tr>
                            </thead>
                            <tbody>
                            <% if (sucursales.isEmpty()) { %>
                                <tr>
                                    <td colspan="7" class="text-center text-secondary py-5">
                                        No hay sucursales registradas todavía.
                                    </td>
                                </tr>
                            <% } else {
                                   for (Sucursal s : sucursales) { %>
                                <tr>
                                    <td class="fw-semibold text-secondary">#<%= s.getIdSucursal() %></td>
                                    <td>
                                        <div class="celda-principal" title="<%= Texto.escape(s.getNombre()) %>"><%= Texto.escape(s.getNombre()) %></div>
                                        <div class="celda-secundaria" title="<%= Texto.escape(s.getDireccion()) %>"><%= Texto.escape(s.getDireccion()) %></div>
                                    </td>
                                    <td>
                                        <div class="celda-principal"><%= Texto.escape(s.getRegion()) %></div>
                                        <div class="celda-secundaria"><%= Texto.escape(s.getProvincia()) %> / <%= Texto.escape(s.getDistrito()) %></div>
                                    </td>
                                    <td class="text-nowrap"><%= s.getFechaRegistroTexto() %></td>
                                    <td>
                                        <div class="celda-principal" title="<%= Texto.escape(s.getGerente()) %>"><%= Texto.escape(s.getGerente()) %></div>
                                        <div class="celda-secundaria">DNI <%= Texto.escape(s.getDniGerente()) %></div>
                                    </td>
                                    <td>
                                        <span class="badge badge-estado <%= s.isEstado() ? "badge-abierto" : "badge-cerrado" %>">
                                            <%= s.getEstadoTexto() %>
                                        </span>
                                    </td>
                                    <td class="text-center">
                                        <button type="button" class="btn btn-sm btn-outline-dark py-0 px-2"
                                                data-bs-toggle="modal" data-bs-target="#detalle<%= s.getIdSucursal() %>"
                                                title="Ver detalle de la sucursal">
                                            Ver
                                        </button>
                                    </td>
                                </tr>
                            <%     }
                               } %>
                            </tbody>
                        </table>
                    </div>

                    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mt-auto pt-4">
                        <div class="d-flex align-items-center gap-2">
                            <span class="text-secondary small">Estado:</span>
                            <span class="badge badge-estado badge-abierto">Abierto</span>
                            <span class="badge badge-estado badge-cerrado">Cerrado</span>
                        </div>
                        <span class="text-secondary small">Ordenado del registro más reciente al más antiguo.</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="text-center text-secondary small mt-4">
        Bembos · Sistema de sucursales · Lenguaje de Programación I · CIBERTEC 2026
    </footer>
</main>

<!-- Ventanas de detalle -->
<% for (Sucursal s : sucursales) { %>
<div class="modal fade" id="detalle<%= s.getIdSucursal() %>" tabindex="-1"
     aria-labelledby="titulo<%= s.getIdSucursal() %>" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header modal-header-bembos">
                <h5 class="modal-title" id="titulo<%= s.getIdSucursal() %>">
                    Sucursal #<%= s.getIdSucursal() %>
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>
            <div class="modal-body">
                <dl class="row mb-0">
                    <dt class="col-sm-4">Nombre</dt>
                    <dd class="col-sm-8"><%= Texto.escape(s.getNombre()) %></dd>

                    <dt class="col-sm-4">Región</dt>
                    <dd class="col-sm-8"><%= Texto.escape(s.getRegion()) %></dd>

                    <dt class="col-sm-4">Provincia</dt>
                    <dd class="col-sm-8"><%= Texto.escape(s.getProvincia()) %></dd>

                    <dt class="col-sm-4">Distrito</dt>
                    <dd class="col-sm-8"><%= Texto.escape(s.getDistrito()) %></dd>

                    <dt class="col-sm-4">Dirección</dt>
                    <dd class="col-sm-8"><%= Texto.escape(s.getDireccion()) %></dd>

                    <dt class="col-sm-4">Fecha de registro</dt>
                    <dd class="col-sm-8"><%= s.getFechaRegistroTexto() %></dd>

                    <dt class="col-sm-4">Gerente</dt>
                    <dd class="col-sm-8"><%= Texto.escape(s.getGerente()) %></dd>

                    <dt class="col-sm-4">DNI del gerente</dt>
                    <dd class="col-sm-8"><%= Texto.escape(s.getDniGerente()) %></dd>

                    <dt class="col-sm-4">Estado</dt>
                    <dd class="col-sm-8 mb-0">
                        <span class="badge badge-estado <%= s.isEstado() ? "badge-abierto" : "badge-cerrado" %>">
                            <%= s.getEstadoTexto() %>
                        </span>
                    </dd>
                </dl>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-dark" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>
<% } %>

<script src="<%= contexto %>/assets/js/bootstrap.bundle.min.js"></script>
<script src="<%= contexto %>/assets/js/validacion.js"></script>
</body>
</html>
