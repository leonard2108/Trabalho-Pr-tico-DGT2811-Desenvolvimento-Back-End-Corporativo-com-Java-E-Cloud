<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="cadastroee.model.Produto" %>

<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container">

<h2>Produtos</h2>

<a href="ServletProdutoFC?acao=formIncluir" class="btn btn-primary m-2">Novo Produto</a>

<table class="table table-striped">
<thead class="table-dark">
<tr>
<th>ID</th>
<th>Nome</th>
<th>Qtd</th>
<th>Preço</th>
<th>Ações</th>
</tr>
</thead>

<tbody>

<%
List<Produto> lista = (List<Produto>) request.getAttribute("lista");

if (lista != null) {
    for (Produto p : lista) {
%>

<tr>
<td><%= p.getId() %></td>
<td><%= p.getNome() %></td>
<td><%= p.getQuantidade() %></td>
<td><%= p.getPrecoVenda() %></td>

<td>
<a href="ServletProdutoFC?acao=formAlterar&id=<%=p.getId()%>" class="btn btn-primary btn-sm">Alterar</a>
<a href="ServletProdutoFC?acao=excluir&id=<%=p.getId()%>" class="btn btn-danger btn-sm">Excluir</a>
</td>
</tr>

<%
    }
}
%>

</tbody>
</table>

</body>
</html>