<%-- 
    Document   : inventario
    Created on : 15/05/2026, 12:47:47 p. m.
    Author     : yesly
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Poblado Motors - Inventario</title>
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

                <div class="alert alert-danger">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
                <line x1="12" y1="9" x2="12" y2="13"></line>
                <line x1="12" y1="17" x2="12.01" y2="17"></line>
            </svg>
            <div>
                <h3>Alertas de Inventario</h3>
                <p>producto(s) con stock bajo el mínimo requerido</p>
            </div>
        </div>
        

        <!-- Toolbar -->
        <div class="toolbar" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
            <div class="search-box">
                <svg class="search-icon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="11" cy="11" r="8"></circle>
                    <path d="m21 21-4.35-4.35"></path>
                </svg>
                <input type="text" id="inventory-search" placeholder="Buscar repuestos...">
            </div>
            <a class="btnprimary" href="formulario/frmInventario.jsp">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                Nuevo Repuesto
            </a>
        </div>

        <!-- Stats -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-info">
                    <h3>Total Productos</h3>
                    <div class="stat-value">50</div>
                </div>
                <div class="stat-icon icon-primary">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <line x1="16.5" y1="9.4" x2="7.5" y2="4.21"></line>
                        <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                    </svg>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-info">
                    <h3>Stock Bajo</h3>
                    <div class="stat-value">10</div>
                </div>
                <div class="stat-icon icon-danger">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
                    </svg>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-info">
                    <h3>Valor Inventario</h3>
                    <div class="stat-value" style="font-size: 24px">500.000</div>
                </div>
                <div class="stat-icon icon-secondary">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <line x1="12" y1="1" x2="12" y2="23"></line>
                        <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                    </svg>
                </div>
            </div>
        </div>

        <!-- Inventory Table -->
        <div class="card">
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Código</th>
                            <th>Producto</th>
                            <th>Categoría</th>
                            <th>Stock</th>
                            <th>Stock Mín.</th>
                            <th>Precio</th>
                            <th>Estado</th>
                        </tr>
                    </thead>
                    <tbody id="inventory-table-body">
                        
                        <jsp:include page="servletInventario"/>
                        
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

        </div>
    </main>
</div>
      <!-- Modal -->
        <div id="inventario" class="modal fade" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header btnprimary">
                    <h5 class="modal-title text-white" id="exampleModalLabel">Nuevo Repuesto</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                  </div>
                <div class="modal-body">
                    <form action="guia/guardarInventario.jsp" method="POST">
                        <div class="form-row">
                            <div class="form-group">
                                <label class="text-dark">codigo</label>
                                <input type="number" name="codigo" required>
                            </div>
                            <div class="form-group">
                                <label class="text-dark">producto</label>
                                <input type="text" name="producto" required>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label class="text-dark">Categoria</label>
                                <input type="text" name="categoria" required>
                                <!--select name="categoria">
                                    <option value="Baja">Baja</option>
                                    <option value="Media">Media</option>
                                    <option value="Alta">Alta</option>
                                </select-->
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Stock</label>
                            <input type="number" name="stock" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Stock minimo</label>
                            <input type="number" name="stock_mini" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Precio</label>
                            <input type="number" name="precio" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary">Cancelar</button>
                        <button class="btnprimary">Crear Producto</button>
                    </div>
                </form>
            </div>
            </div>
        </div>
      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
    <script src="js/script.js"></script>
    </body>
</html>
