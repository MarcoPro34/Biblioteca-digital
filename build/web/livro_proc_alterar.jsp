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
        <title>Resultado da Alteração de Livro</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    </head>
    <body>
        <div class="container">
            <h2>Resultado da Alteração de Livro</h2>
            <%
                Livro livro = new Livro();
                boolean sucesso = false;
                
                try {
                    // 1. Recebe e atribui os valores do formulário
                    livro.setIsbn( Integer.parseInt(request.getParameter("isbn")));
                    livro.setTitulo( request.getParameter("titulo"));
                    livro.setAutor( request.getParameter("autor"));            
                    livro.setAno(Integer.parseInt(request.getParameter("ano")));
                    
                    // 2. Executa a alteração
                    LivroDAO dao = new LivroDAO();
                    sucesso = dao.alterar(livro);
                    
                } catch (NumberFormatException e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro: O ISBN ou o Ano são inválidos ou não foram fornecidos.</p>");
                } catch (Exception e) {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Erro inesperado ao processar a alteração: " + e.getMessage() + "</p>");
                }
                
                // 3. Exibe o resultado com base na correção do DAO
                if (sucesso){
                    out.println("<p style='color: green; font-weight: 500;'>✅ Livro ISBN " + livro.getIsbn() + " alterado com sucesso!</p>");
                    // Saída formatada
                    out.println("<h3>Novos Detalhes:</h3>");
                    out.println("<p><b>Título:</b> " + livro.getTitulo() + "</p>");
                    out.println("<p><b>Autor:</b> " + livro.getAutor() + "</p>");
                    out.println("<p><b>Ano:</b> " + livro.getAno() + "</p>");
                } else {
                    // Se o DAO retornar false (0 linhas afetadas ou erro)
                    out.println("<p style='color: red; font-weight: 500;'>❌ Livro não alterado! O ISBN **" + livro.getIsbn() + "** não foi encontrado no banco de dados.</p>");
                }
            %>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>