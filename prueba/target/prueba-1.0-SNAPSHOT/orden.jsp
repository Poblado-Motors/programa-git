<%-- 
    Document   : orden
    Created on : 15/05/2026, 12:25:48 p. m.
    Author     : yesly
--%>

<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/styles.css">
        <link rel="icon" href="img/logo.png">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <title>Poblado Motors - Órdenes</title>
    </head>
    <body>
        <div class="main-app">
        <jsp:include page="java/menu.jsp" />

        <!-- Contenido Principal -->
        <main class="main-content">
            <!-- Header -->
            <jsp:include page="java/barra.jsp" />

        <div id="content-area" class="content-area">

        <div class="toolbar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
            <div class="search-box">
                <svg class="search-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="11" cy="11" r="8"></circle>
                    <path d="m21 21-4.35-4.35"></path>
                </svg>
                <input type="text" id="order-search" placeholder="Buscar por cliente, vehículo o ID...">
            </div>
            <!--button class="btnprimary" data-bs-toggle="modal" data-bs-target="#ordenes" data-bs-whatever="@getbootstrap">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Nueva Orden
            </button-->
            <a class="btnprimary" href="formulario/frmOrdenes.jsp">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Nueva Orden
            </a>
        </div>
            
            
            <!-- Modal -->
        <div id="ordenes" class="modal fade" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header btnprimary">
                    <h5 class="modal-title text-white" id="exampleModalLabel">Nueva orden de servicio</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                  </div>
                <div class="modal-body">
                    <form action="guia/guardarOrden.jsp" method="POST">
                        <div class="form-row">
                            <div class="form-group">
                                <label class="text-dark">Cliente</label>
                                <input type="text" name="cliente" required>
                            </div>
                            <div class="form-group">
                                <label class="text-dark">Vehículo</label>
                                <input type="text" name="vehiculo" required>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label class="text-dark">Servicio</label>
                                <input type="text" name="servicio" required>
                            </div>
                            <div class="form-group">
                                <label class="text-dark">Prioridad</label>
                                <select name="prioridad">
                                    <option value="Baja">Baja</option>
                                    <option value="Media">Media</option>
                                    <option value="Alta">Alta</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Descripción</label>
                            <textarea name="descripcion"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary">Cancelar</button>
                        <button class="btnprimary">Crear Orden</button>
                    </div>
                </form>
            </div>
            </div>
        </div>
            

        <!-- Filters -->
        <div class="filter-tabs">
            <button class="filter-tab active" data-filter="all">Todas</button>
            <button class="filter-tab" data-filter="Pendiente">Pendiente</button>
            <button class="filter-tab" data-filter="En proceso">En proceso</button>
            <button class="filter-tab" data-filter="Completado">Completado</button>
        </div>

        <!-- Orders Table -->
        <div class="card">
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Vehículo</th>
                            <th>Servicio</th>
                            <th>Estado</th>
                            <th>Prioridad</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="orders-table-body">
                        <jsp:include page="servletOrden"/>
                    </tbody>
                </table>
            </div>
        </div>

        
        </div>
    </main>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
    
    </body>
</html>
