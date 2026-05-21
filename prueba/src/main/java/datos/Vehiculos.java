/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package datos;

import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 *
 * @author yesly
 */
public class Vehiculos {
    Conexion cn = new Conexion();

    Connection con;

    PreparedStatement ps;

    public boolean guardar(String vehiculo, String modelo, String descripcion, String precio) {

        String sql = "INSERT INTO vehiculos(vehiculo,modelo,descripcion,precio) VALUES(?,?,?,?)";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, vehiculo);
            ps.setString(2, modelo);
            ps.setString(3, descripcion);
            ps.setString(4, precio);

            ps.executeUpdate();

            return true;

        } catch (Exception e) {

            System.out.println("ERROR COMPLETO -> " + e);

            e.printStackTrace();

            return false;
            
            //System.out.println("Error -> " + e);

            //return false;
        }

    }
    
    
    public boolean editar(int id_vehiculo, String vehiculo, String modelo, String descripcion, String precio) {

        String sql = "UPDATE vehiculos SET vehiculo=?,modelo=?,decripcion=?,precio=? WHERE id_vehiculo=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, vehiculo);
            ps.setString(2, modelo);
            ps.setString(3, descripcion);
            ps.setString(4, precio);
            ps.setInt(5, id_vehiculo);

            ps.executeUpdate();

            return true;

        } catch (Exception e) {

            System.out.println("ERROR COMPLETO -> " + e);

            e.printStackTrace();

            return false;
            
            //System.out.println("Error -> " + e);

            //return false;
        }

    }
    
    public boolean eliminar(int id_vehiculo) {

        String sql = "DELETE FROM vehiculos WHERE id_vehiculo=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            
            ps.setInt(1, id_vehiculo);

            ps.executeUpdate();

            return true;

        } catch (Exception e) {

            System.out.println("ERROR COMPLETO -> " + e);

            e.printStackTrace();

            return false;
            
            //System.out.println("Error -> " + e);

            //return false;
        }

    }
}
