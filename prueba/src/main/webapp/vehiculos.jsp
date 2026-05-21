<%-- 
    Document   : vehiculos
    Created on : 15/05/2026, 12:55:55 p. m.
    Author     : yesly
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Poblado Motors - Sistema de Gestión</title>
        <link rel="stylesheet" href="css/styles.css">
        <link rel="icon" href="img/logo.png">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    </head>
    <body>
        <div class="main-app">
        <!-- Sidebar -->
         <jsp:include page="java/menu.jsp" />

        <!-- Contenido Principal -->
        <main class="main-content">
            <!-- Header -->
            <jsp:include page="java/barra.jsp" />

            <!-- Vistas -->
            <div id="content-area" class="content-area">
                
             <div class="toolbar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
                <!-- Filters -->
                <div class="filter-tabs">
                    <button class="filter-tab active" data-filter="all">Todas</button>
                    <button class="filter-tab" data-filter="Pendiente">Disponibles</button>
                    <button class="filter-tab" data-filter="En proceso">Vendidos</button>
                    <button class="filter-tab" data-filter="Completado">En servicio</button>
                </div>
                
                <!--a class="btnprimary" href="formulario/frmVehiculos.jsp">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <line x1="12" y1="5" x2="12" y2="19"></line>
                        <line x1="5" y1="12" x2="19" y2="12"></line>
                    </svg>
                    Nuevo Vehiculo
                </a-->
            </div>

                <!-- --------------------- -->

                <div class="row">
                    <div class="col-md-4">
                        <div class="card client-card">
                            <div class="card-header">
                                <img src="img/1.jpeg" alt="" width="100%" height="200" class="imagen_vehiculo">
                            </div>
                            <div class="card-body">
                                <label class="text-dark titulo">Nombre</label><br>
                                <label class="text-secondary descrip">descripcion</label>
                                <br><br>
                                <h5 class="precio">$ <span>60.000.000</span> Cop</h5>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card client-card">
                            <div class="card-header">
                                <img src="img/2.jpeg" alt="" width="100%" height="200" class="imagen_vehiculo">
                            </div>
                            <div class="card-body">
                                <label class="text-dark titulo">Nombre</label><br>
                                <label class="text-secondary descrip">descripcion</label>
                                <br><br>
                                <h5 class="precio">$ <span>70.000.000</span> Cop</h5>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card client-card">
                            <div class="card-header">
                                <img src="img/3.jpeg" alt="" width="100%" height="200" class="imagen_vehiculo">
                            </div>
                            <div class="card-body">
                                <label class="text-dark titulo">Nombre</label><br>
                                <label class="text-secondary descrip">descripcion</label>
                                <br><br>
                                <h5 class="precio">$ <span>50.000.000</span> Cop</h5>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <div class="card-header">
                                <img src="img/4.jpeg" alt="" width="100%" height="200" class="imagen_vehiculo">
                            </div>
                            <div class="card-body">
                                <label class="text-dark titulo">Nombre</label><br>
                                <label class="text-secondary descrip">descripcion</label>
                                <br><br>
                                <h5 class="precio">$ <span>55.000.000</span> Cop</h5>
                            </div>
                        </div>
                    </div>
                </div>


            </div>

        </main>
    </div>
            
      <!-- Modal -->
        <div id="clientes" class="modal fade" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header btnprimary">
                    <h5 class="modal-title text-white" id="exampleModalLabel">Nuevo Vehiculo</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                  </div>
                <div class="modal-body">
                    <form action="guia/guardarVehiculo.jsp" method="POST">
                        
                        <div class="form-group">
                            <label class="text-dark">Nombre vehículo</label>
                            <input type="text" name="vehiculo" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">modelo del vehículo</label>
                            <input type="text" name="modelo" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Descripción</label>
                            <textarea name="descripcion"></textarea>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Precio</label>
                            <input type="text" name="precio" required>
                        </div>
                     
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary">Cancelar</button>
                        <button class="btnprimary">Registrar</button>
                    </div>
                </form>
            </div>
            </div>
        </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    <script src="js/script.js"></script>
    </body>
</html>
