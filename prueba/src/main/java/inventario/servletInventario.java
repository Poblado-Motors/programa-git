/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package inventario;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import com.mysql.jdbc.Driver;


@WebServlet(name = "servletInventario", urlPatterns = {"/servletInventario"})
public class servletInventario extends HttpServlet {

    Connection con = null;
    Statement st = null;
    ResultSet rs = null;
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try (PrintWriter out = response.getWriter()) {
            
            try {
                
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost/pobladomotors?user=root&password=");
                st = con.createStatement();
                rs=st.executeQuery("SELECT * FROM inventario");
                while (rs.next()) {
                   out.print("<tr>"
                           + "<td>"+ rs.getString(1) +"</td>"
                           + "<td>"+ rs.getString(2) +"</td>"
                           + "<td>"+ rs.getString(3) +"</td>"
                           + "<td>"+ rs.getString(4) +"</td>"
                           + "<td>"+ rs.getString(5) +"</td>"
                           + "<td>"+ rs.getString(6) +"</td>"
                           + "<td>"
                            + "<a href='formulario/editarInventario.jsp?accion=editar&codigo=" + rs.getString(1) + "&producto=" + rs.getString(2) + "&categoria=" + rs.getString(3) + "&stock=" + rs.getString(4) + "&stock_mini=" + rs.getString(5) + "&precio=" + rs.getString(6) + "' "
                            + "style='background:#007bff;color:white;padding:5px 10px;text-decoration:none;border-radius:5px;'>Editar</a>"

                            + " "

                            + "<a href='guia/eliminarInventario.jsp?accion=eliminar&codigo=" + rs.getString(1) + "' "
                            + "style='background:#dc3545;color:white;padding:5px 10px;text-decoration:none;border-radius:5px;' "
                            + "onclick='return confirm(\"¿Seguro que deseas eliminar?\")'>Eliminar</a>"
                            + "</td>"
                           + "</tr>"
                   );
                     
                }
                
            } catch (Exception e) {
                out.print("error mysql " + e);
            }
            
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
