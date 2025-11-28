<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->

<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Emprestimo"%> 
<%@page import="model.DAO.EmprestimoDAO"%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // 1. Receber Parâmetros (dados do formulário)
    String idLeitorStr = request.getParameter("idLeitor");
    String isbnLivro = request.getParameter("isbnLivro"); // Recebido como String
    
    String mensagem = "";
    
    if (idLeitorStr != null && !idLeitorStr.isEmpty() && isbnLivro != null && !isbnLivro.isEmpty()) {
        
        EmprestimoDAO dao = new EmprestimoDAO();
        
        try {
            int idLeitor = Integer.parseInt(idLeitorStr);
          
            // 2. Criar e configurar o objeto Emprestimo
            Date hoje = new Date();
            // Data de Devolução Prevista (7 dias)
            Date devolucaoPrevista = new Date(hoje.getTime() + (7 * 24 * 60 * 60 * 1000)); 
            
            Emprestimo emprestimo = new Emprestimo();
            emprestimo.setIdLeitor(idLeitor);
            emprestimo.setIsbnLivro(isbnLivro); // Passa como String (será convertido para INT no DAO)
            emprestimo.setDataEmprestimo(hoje);
            emprestimo.setDataDevolucaoPrevista(devolucaoPrevista);
            
            // 3. Executar a transação no DAO (aqui ocorre a inserção e a mudança de status do livro)
            dao.realizarEmprestimo(emprestimo);
            
            // 4. Mensagem de Sucesso REAL
            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
            mensagem = "✅ Empréstimo Realizado com Sucesso! Leitor ID: " + idLeitor + 
                       ", Livro ISBN: " + isbnLivro + ". Data Prevista de Devolução: " + sdf.format(devolucaoPrevista);
            
        } catch (NumberFormatException e) {
            mensagem = "❌ ERRO: O ID do Leitor (" + idLeitorStr + ") ou o ISBN (" + isbnLivro + ") não são números válidos.";
        } catch (Exception e) {
            // Este bloco trata erros reais do DAO (ex: livro indisponível, leitor não existe, erro de SQL, Rollback)
            mensagem = "❌ ERRO na Transação: " + e.getMessage() + ". O Rollback foi executado. Verifique o console do servidor.";
        }
    } else {
        mensagem = "❌ ERRO: Por favor, preencha todos os campos.";
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Resultado da Transação</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <div class="container">
            <h2>Resultado da Transação</h2>
            <p style="font-weight: bold;"><%= mensagem %></p>
            
            <br><a href="emprestimo_cad.html" class="menu-link">Novo Empréstimo</a>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>