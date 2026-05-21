<%-- 
    Document   : frmCliente
    Created on : 18/05/2026, 9:29:49 p. m.
    Author     : yesly
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="../css/styles.css">
        <link rel="icon" href="../img/logo.png">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <title>Formulario Clientes</title>
    </head>
    <body>
        <div class="main-app">
            <!-- Sidebar -->
            <jsp:include page="../java/menuDos.jsp" />

            <!-- Contenido Principal -->
            <main class="main-content">
                <!-- Header -->
                <jsp:include page="../java/barraDos.jsp" />

                <!-- Vistas -->
                <div id="content-area" class="content-area">

                    <div class="card p-2">
                        
                        <div class="card-header"><h3>Formulario Ingreso de producto</h3></div>

                            <form action="../guia/guardarInventario.jsp" method="POST">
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
            </main>
        </div>
            
    </body>
</html>
