//Autores:
//Milene Miuki Kawamura RGM11241202512
//Marco Gregório Santos Camargo RGM11231103560
//Samuel Henrique Barbosa Pereira RGM11241103594

package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class conexao {
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver"; 
    private static final String URL = "jdbc:mysql://localhost:3306/bibliotecadb?useTimezone=true&serverTimezone=UTC"; 
    private static final String USUARIO = "root"; 
    private static final String SENHA = ""; 

    public static Connection conectar() throws SQLException {
        try {
            // 1. Carrega o Driver na memória
            Class.forName(DRIVER);        
            // 2. Tenta estabelecer a conexão e a retorna
            return DriverManager.getConnection(URL, USUARIO, SENHA);
            
        } catch (ClassNotFoundException e) {
            System.err.println("Erro: Driver JDBC não encontrado. Verifique suas bibliotecas.");
            throw new SQLException("Driver JDBC não encontrado: " + e.getMessage());
        } catch (SQLException e) {
            // Erros de autenticação, URL incorreta ou servidor offline
            System.err.println("Erro ao conectar ao banco de dados. Verifique a URL, usuário e senha.");
            throw e;
        }
    }  
    public static void fecharConexao(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                System.err.println("Erro ao fechar a conexão: " + e.getMessage());
            }
        }
    }
}