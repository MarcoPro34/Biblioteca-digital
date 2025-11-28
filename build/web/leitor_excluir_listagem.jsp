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
        <title>Excluir Leitores (Listagem)</title>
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
            /* Estilo para o ícone de lixeira (para parecer um botão) */
            .delete-btn {
                background: none;
                border: none;
                color: #dc3545; /* Vermelho padrão para exclusão */
                cursor: pointer;
                font-size: 18px; 
                padding: 0;
                margin: 0;
                transition: color 0.2s;
            }
            .delete-btn:hover {
                color: #c82333;
            }
            /* Alinhamento da coluna de ação */
            .action-col {
                width: 50px;
                text-align: center !important;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Excluir Leitores (Ação Rápida)</h2>
            
            <%
                // Exibe mensagens de status (sucesso/erro) do processador
                String status = request.getParameter("status");
                if (status != null) {
                    if (status.startsWith("sucesso")) {
                        String id = status.substring(status.lastIndexOf("=") + 1);
                        out.println("<p style='color: green; font-weight: 500;'>✅ Leitor ID " + id + " excluído com sucesso!</p>");
                    } else if (status.startsWith("erro")) {
                        String id = status.substring(status.lastIndexOf("=") + 1);
                        out.println("<p style='color: red; font-weight: 500;'>❌ Erro ao excluir o Leitor ID " + id + ". Verifique se ele ainda existe ou se há dependências.</p>");
                    }
                }
            %>
            
            <form method="get" action="leitor_excluir_listagem.jsp">
                <div class="search-bar">
                    <input type="text" name="filtro" placeholder="Filtrar por Nome, E-mail ou ID..." 
                           value="<%= request.getParameter("filtro") != null ? request.getParameter("filtro") : "" %>"
                           style="flex-grow: 1; margin-bottom: 0;">
                    <button type="submit" class="submit-btn">Pesquisar</button>
                    <% if (request.getParameter("filtro") != null && !request.getParameter("filtro").isEmpty()) { %>
                        <a href="leitor_excluir_listagem.jsp" class="reset-btn" style="text-decoration: none;">Limpar</a>
                    <% } %>
                </div>
            </form>
            
            <%
                // 1. Recebe o termo de filtro
                String filtro = request.getParameter("filtro");
                
                // 2. Executa a consulta (reutilizando o consultar_geral do leitor)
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
                            <th class="action-col">Ação</th>
                        </tr>                 
            <%
                        for(Leitor leitor : listaLeitores) { 
            %>
                            <tr>                        
                                <td><%= leitor.getId() %></td>
                                <td><%= leitor.getNome() %></td>
                                <td><%= leitor.getEmail() %></td>                                 
                                <td class="action-col">
                                    <button class="delete-btn" 
                                            onclick="if(confirm('Tem certeza que deseja excluir o Leitor: <%= leitor.getNome() %> \n\
                                                (ID: <%= leitor.getId() %>)?')) { window.location.href = 'leitor_proc_exclui_rapido.jsp?id=<%= leitor.getId() %>'; }">
                                        &#128465; </button>
                                </td>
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