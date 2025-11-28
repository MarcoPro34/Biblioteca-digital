//Autores:
//Milene Miuki Kawamura RGM11241202512
//Marco Gregório Santos Camargo RGM11231103560
//Samuel Henrique Barbosa Pereira RGM11241103594

package model.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Leitor;
import util.conexao;

public class LeitorDAO {    
    // Método para Cadastrar
    public boolean cadastrar(Leitor leitor) throws SQLException {
        Connection con = conexao.conectar();
        String sql = "INSERT INTO leitores (id, nome, email) VALUES (?, ?, ?)";        
        try {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setInt(1, leitor.getId());
            stmt.setString(2, leitor.getNome());
            stmt.setString(3, leitor.getEmail());
            stmt.execute();
            stmt.close();
            con.close();
            return true;           
        } catch (SQLException e) {
            System.out.println("Erro no cadastro de leitor: " + e.getMessage());
            return false;
        }
    }
    
    // Método para consultar por múltiplos parâmetros
    public List<Leitor> consultar_geral(String filtro) throws SQLException {
        List<Leitor> lista = new ArrayList<>();
        Connection con = conexao.conectar();

        String sql = "SELECT * FROM leitores ";

        if (filtro != null && !filtro.isEmpty()) {
            // A busca será por NOME, EMAIL ou ID (convertido para texto)
            sql += "WHERE nome LIKE ? OR email LIKE ? OR CAST(id AS CHAR) LIKE ? ";
        }
        sql += "ORDER BY nome";

        try {
            PreparedStatement stmt = con.prepareStatement(sql);

            if (filtro != null && !filtro.isEmpty()) {
                // O mesmo valor de filtro é aplicado a todas as 3 colunas
                String termoBusca = "%" + filtro + "%";
                stmt.setString(1, termoBusca); // Nome
                stmt.setString(2, termoBusca); // E-mail
                stmt.setString(3, termoBusca); // ID (Identificador)
            }

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Leitor leitor = new Leitor();
                leitor.setId(rs.getInt("id"));
                leitor.setNome(rs.getString("nome"));
                leitor.setEmail(rs.getString("email"));
                lista.add(leitor);
            }
            rs.close();
            stmt.close();
            con.close();
        } catch (SQLException e) {
            System.out.println("Erro na consulta geral de leitor: " + e.getMessage());
            return new ArrayList<>(); 
        }
        return lista;
    }

    // Método para Excluir
    public boolean excluir(Leitor leitor) throws SQLException {
        Connection con = conexao.conectar();
        String sql = "DELETE FROM leitores WHERE id = ?";
        try {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setInt(1, leitor.getId());
            // Execute a exclusão e pegue o número de linhas afetadas
            int linhasAfetadas = stmt.executeUpdate(); 
            stmt.close();
            con.close();
            // Retorna true se pelo menos uma linha foi afetada (excluída)
            return linhasAfetadas > 0; 
        } catch (SQLException e) {
            System.out.println("Erro ao excluir leitor: " + e.getMessage());
            return false;
        }
    }
    
    // Método para Alterar
    public boolean alterar(Leitor leitor) throws SQLException {
        Connection con = conexao.conectar();
        String sql = "UPDATE leitores SET nome=?, email=? WHERE id=?";
        try {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, leitor.getNome());
            stmt.setString(2, leitor.getEmail());
            // O ID é usado no WHERE
            stmt.setInt(3, leitor.getId());
            int rowsAffected = stmt.executeUpdate(); 
            stmt.close();
            con.close();
            // Retorna true APENAS se alguma linha foi alterada (rowsAffected > 0)
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("Erro ao alterar leitor: " + e.getMessage());
            return false;
        }
    }
}