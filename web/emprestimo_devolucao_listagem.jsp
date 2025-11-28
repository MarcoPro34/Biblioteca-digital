<!-- Autores:
Milene Miuki Kawamura RGM11241202512
Marco Gregório Santos Camargo RGM11231103560
Samuel Henrique Barbosa Pereira RGM11241103594-->

<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="model.Emprestimo"%>
<%@page import="model.DAO.EmprestimoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Empréstimos Ativos | Devolução</title>
        <link href="style_geral/geral.css" rel="stylesheet" type="text/css"/> 
        <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
        
        <style>
            /* Estilos específicos para a tabela de resultados */
            .result-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
                box-shadow: 0 1px 3px rgba(0,0,0,0.1);
                text-align: left;
            }
            .result-table th, .result-table td {
                padding: 12px 15px;
                border-bottom: 1px solid #dadce0;
                font-size: 14px;
            }
            .result-table th {
                background-color: #f1f3f4;
                color: #5f6368;
                font-weight: bold;
            }
            .action-col {
                text-align: center;
                width: 120px;
            }
            .dev-btn {
                background-color: #ffc107; /* Amarelo (zoom hover) */
                color: #333;
                border: none;
                padding: 8px 15px;
                border-radius: 5px;
                cursor: pointer;
                font-weight: bold;
                transition: background-color 0.3s ease, transform 0.3s ease;
            }
            .dev-btn:hover {
                background-color: #ff9800;
                transform: scale(1.05); 
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Empréstimos Ativos Pendentes de Devolução</h2>
            
            <%
                List<Emprestimo> listaEmprestimos = null;
                String mensagemErro = null;
                SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");

                try {
                    EmprestimoDAO dao = new EmprestimoDAO();
                    // IMPORTANTE: Assumindo que você terá um método que retorna apenas 
                    // empréstimos com dataDevolucaoReal NULL.
                    listaEmprestimos = dao.consultarEmprestimosAtivos(); 
                } catch (Exception e) {
                    mensagemErro = "Erro ao carregar lista de empréstimos: " + e.getMessage();
                }
            %>
            
            <% if (mensagemErro != null) { %>
                <p style="color: red; font-weight: bold;"><%= mensagemErro %></p>
            <% } else if (listaEmprestimos == null || listaEmprestimos.isEmpty()) { %>
                <p>Nenhum empréstimo ativo encontrado.</p>
            <% } else { %>
                <table class="result-table">
                    <tr>                        
                        <th>ID Empréstimo</th>
                        <th>ID Leitor</th>
                        <th>ISBN Livro</th>
                        <th>Empréstimo em</th>
                        <th>Devolução Prevista</th>
                        <th class="action-col">Ação</th>
                    </tr>                 
                <% 
                    for(Emprestimo emp : listaEmprestimos) { 
                %>
                        <tr>                        
                            <td><%= emp.getIdEmprestimo() %></td>
                            <td><%= emp.getIdLeitor() %></td>
                            <td><%= emp.getIsbnLivro() %></td>
                            <td><%= sdf.format(emp.getDataEmprestimo()) %></td>
                            <td><%= sdf.format(emp.getDataDevolucaoPrevista()) %></td>
                            <td class="action-col">
                                <button class="dev-btn" 
                                        onclick="if(confirm('Confirmar devolução do Empréstimo ID <%= emp.getIdEmprestimo() %>?'))
                                            { window.location.href = 'emprestimo_proc_devolucao.jsp?idEmprestimo=<%= emp.getIdEmprestimo() %>'; }">
                                    Devolver
                                </button>
                            </td>
                        </tr>                        
                <%
                    }
                %>
                </table>
            <% } %>
            
            <br><a href="index.html" class="menu-link">Voltar ao Menu Principal</a>
        </div>
    </body>
</html>