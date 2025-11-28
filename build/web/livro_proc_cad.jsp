<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Livro"%>
<%@page import="model.DAO.LivroDAO"%>

<% request.setCharacterEncoding("UTF-8"); %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Processando Cadastro de Livro</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    </head>
    <body>
        <div class="container">
            <h2>Resultado do Cadastro de Livros</h2>
            <%
                Livro livro = new Livro();
                
                // 1. Recebe e atribui os valores do formulário
                try {
                    livro.setIsbn( Integer.parseInt(request.getParameter("isbn")));
                    livro.setTitulo( request.getParameter("titulo"));
                    livro.setAutor( request.getParameter("autor"));            
                    livro.setAno(Integer.parseInt(request.getParameter("ano")));
                } catch (NumberFormatException e) {
                    out.println("<p style='color: red; font-weight: 500;'>Erro: O ISBN ou o Ano são inválidos.</p>");
                    // Adiciona um link para voltar
                    out.println("<br><a href='livro_cad.html' class='menu-link'>Tentar Novamente</a>");
                    return; // Interrompe a execução
                }
                
                // 2. Executa a gravação
                LivroDAO dao = new LivroDAO();
                
                if (dao.cadastrar(livro)){
                    out.println("<p style='color: green; font-weight: 500;'>✅ Livro inserido com sucesso!</p>");
                    // Saída formatada
                    out.println("<h3>Detalhes:</h3>");
                    out.println("<p><b>ISBN:</b> " + livro.getIsbn() + "</p>");
                    out.println("<p><b>Título:</b> " + livro.getTitulo() + "</p>");
                    out.println("<p><b>Autor:</b> " + livro.getAutor() + "</p>");
                    out.println("<p><b>Ano:</b> " + livro.getAno() + "</p>");
                } else {
                    out.println("<p style='color: red; font-weight: 500;'>❌ Livro não inserido! Verifique se o ISBN já está em uso.</p>");
                }
            %>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>