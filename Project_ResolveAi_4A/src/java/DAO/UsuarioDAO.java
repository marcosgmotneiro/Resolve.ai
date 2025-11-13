package DAO;
import MODEL.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;
import java.sql.ResultSet;
import java.sql.*;

public class UsuarioDAO {
    private Connection conn;
    private PreparedStatement stmt;
    private ResultSet rs;
    
    public UsuarioDAO(){
        conn = new Conexao().getConexao();
    }
    
    //Inserir Usuários
    public void inserir(Usuario u){
        String sql = "INSERT INTO usuarios(nome,email,senha,perfil,"+
                "ativo) VALUES (?,?,?,?,?)";
        try{
           stmt = conn.prepareStatement(sql);
           stmt.setString(1, u.getNome());
           stmt.setString(2, u.getEmail());
           stmt.setString(3, u.getSenha());
           stmt.setString(4, u.getPerfil());
           stmt.setBoolean(5, u.isAtivo());
           stmt.execute();
           stmt.close();           
        }catch(Exception erro){
            throw new RuntimeException("Erro Inserir Usuario: "+erro);
        }
        
    }
    
    //Listar Todos Usuários
    public List<Usuario> listarTodos(){
        String sql = "SELECT id_usuario, nome, email, perfil, ativo "+
                "FROM usuarios ORDER BY nome";
        try{
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            List<Usuario> lista = new ArrayList<>();
            while(rs.next()){
               lista.add(mapRow(rs));
            }
            rs.close();
            stmt.close();
            return lista;
        }catch(Exception erro){
            throw new RuntimeException("Erro - listar todos: "+erro.getMessage());
        }
    }
    //Listar por nome
    public List<Usuario> listarPorNome(String pesquisar){
        String sql = "SELECT id_usuario, nome, email, perfil, ativo "+
                "FROM usuarios WHERE nome like ? ORDER BY nome";
        try{
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, "%"+pesquisar+"%");
            rs = stmt.executeQuery();
            List<Usuario> lista = new ArrayList<>();
            while(rs.next()){
               lista.add(mapRow(rs));
            }
            rs.close();
            stmt.close();
            return lista;
        }catch(Exception erro){
            throw new RuntimeException("Erro - listar todos: "+erro.getMessage());
        }
    }
    
    public Usuario buscarPorId(int id){
        String sql = "SELECT id_usuario, nome, email, perfil, ativo "+
                "FROM usuarios WHERE id_usuario=?";
        try{
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, id);
            rs = stmt.executeQuery();
            Usuario u = null;
            if(rs.next()){
                u = mapRow(rs);
            }
            rs.close();
            stmt.close();
            return u;
        }catch(Exception erro){
            throw new RuntimeException("Erro - Buscar por ID: "+erro.getMessage());
        }
    }
    //Atualização
    public void atualizar(Usuario u){
        String sql = "UPDATE usuarios SET nome=?, email=?, perfil=?, ativo=? WHERE id_usuario = ?";
        try{
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, u.getNome());
            stmt.setString(2, u.getEmail());
            stmt.setString(3, u.getPerfil());
            stmt.setBoolean(4, u.isAtivo());
            stmt.setInt(5, u.getId_usuario());
            stmt.execute();
            stmt.close();            
        }catch(Exception erro){
            throw new RuntimeException("Erro - Atualizar: "+erro.getMessage());
        }
    }
    
    //validação
    public Usuario buscarPorEmailParaLogin(String email){
        String sql = "SELECT id_usuario, nome, email, senha, perfil, ativo "+
                "FROM usuarios WHERE email=?";
        try{
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            rs = stmt.executeQuery();
            Usuario u = null;
            if(rs.next()){
                u = new Usuario();
                u.setId_usuario(rs.getInt("id_usuario"));
                u.setNome(rs.getString("nome"));
                u.setEmail(rs.getString("email"));
                u.setSenha(rs.getString("senha"));
                u.setPerfil(rs.getString("perfil"));
                u.setAtivo(rs.getBoolean("ativo"));                
            }
            rs.close();
            stmt.close();
            return u;
        }catch(Exception erro){
            throw new RuntimeException("Erro ao logar: "+erro.getMessage());
        }
    }
    
    private Usuario mapRow(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setId_usuario(rs.getInt("id_usuario"));
        u.setNome(rs.getString("nome"));
        u.setEmail(rs.getString("email"));
        u.setPerfil(rs.getString("perfil"));
        u.setAtivo(rs.getBoolean("ativo"));
        return u;
    }
    
    public boolean emailExiste(String email){
        String sql = "SELECT 1 FROM usuarios WHERE email = ?";
        try{
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            rs = stmt.executeQuery();
            boolean existe = rs.next();
            rs.close();
            stmt.close();
            return existe;
            
        }catch(Exception erro){
            throw new RuntimeException("Erro - Email Existe: "+erro.getMessage());
        }
    }
    
    public boolean emailExisteOutro(String email, int id_usuario){
        String sql = "SELECT 1 FROM usuarios WHERE email = ? AND id_usuario<>?";
        try{
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            stmt.setInt(2, id_usuario);
            rs = stmt.executeQuery();
            boolean existe = rs.next();
            rs.close();
            stmt.close();
            return existe;
            
        }catch(Exception erro){
            throw new RuntimeException("Erro - Email duplicado em outro usuário: "+erro.getMessage());
        }
    }
}
