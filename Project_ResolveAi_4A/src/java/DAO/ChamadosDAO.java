package DAO;
import MODEL.ContagemChamados;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

public class ChamadosDAO {
    private Connection conn;
    private PreparedStatement stmt;
    private ResultSet rs;
    
    public ChamadosDAO(){
        conn = new Conexao().getConexao();
    }
    
    public ContagemChamados obterContagem(String perfil, Integer idCliente){
        String basesql = "SELECT status, COUNT(*) as total FROM chamados";
        boolean filtrarCliente = "CLIENTE".equalsIgnoreCase(perfil) && idCliente != null;
        
        String sql = filtrarCliente
            ? basesql + "WHERE id_usuario=? GROUP BY status"
            : basesql + "GROUP BY status";
        
        try{
            stmt = conn.prepareStatement(sql);
            if(filtrarCliente){
                stmt.setInt(1, idCliente);
            }
            rs = stmt.executeQuery();
            Map<String,Integer> mapa = new HashMap<>();
            while(rs.next()){
                mapa.put(rs.getString("status"), rs.getInt("total"));
            }
            rs.close();
            stmt.close();
            ContagemChamados c = new ContagemChamados();
            c.setAbertos(mapa.getOrDefault("ABERTO", 0));
            c.setEmAndamento(mapa.getOrDefault("EM_ANDAMENTO", 0));
            c.setResolvidos(mapa.getOrDefault("RESOLVIDOS", 0));
            return c;
            
        }catch(Exception erro){
            throw new RuntimeException("Erro Contagem Chamados: "+ erro.getMessage());
        }
                
                
                
                
                
        
    }
}
