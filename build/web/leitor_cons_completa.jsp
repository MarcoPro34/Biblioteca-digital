<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->


<%@page import="java.util.List"%>
<%@page import="model.Leitor"%>
<%@page import="model.DAO.LeitorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Consulta de Leitores</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/> 
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
        
        <style>
            .result-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
                box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            }
            .result-table th, .result-table td {
                padding: 12px 15px;
                text-align: left;
                border-bottom: 1px solid #dadce0;
                font-size: 14px;
            }
            .result-table th {
                background-color: #f1f3f4;
                color: #5f6368;
                font-weight: 500;
            }
            .result-table tr:hover {
                background-color: #f8f9fa;
            }
            .search-bar {
                display: flex;
                gap: 10px;
                margin-bottom: 20px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Consulta Geral de Leitores</h2>
            
            <form method="get" action="leitor_cons_completa.jsp">
                <div class="search-bar">
                    <input type="text" name="filtro" placeholder="Pesquisar por Nome, E-mail ou ID..." 
                           value="<%= request.getParameter("filtro") != null ? request.getParameter("filtro") : "" %>"
                           style="flex-grow: 1; margin-bottom: 0;">
                    <button type="submit" class="submit-btn">Pesquisar</button>
                    <% if (request.getParameter("filtro") != null && !request.getParameter("filtro").isEmpty()) { %>
                        <a href="leitor_cons_completa.jsp" class="reset-btn" style="text-decoration: none;">Limpar</a>
                    <% } %>
                </div>
            </form>
            
            <%
                // 1. Recebe o termo de filtro
                String filtro = request.getParameter("filtro");
                
                // 2. Executa a consulta
                LeitorDAO dao = new LeitorDAO();
                List<Leitor> listaLeitores = dao.consultar_geral(filtro);
                
                if (listaLeitores.isEmpty() && (filtro == null || filtro.isEmpty())) {
                    out.println("<p>Nenhum leitor cadastrado na base de dados.</p>");
                } else if (listaLeitores.isEmpty() && filtro != null && !filtro.isEmpty()) {
                    out.println("<p>Nenhum leitor encontrado para o filtro: <b>" + filtro + "</b></p>");
                } else {
                    // 3. Exibe os resultados na tabela
            %>
                    <table class="result-table">
                        <tr>                        
                            <th>ID</th>
                            <th>Nome</th>
                            <th>E-mail</th>                                              
                        </tr>                 
            <%
                        for(Leitor leitor : listaLeitores) { 
            %>
                            <tr>                        
                                <td><%= leitor.getId() %></td>
                                <td><%= leitor.getNome() %></td>
                                <td><%= leitor.getEmail() %></td>                                                                                    
                            </tr>                        
            <%
                        }
            %>
                    </table>
            <%
                }
            %>
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>