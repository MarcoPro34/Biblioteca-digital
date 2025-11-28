<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->

<%@page import="model.DAO.EmprestimoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String idEmprestimoStr = request.getParameter("idEmprestimo");
    int idEmprestimo = 0;
    String mensagem = "";
    
    if (idEmprestimoStr != null && !idEmprestimoStr.isEmpty()) {
        try {
            idEmprestimo = Integer.parseInt(idEmprestimoStr);
            
            // 1. Chamar a Lógica Transacional no DAO
            EmprestimoDAO dao = new EmprestimoDAO();
            dao.registrarDevolucao(idEmprestimo);
            
            mensagem = "✅ Devolução registrada com sucesso para o Empréstimo ID " + idEmprestimo + "! O livro já está disponível no acervo.";
            
        } catch (NumberFormatException e) {
            mensagem = "❌ ERRO: O ID do empréstimo é inválido.";
        } catch (Exception e) {
            // Captura erros transacionais (ex: empréstimo já devolvido, erro de DB, Rollback)
            mensagem = "❌ ERRO ao registrar a devolução: " + e.getMessage();
        }
    } else {
        mensagem = "❌ ERRO: ID do empréstimo não fornecido.";
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Resultado da Devolução</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <div class="container">
            <h2>Resultado da Devolução</h2>
            <p style="font-weight: bold;"><%= mensagem %></p>
            
            <br><a href="emprestimo_devolucao_listagem.jsp" class="menu-link">Voltar para a Lista de Empréstimos</a>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>