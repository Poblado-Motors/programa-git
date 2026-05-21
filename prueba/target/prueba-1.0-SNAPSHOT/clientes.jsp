<%-- 
    Document   : clientes
    Created on : 15/05/2026, 12:52:03 p. m.
    Author     : yesly
--%>

<%@page import="javax.swing.JOptionPane"%>
<%@page import="datos.Clientes"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Poblado Motors - Clientes</title>
        <link rel="stylesheet" href="css/styles.css">
        <link rel="icon" href="img/logo.png">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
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
                    <div class="search-box">
                        <svg class="search-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="11" cy="11" r="8"></circle>
                            <path d="m21 21-4.35-4.35"></path>
                        </svg>
                        <input type="text" id="client-search" placeholder="Buscar clientes...">
                    </div>
                    <!--button class="btnprimary" data-bs-toggle="modal" data-bs-target="#clientes" data-bs-whatever="@getbootstrap">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="5" x2="12" y2="19"></line>
                            <line x1="5" y1="12" x2="19" y2="12"></line>
                        </svg>
                        Nuevo Cliente
                    </button-->
                    <a class="btnprimary" href="formulario/frmCliente.jsp">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <line x1="12" y1="5" x2="12" y2="19"></line>
                            <line x1="5" y1="12" x2="19" y2="12"></line>
                        </svg>
                        Nuevo Cliente
                    </a>
                </div>

                <!-- Stats -->
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-info">
                            <h3>Total Clientes</h3>
                            <div class="stat-value">50</div>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-info">
                            <h3>Servicios este mes</h3>
                            <div class="stat-value">24</div>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-info">
                            <h3>Clientes Activos</h3>
                            <div class="stat-value">8</div>
                        </div>
                    </div>
                </div>

                <!-- Client Grid -->
                <div class="client-grid" id="client-grid">
                    
                </div>

                <div class="card">
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Modelo</th>
                            <th>Placa</th>
                            <th>Email</th>
                            <th>Telefono</th>
                            <th>Accion</th>
                        </tr>
                    </thead>
                    <tbody id="inventory-table-body">
                        
                        <jsp:include page="servletClientes"/>
                        
                            <!--tr>
                                
                                <td>
                                    <span class="badge badge-danger">Stock Bajo</span>' :
                                    <span class="badge badge-success">Normal</span>'
                                </td>
                            </tr-->
                    </tbody>
                </table>
            </div>
        </div>
                
                <!-- -------------------------------------------------------- -->

                <div class="client-card">
                    <div class="client-header">
                        <div>
                            <div class="client-name">Lolo</div>
                            <div class="client-vehicle">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M5 17h14v-4H5v4zm0 0v2a2 2 0 002 2h10a2 2 0 002-2v-2M5 17V9m14 8V9M5 9V7a2 2 0 012-2h10a2 2 0 012 2v2M5 9h14"/>
                                </svg>
                                <span>mazda 3 2021</span>
                                <span class="client-plate">GHI-789</span>
                            </div>
                        </div>
                        <div class="badge badge-secondary"> servicios</div>
                    </div>
                    <div class="client-info">
                        <div class="info-row">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                <line x1="16" y1="2" x2="16" y2="6"></line>
                                <line x1="8" y1="2" x2="8" y2="6"></line>
                                <line x1="3" y1="10" x2="21" y2="10"></line>
                            </svg>
                            <span>lolo@gmail.com</span>
                        </div>
                        <div class="info-row">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
                            </svg>
                            <span>315 555 5555</span>
                        </div>
                    </div>
                    <div class="client-footer">
                        <span>Último servicio: 16/04/2026</span>
                        <button>Ver historial</button>
                    </div>
                </div>
                
                <br>
                <!-- ------------------------------------------------------------------ -->

                <div class="client-card">
                    <div class="client-header">
                        <div>
                            <div class="client-name">Lolo</div>
                            <div class="client-vehicle">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M5 17h14v-4H5v4zm0 0v2a2 2 0 002 2h10a2 2 0 002-2v-2M5 17V9m14 8V9M5 9V7a2 2 0 012-2h10a2 2 0 012 2v2M5 9h14"/>
                                </svg>
                                <span>mazda 3 2021</span>
                                <span class="client-plate">GHI-789</span>
                            </div>
                        </div>
                        <div class="badge badge-secondary"> servicios</div>
                    </div>
                    <div class="client-info">
                        <div class="info-row">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                                <line x1="16" y1="2" x2="16" y2="6"></line>
                                <line x1="8" y1="2" x2="8" y2="6"></line>
                                <line x1="3" y1="10" x2="21" y2="10"></line>
                            </svg>
                            <span>lolo@gmail.com</span>
                        </div>
                        <div class="info-row">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
                            </svg>
                            <span>315 555 5555</span>
                        </div>
                    </div>
                    <div class="client-footer">
                        <span>Último servicio: 16/04/2026</span>
                        <button>Ver historial</button>
                    </div>
                </div>

            </div>
        </main>
    </div>
            
     <!-- Modal -->
        <!--div id="clientes" class="modal fade" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header btnprimary">
                    <h5 class="modal-title text-white" id="exampleModalLabel">Nuevo cliente</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                  </div>
                <div class="modal-body">
                    
                    <form action="guia/guardar.jsp" method="POST">
                        <div class="form-row">
                            <div class="form-group">
                                <label class="text-dark">Nombre Cliente</label>
                                <input type="text" name="cliente" required>
                            </div>
                            <div class="form-group">
                                <label class="text-dark">Vehiculo</label>
                                <input type="text" name="vehiculo" required>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">placa</label>
                            <input type="text" name="placa" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">E-mail</label>
                            <input type="text" name="correo" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Telefono</label>
                            <input type="text" name="telefono" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary">Cancelar</button>
                        <button class="btnprimary">Crear Cliente</button>
                    </div>
                </form>
            </div>
            </div>
        </div-->
     
     
     
     <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
    <script src="js/script.js"></script>
    </body>
</html>
