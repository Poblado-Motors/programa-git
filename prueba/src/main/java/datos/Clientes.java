/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package datos;

import datos.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class Clientes {
    Conexion cn = new Conexion();

    Connection con;

    PreparedStatement ps;

    public boolean guardar(String cliente, String vehiculo, String placa, String correo, String telefono) {

        String sql = "INSERT INTO clientes(cliente,vehiculo,placa,correo,telefono) VALUES(?,?,?,?,?)";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, cliente);
            ps.setString(2, vehiculo);
            ps.setString(3, placa);
            ps.setString(4, correo);
            ps.setString(5, telefono);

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
    
    
    public boolean editar(int id_cliente, String cliente, String vehiculo, String placa, String correo, String telefono) {

        String sql = "UPDATE clientes SET cliente=?,vehiculo=?,placa=?,correo=?,telefono=? WHERE id_cliente=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, cliente);
            ps.setString(2, vehiculo);
            ps.setString(3, placa);
            ps.setString(4, correo);
            ps.setString(5, telefono);
            ps.setInt(6, id_cliente);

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
    
    public boolean eliminar(int id_cliente) {

        String sql = "DELETE FROM clientes WHERE id_cliente=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            
            ps.setInt(1, id_cliente);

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
