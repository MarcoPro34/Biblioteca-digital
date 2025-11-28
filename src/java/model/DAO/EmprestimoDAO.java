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
import model.Emprestimo;
import model.Livro;
import util.conexao;

public class EmprestimoDAO {
    // SQLs
    private static final String SQL_INSERT_EMPRESTIMO = 
        "INSERT INTO Emprestimo (idLeitor, isbnLivro, dataEmprestimo, dataDevolucaoPrevista) VALUES (?, ?, ?, ?)";
    
    private static final String SQL_SELECT_ISBN_POR_EMPRESTIMO = 
        "SELECT isbnLivro FROM Emprestimo WHERE idEmprestimo = ? AND dataDevolucaoReal IS NULL";
    
    private static final String SQL_UPDATE_DEVOLUCAO = 
        "UPDATE Emprestimo SET dataDevolucaoReal = ? WHERE idEmprestimo = ? AND dataDevolucaoReal IS NULL";

    public void realizarEmprestimo(Emprestimo emprestimo) throws Exception {
        Connection conn = null;
        PreparedStatement pstmtEmprestimo = null;

        // SQLs necessários
        String SQL_INSERT_EMPRESTIMO = 
            "INSERT INTO emprestimo (idLeitor, isbnLivro, dataEmprestimo, dataDevolucaoPrevista) " +
            "VALUES (?, ?, ?, ?)";

        try {
            // 1. Inicia a conexão
            conn = conexao.conectar(); // Usando sua classe 'conexao'

            // 2. Desativa o auto-commit para iniciar a transação
            conn.setAutoCommit(false); 

            // --- PARTE 1: INSERÇÃO NA TABELA EMPRÉSTIMO ---
            pstmtEmprestimo = conn.prepareStatement(SQL_INSERT_EMPRESTIMO);

            pstmtEmprestimo.setInt(1, emprestimo.getIdLeitor());

            int isbnInt = Integer.parseInt(emprestimo.getIsbnLivro()); 
            pstmtEmprestimo.setInt(2, isbnInt);

            pstmtEmprestimo.setDate(3, new java.sql.Date(emprestimo.getDataEmprestimo().getTime()));
            pstmtEmprestimo.setDate(4, new java.sql.Date(emprestimo.getDataDevolucaoPrevista().getTime()));

            pstmtEmprestimo.executeUpdate();

            // --- PARTE 2: ATUALIZAÇÃO DO STATUS DO LIVRO ---
            LivroDAO livroDAO = new LivroDAO();
            // Chama o método do LivroDAO, passando a mesma conexão
            livroDAO.alterarDisponibilidade(conn, emprestimo.getIsbnLivro(), false); // false = INDISPONÍVEL

            // 3. Se tudo deu certo, COMITA a transação
            conn.commit(); 

        } catch (Exception e) {
            // 4. Se algo deu errado, faz ROLLBACK
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException rbex) {
                    System.err.println("Erro durante o rollback: " + rbex.getMessage());
                }
            }
            // Relança a exceção para que o JSP possa capturá-la (ou ela aparecerá no console do Tomcat)
            throw new Exception("Falha na transação de empréstimo. Causa: " + e.getMessage(), e); 

        } finally {
            // 5. Fecha a conexão e restaura o auto-commit
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException closeEx) {
                    System.err.println("Erro ao fechar a conexão: " + closeEx.getMessage());
                }
            }
        }
    }
    public void registrarDevolucao(int idEmprestimo) throws SQLException, Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = conexao.conectar();
            conn.setAutoCommit(false); // INÍCIO DA TRANSAÇÃO
            
            // A) Obter ISBN do Empréstimo (para devolver o livro correto)
            String isbnLivro = null;
            try (PreparedStatement stmtSelect = conn.prepareStatement(SQL_SELECT_ISBN_POR_EMPRESTIMO)) {
                 stmtSelect.setInt(1, idEmprestimo);
                 ResultSet rs = stmtSelect.executeQuery();
                 if (rs.next()) {
                    isbnLivro = rs.getString("isbnLivro");
                } else {
                    throw new Exception("Empréstimo ID " + idEmprestimo + " não encontrado ou já foi devolvido.");
                }
            }
            
            // B) Registrar a Devolução (Atualizar dataDevolucaoReal)
            pstmt = conn.prepareStatement(SQL_UPDATE_DEVOLUCAO);
            // new java.util.Date() é a data de hoje
            pstmt.setDate(1, new java.sql.Date(new java.util.Date().getTime())); 
            pstmt.setInt(2, idEmprestimo);
            
            int linhasAfetadas = pstmt.executeUpdate();
            
            if (linhasAfetadas == 0) {
                 throw new Exception("Erro ao registrar devolução.");
            }

            // C) Atualizar Livro para DISPONÍVEL
            if (isbnLivro != null) {
                LivroDAO livroDAO = new LivroDAO();
                livroDAO.alterarDisponibilidade(conn, isbnLivro, true);
            }

            conn.commit(); // SUCESSO: Confirma as duas operações
            
        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback(); // FALHA: Desfaz todas as operações
            }
            throw new Exception("Erro transacional ao registrar devolução. Detalhe: " + e.getMessage(), e);
        } finally {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close(); 
        }
    }
        public List<Emprestimo> consultarEmprestimosAtivos() throws SQLException, Exception {
        List<Emprestimo> listaEmprestimos = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        // SQL: Seleciona todos os empréstimos onde dataDevolucaoReal é NULL
        String sql = "SELECT * FROM Emprestimo WHERE dataDevolucaoReal IS NULL ORDER BY dataDevolucaoPrevista ASC";

        try {
            conn = conexao.conectar();
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Emprestimo emp = new Emprestimo();
                emp.setIdEmprestimo(rs.getInt("idEmprestimo"));
                emp.setIdLeitor(rs.getInt("idLeitor"));
                emp.setIsbnLivro(rs.getString("isbnLivro"));
                emp.setDataEmprestimo(rs.getDate("dataEmprestimo"));
                emp.setDataDevolucaoPrevista(rs.getDate("dataDevolucaoPrevista"));
                emp.setDataDevolucaoReal(rs.getDate("dataDevolucaoReal")); 

                listaEmprestimos.add(emp);
            }
        } catch (SQLException e) {
            throw new Exception("Erro ao consultar empréstimos ativos na base de dados: " + e.getMessage(), e);
        } finally {
            // Fechar recursos
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close(); 
        }
        return listaEmprestimos;
    }
}