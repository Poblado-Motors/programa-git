<%-- 
    Document   : guardar
    Created on : 16/05/2026, 8:58:30 p. m.
    Author     : yesly
--%>

<%@page import="datos.Inventario"%>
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

             String codigo = request.getParameter("codigo");
             
            String producto = request.getParameter("producto");

            String categoria = request.getParameter("categoria");
            
            String stock = request.getParameter("stock");
            
            String stock_mini = request.getParameter("stock_mini");
            
            String precio = request.getParameter("precio");

            Inventario inv = new Inventario();

            boolean respuesta = inv.editar(codigo, producto, categoria, stock, stock_mini, precio);
            
            //JOptionPane.showMessageDialog(null, "Datos guardados");
            if(respuesta){
        %>
            <div class="alert alert-success">
                Producto actualizado correctamente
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
        
        <a href="../inventario.jsp" class="btn btn-success">
            Volver
        </a>
        
    </body>
</html>
