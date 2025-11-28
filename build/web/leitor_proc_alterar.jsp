<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Leitor"%>
<%@page import="model.DAO.LeitorDAO"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Resultado da Alteração</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    </head>
    <body>
        <div class="container">
            <h2>Resultado da Alteração de Leitor</h2>
            <%
                Leitor leitor = new Leitor();
                boolean sucesso = false;
                
                // 1. Recebe e atribui os valores do formulário (com tratamento de erro)
                try {
                    leitor.setId( Integer.parseInt(request.getParameter("id")));
                    leitor.setNome( request.getParameter("nome"));
                    leitor.setEmail( request.getParameter("email"));
                    
                    // 2. Executa a alteração
                    LeitorDAO dao = new LeitorDAO();
                    sucesso = dao.alterar(leitor);
                    
                } catch (NumberFormatException e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro: O ID do leitor é inválido ou não foi fornecido.</p>");
                } catch (Exception e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro inesperado ao processar a alteração: " + e.getMessage() + "</p>");
                }
                
                // 3. Exibe o resultado com base na correção do DAO
                if (sucesso){
                    out.println("<p style='color: green; font-weight: 500;'>✅ Leitor com ID " + leitor.getId() + " alterado com sucesso!</p>");
                    // Saída formatada
                    out.println("<h3>Novos Detalhes:</h3>");
                    out.println("<p><b>Nome:</b> " + leitor.getNome() + "</p>");
                    out.println("<p><b>E-mail:</b> " + leitor.getEmail() + "</p>");
                } else {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Leitor não alterado! O ID **" + leitor.getId() + "** não foi encontrado no banco de dados.</p>");
                }
            %>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>