package DAO;
import java.sql.Connection;
import java.sql.DriverManager;

public class Conexao {
    public Connection getConexao(){
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/resolve_ai4a","root","Senai@2025");
        }catch(Exception erro){
            throw new RuntimeException("Erro Conexao: "+erro);
        }
    }
}
