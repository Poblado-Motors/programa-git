<%

String id = request.getParameter("id");
String cliente = request.getParameter("cliente");
String vehiculo = request.getParameter("vehiculo");
String placa = request.getParameter("placa");
String correo = request.getParameter("correo");
String telefono = request.getParameter("telefono");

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
                        
                        <div class="card-header"><h3>Formulario Registro de vehiculos</h3></div>

                            <form action="../guia/editarVehiculo.jsp" method="POST">
                        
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
            </main>
        </div>
            
    </body>
</html>
