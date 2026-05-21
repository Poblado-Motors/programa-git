/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package datos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;


public class Ordenes {
    Conexion cn = new Conexion();

    Connection con;

    PreparedStatement ps;
    

    public boolean guardar(String cliente, String vehiculo, String servicio, String prioridad, String descripcion) {

        String sql = "INSERT INTO ordenes(cliente,vehiculo,servicio,prioridad,descripcion) VALUES(?,?,?,?,?)";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, cliente);
            ps.setString(2, vehiculo);
            ps.setString(3, servicio);
            ps.setString(4, prioridad);
            ps.setString(5, descripcion);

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
    
    
    public boolean editar(int id_orden, String cliente, String vehiculo, String servicio, String prioridad, String descripcion) {

        String sql = "UPDATE ordenes SET cliente=?,vehiculo=?,servicio=?,prioridad=?,descripcion=? WHERE id_orden=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, cliente);
            ps.setString(2, vehiculo);
            ps.setString(3, servicio);
            ps.setString(4, prioridad);
            ps.setString(5, descripcion);
            ps.setInt(6, id_orden);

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
    
    public boolean eliminar(int id_orden) {

        String sql = "DELETE FROM ordenes WHERE id_orden=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            
            ps.setInt(1, id_orden);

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
