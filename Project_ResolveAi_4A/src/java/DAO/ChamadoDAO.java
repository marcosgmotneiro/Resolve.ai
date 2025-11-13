/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package DAO;
import MODEL.Chamado;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ChamadoDAO {
    private Connection conn;

    public ChamadoDAO() {
        conn = new Conexao().getConexao();
    }

    // Inserir novo chamado
    public void inserir(Chamado c) {
        String sql = "INSERT INTO chamados(usuario_id, titulo, descricao, tipo, prioridade, status, data_abertura) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement pst = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pst.setInt(1, c.getUsuarioId());
            pst.setString(2, c.getTitulo());
            pst.setString(3, c.getDescricao());
            pst.setString(4, c.getTipo());
            pst.setString(5, c.getPrioridade());
            pst.setString(6, c.getStatus());
            pst.setString(7, c.getDataAbertura());
            pst.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException("Erro ao inserir chamado: " + e.getMessage());
        }
    }

    // Listar todos os chamados
    public List<Chamado> listarTodos() {
        List<Chamado> lista = new ArrayList<>();
        String sql = "SELECT * FROM chamados ORDER BY data_abertura DESC";
        try (PreparedStatement pst = conn.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            while (rs.next()) {
                Chamado c = new Chamado();
                c.setId(rs.getInt("id"));
                c.setUsuarioId(rs.getInt("usuario_id"));
                c.setTitulo(rs.getString("titulo"));
                c.setDescricao(rs.getString("descricao"));
                c.setTipo(rs.getString("tipo"));
                c.setPrioridade(rs.getString("prioridade"));
                c.setStatus(rs.getString("status"));
                c.setDataAbertura(rs.getString("data_abertura"));
                lista.add(c);
            }
        } catch (Exception e) {
            throw new RuntimeException("Erro ao listar chamados: " + e.getMessage());
        }
        return lista;
    }
}

