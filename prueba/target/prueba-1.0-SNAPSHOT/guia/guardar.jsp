<%-- 
    Document   : guardar
    Created on : 16/05/2026, 8:58:30 p. m.
    Author     : yesly
--%>

<%@page import="javax.swing.JOptionPane"%>
<%@page import="datos.Clientes"%>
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

            String cliente = request.getParameter("cliente");

            String vehiculo = request.getParameter("vehiculo");
            
            String placa = request.getParameter("placa");

            String correo = request.getParameter("correo");
            
            String telefono = request.getParameter("telefono");

            Clientes cli = new Clientes();

            boolean respuesta = cli.guardar(cliente,vehiculo,placa,correo,telefono);
            
            //JOptionPane.showMessageDialog(null, "Datos guardados");
            if(respuesta){
        %>
            <div class="alert alert-success">
                Cliente guardado correctamente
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
        
        <a href="../clientes.jsp" class="btn btn-success">
            Volver
        </a>
        
    </body>
</html>
