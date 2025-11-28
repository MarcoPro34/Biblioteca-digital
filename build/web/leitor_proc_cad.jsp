<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Leitor"%>
<%@page import="model.DAO.LeitorDAO"%>
<%@page import="java.sql.SQLException"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Resultado do Cadastro de Leitor</title>
        
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    </head>
    <body>
        
        <% request.setCharacterEncoding("UTF-8"); %>
        
        <div class="container">
            <h2>Resultado do Cadastro de Leitor</h2>
            <%
                Leitor leitor = new Leitor();
                boolean sucesso = false;
                
                try {
                    // 1. Recebe parâmetros, incluindo o ID digitado pelo usuário
                    String idParam = request.getParameter("id");
                    String nome = request.getParameter("nome");
                    String email = request.getParameter("email");
                    
                    if (idParam == null || idParam.isEmpty() || nome == null || nome.isEmpty() || email == null || email.isEmpty()) {
                        throw new IllegalArgumentException("Todos os campos (ID, Nome e E-mail) devem ser preenchidos.");
                    }
                    
                    leitor.setId(Integer.parseInt(idParam));
                    leitor.setNome(nome);
                    leitor.setEmail(email);
                    
                    // 2. Executa o cadastro
                    LeitorDAO dao = new LeitorDAO();
                    sucesso = dao.cadastrar(leitor);
                    
                } catch (NumberFormatException e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro de Formato: O campo ID deve ser um número inteiro válido.</p>");
                } catch (IllegalArgumentException e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro de Validação: " + e.getMessage() + "</p>");
                } catch (Exception e) {
                    
                    if (e instanceof java.sql.SQLException) {
                        // Trata erro de violação de chave primária (ID já existe)
                        out.println("<p style='color: red; font-weight: 500;'>❌ Erro de Cadastro no Banco de Dados. O ID fornecido já pode estar em uso. Detalhes: " + e.getMessage() + "</p>");
                    } else {
                        out.println("<p style='color: red; font-weight: 500;'>❌ Erro inesperado ao processar o cadastro: " + e.getMessage() + "</p>");
                    }
                }
                
                // 3. Exibe o resultado
                if (sucesso){
                    out.println("<p style='color: green; font-weight: 500;'>✅ Leitor '" + leitor.getNome() + "' (ID: " + leitor.getId() + ") cadastrado com sucesso!</p>");
                    out.println("<h3>Detalhes:</h3>");
                    out.println("<p><b>E-mail:</b> " + leitor.getEmail() + "</p>");
                } else {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Ocorreu um erro ao tentar cadastrar o leitor (Verifique se o ID já existe).</p>");
                }
            %>
            <br><a href="leitor_cad.html" class="menu-link">Cadastrar Novo Leitor</a>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>