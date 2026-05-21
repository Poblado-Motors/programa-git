/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package datos;

import java.sql.Connection;
import java.sql.PreparedStatement;


public class Inventario {
    Conexion cn = new Conexion();

    Connection con;

    PreparedStatement ps;

    public boolean guardar(String codigo, String producto, String categoria, String stock, String stock_mini, String precio) {

        String sql = "INSERT INTO inventario(codigo,producto,categoria,stock,stock_mini,precio) VALUES(?,?,?,?,?,?)";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, codigo);
            ps.setString(2, producto);
            ps.setString(3, categoria);
            ps.setString(4, stock);
            ps.setString(5, stock_mini);
            ps.setString(6, precio);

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
    
    
    public boolean editar(String codigo, String producto, String categoria, String stock, String stock_mini, String precio) {

        String sql = "UPDATE inventario SET producto=?,categoria=?,stock=?,stock_mini=?,precio=? WHERE codigo=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            ps.setString(1, producto);
            ps.setString(2, categoria);
            ps.setString(3, stock);
            ps.setString(4, stock_mini);
            ps.setString(5, precio);
            ps.setString(6, codigo);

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
    
    public boolean eliminar(String codigo) {

        String sql = "DELETE FROM inventario WHERE codigo=?";

        try {

            con = cn.conectar();

            ps = con.prepareStatement(sql);

            
            ps.setString(1, codigo);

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
