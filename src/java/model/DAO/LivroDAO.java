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
import model.Livro;
import util.conexao;

public class LivroDAO {   
    // Método para Cadastrar
    public boolean cadastrar(Livro livro) throws SQLException {
        Connection con = conexao.conectar();
        String sql = "INSERT INTO livros (isbn, titulo, autor, ano) VALUES (?, ?, ?, ?)";     
        try {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setInt(1, livro.getIsbn());
            stmt.setString(2, livro.getTitulo());
            stmt.setString(3, livro.getAutor());
            stmt.setInt(4, livro.getAno());          
            stmt.execute();
            stmt.close();
            con.close();
            return true;       
        } catch (SQLException e) {
            System.out.println("Erro no cadastro: " + e.getMessage());
            return false;
        }
    }
    
    // Método para consultar por múltiplos parâmetros
    public List<Livro> consultar_geral(String filtro) throws SQLException {
        List<Livro> lista = new ArrayList<>();
        Connection con = conexao.conectar();
        String sql = "SELECT * FROM livros ";
        if (filtro != null && !filtro.isEmpty()) {
            // A busca será por TÍTULO, AUTOR, ISBN ou ANO que CONTENHAM o termo do filtro.
            // O CAST(coluna AS CHAR) é usado para garantir que campos numéricos (ISBN, Ano)
            // possam ser pesquisados usando LIKE.
            sql += "WHERE titulo LIKE ? OR autor LIKE ? OR CAST(isbn AS CHAR) LIKE ? OR CAST(ano AS CHAR) LIKE ? ";
        }
        sql += "ORDER BY titulo";
        try {
            PreparedStatement stmt = con.prepareStatement(sql);
            if (filtro != null && !filtro.isEmpty()) {
                // Define o filtro para TÍTULO, AUTOR, ISBN e ANO
                // O mesmo valor de filtro é aplicado a todas as 4 colunas
                String termoBusca = "%" + filtro + "%";
                stmt.setString(1, termoBusca); // Título
                stmt.setString(2, termoBusca); // Autor
                stmt.setString(3, termoBusca); // ISBN (ID)
                stmt.setString(4, termoBusca); // Ano
            }
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Livro livro = new Livro();
                livro.setIsbn(rs.getInt("isbn"));
                livro.setTitulo(rs.getString("titulo"));
                livro.setAutor(rs.getString("autor"));
                livro.setAno(rs.getInt("ano"));
                lista.add(livro);
            }
            rs.close();
            stmt.close();
            con.close();
        } catch (SQLException e) {
            System.out.println("Erro na consulta geral de livro (ISBN/Ano): " + e.getMessage());
            return new ArrayList<>(); 
        }
        return lista;
    }
    
    // Método para Excluir
    public boolean excluir(Livro livro) throws SQLException {
            Connection con = conexao.conectar();
            String sql = "DELETE FROM livros WHERE isbn = ?";
            try {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setInt(1, livro.getIsbn());
            // Execute a exclusão e pegue o número de linhas afetadas
            int linhasAfetadas = stmt.executeUpdate(); 
            stmt.close();
            con.close();
            // Retorna true se pelo menos uma linha foi afetada (excluída)
            return linhasAfetadas > 0; 
        } catch (SQLException e) {
            System.out.println("Erro ao excluir livro: " + e.getMessage());
            return false;
        }
    }
    
    // Método para Alterar
    public boolean alterar(Livro livro) throws SQLException {
        Connection con = conexao.conectar();
        String sql = "UPDATE livros SET titulo=?, autor=?, ano=? WHERE isbn=?";
        try {
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, livro.getTitulo());
            stmt.setString(2, livro.getAutor());
            stmt.setInt(3, livro.getAno());
            // O ISBN é usado na cláusula WHERE para identificar qual alterar
            stmt.setInt(4, livro.getIsbn());        
            int rowsAffected = stmt.executeUpdate();            
            stmt.close();
            con.close();          
            // Retorna true APENAS se pelo menos uma linha foi alterada (rowsAffected > 0)
            return rowsAffected > 0;     
        } catch (SQLException e) {
            System.out.println("Erro ao alterar livro: " + e.getMessage());
            return false;
        }
        
        
    }
    // Dentro de LivroDAO.java
    public void alterarDisponibilidade(Connection conn, String isbn, boolean disponivel) throws SQLException {
        String sql = "UPDATE livros SET disponivel = ? WHERE isbn = ?";

        // Usa a mesma conexão da transação
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {

            // 1. Disponibilidade (BOOLEAN/TINYINT)
            pstmt.setBoolean(1, disponivel); 

            // 2. ISBN (INT)
            int isbnInt = Integer.parseInt(isbn); // CONVERSÃO CRÍTICA
            pstmt.setInt(2, isbnInt);

            int linhasAfetadas = pstmt.executeUpdate();

            if (linhasAfetadas == 0) {
                // Se o livro não foi encontrado para atualização, força o rollback
                throw new SQLException("Livro não existe ou já está no estado de disponibilidade desejado. Rollback.");
            }
        }
    }
}