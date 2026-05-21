/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package datos;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private String mensaje = "";

    /* metodo de conectar */
    public Connection conectar() {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://localhost/pobladomotors";
            String user = "root";
            String password = "";

            /* objeto conexion */
            Connection conexion = DriverManager.getConnection(url, user, password);

            mensaje = "Conexión Exitosa";

            return conexion;

        } catch (ClassNotFoundException e) {

            mensaje = "Error Driver -> " + e.getMessage();

        } catch (SQLException e) {

            mensaje = "Error SQL -> " + e.getMessage();

        }

        return null;
    }

    public String getMensaje() {
        return mensaje;
    }

}
