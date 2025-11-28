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
        <title>Resultado da Exclusão Rápida</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    </head>
    <body>
        <div class="container">
            <h2>Resultado da Exclusão de Leitor</h2>
            <%
                int idLeitor = 0;
                boolean sucesso = false;
                
                try {
                    // 1. Recebe o ID do parâmetro
                    String idParam = request.getParameter("id");
                    if (idParam == null || idParam.isEmpty()) {
                        // Lança exceção se o ID não vier no parâmetro
                        throw new NumberFormatException("ID não fornecido.");
                    }
                    idLeitor = Integer.parseInt(idParam);
                    
                    Leitor leitor = new Leitor();
                    leitor.setId(idLeitor);
                    
                    // 2. Executa a exclusão (DAO deve retornar true apenas se rowsAffected > 0)
                    LeitorDAO dao = new LeitorDAO();
                    sucesso = dao.excluir(leitor);
                    
                } catch (NumberFormatException e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro: O ID fornecido é inválido ou não foi encontrado.</p>");
                } catch (Exception e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro inesperado ao processar a exclusão: " + e.getMessage() + "</p>");
                }
                
                // 3. Exibe o resultado
                if (sucesso){
                    out.println("<p style='color: green; font-weight: 500;'>✅ Leitor com ID " + idLeitor + " excluído com sucesso!</p>");
                } else {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Leitor não excluído! O ID **" + idLeitor + "** não foi encontrado no banco de dados.</p>");
                }
            %>
            <br><a href="leitor_excluir_listagem.jsp" class="menu-link">Voltar para a Listagem de Exclusão</a>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>