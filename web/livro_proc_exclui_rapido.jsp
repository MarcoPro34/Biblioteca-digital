<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Livro"%>
<%@page import="model.DAO.LivroDAO"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Resultado da Exclusão Rápida de Livro</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    </head>
    <body>
        <div class="container">
            <h2>Resultado da Exclusão de Livro</h2>
            <%
                int isbnLivro = 0;
                boolean sucesso = false;
                
                try {
                    // 1. Recebe o ISBN do parâmetro
                    String isbnParam = request.getParameter("isbn");
                    if (isbnParam == null || isbnParam.isEmpty()) {
                        throw new NumberFormatException("ISBN não fornecido.");
                    }
                    isbnLivro = Integer.parseInt(isbnParam);
                    
                    Livro livro = new Livro();
                    livro.setIsbn(isbnLivro);
                    
                    // 2. Executa a exclusão (O DAO deve verificar se o registro existe)
                    LivroDAO dao = new LivroDAO();
                    sucesso = dao.excluir(livro);
                    
                } catch (NumberFormatException e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro: O ISBN fornecido é inválido ou não foi encontrado.</p>");
                } catch (Exception e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro inesperado ao processar a exclusão: " + e.getMessage() + "</p>");
                }
                
                // 3. Exibe o resultado com a mensagem correta
                if (sucesso){
                    out.println("<p style='color: green; font-weight: 500;'>✅ Livro com ISBN " + isbnLivro + " excluído com sucesso!</p>");
                } else {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Livro não excluído! O ISBN **" + isbnLivro + "** não foi encontrado no banco de dados.</p>");
                }
            %>
            <br><a href="livro_excluir_listagem.jsp" class="menu-link">Voltar para a Listagem de Exclusão</a>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>