

<%@page import="datos.Vehiculos"%>
<%@page import="datos.Ordenes"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <title>Guardar</title>
    </head>
    <body>
         <%

             int id_vehiculo = Integer.parseInt(request.getParameter("id_vehiculo"));
             
            String vehiculo = request.getParameter("vehiculo");

            String modelo = request.getParameter("modelo");
            
            String descripcion = request.getParameter("descripcion");
            
            String precio = request.getParameter("precio");

            Vehiculos vh = new Vehiculos();

            boolean respuesta = vh.editar(id_vehiculo, vehiculo, modelo, descripcion, precio);
            
            //JOptionPane.showMessageDialog(null, "Datos guardados");
            if(respuesta){
        %>
            <div class="alert alert-success">
                vehiculo actualizado correctamente
            </div>

        <%

            }else{

        %>

            <div class="alert alert-danger">
                Error 
            </div>

        <%

            }

        %>
        
        <br><br>
        
        <a href="../orden.jsp" class="btn btn-success">
            Volver
        </a>
        
    </body>
</html>
