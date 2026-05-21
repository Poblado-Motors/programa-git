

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

             int id_orden = Integer.parseInt(request.getParameter("id_orden"));
             
             String cliente = request.getParameter("cliente");
             
            String vehiculo = request.getParameter("vehiculo");

            String servicio = request.getParameter("servicio");
            
            String prioridad = request.getParameter("prioridad");
            
            String descripcion = request.getParameter("descripcion");

            Ordenes ord = new Ordenes();

            boolean respuesta = ord.editar(id_orden, cliente,vehiculo, servicio, prioridad, descripcion);
            
            //JOptionPane.showMessageDialog(null, "Datos guardados");
            if(respuesta){
        %>
            <div class="alert alert-success">
                Orden actualizada correctamente
            </div>

        <%

            }else{

        %>

            <div class="alert alert-danger">
                Error al guardar 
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
