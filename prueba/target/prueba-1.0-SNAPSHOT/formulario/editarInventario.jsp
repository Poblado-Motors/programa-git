<%

String codigo = request.getParameter("codigo");
String producto = request.getParameter("producto");
String categotia = request.getParameter("categoria");
String stock = request.getParameter("stock");
String stock_mini = request.getParameter("stock_mini");
String precio = request.getParameter("precio");

%>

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

                            <form action="../guia/editarInventario.jsp" method="POST">
                        <div class="form-row">
                            <div class="form-group">
                                <label class="text-dark">codigo</label>
                                <input type="number" name="codigo" value="<%=codigo %>" required>
                            </div>
                            <div class="form-group">
                                <label class="text-dark">producto</label>
                                <input type="text" name="producto" value="<%=producto %>" required>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label class="text-dark">Categoria</label>
                                <input type="text" name="categoria" value="<%=categotia %>" required>
                                <!--select name="categoria">
                                    <option value="Baja">Baja</option>
                                    <option value="Media">Media</option>
                                    <option value="Alta">Alta</option>
                                </select-->
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Stock</label>
                            <input type="number" name="stock" value="<%=stock %>" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Stock minimo</label>
                            <input type="number" name="stock_mini" value="<%=stock_mini %>" required>
                        </div>
                        <div class="form-group">
                            <label class="text-dark">Precio</label>
                            <input type="number" name="precio" value="<%=precio %>" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary">Cancelar</button>
                        <button class="btnprimary">Editar Producto</button>
                    </div>
                </form>
                    </div>

                </div>
            </main>
        </div>
            
    </body>
</html>
