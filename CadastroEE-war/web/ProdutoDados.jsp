<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="cadastroee.model.Produto" %>

<%
Produto p = (Produto) request.getAttribute("produto");
String acao = (p == null) ? "incluir" : "alterar";
%>

<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container">

<h2><%= (p == null ? "Novo Produto" : "Editar Produto") %></h2>

<form method="post" action="ServletProdutoFC" class="form">

<input type="hidden" name="acao" value="<%= acao %>">

<% if (p != null) { %>
<input type="hidden" name="id" value="<%= p.getId() %>">
<% } %>

<div class="mb-3">
<label class="form-label">Nome</label>
<input type="text" name="nome" class="form-control" value="<%= (p!=null?p.getNome():"") %>">
</div>

<div class="mb-3">
<label class="form-label">Quantidade</label>
<input type="number" name="quantidade" class="form-control" value="<%= (p!=null?p.getQuantidade():"") %>">
</div>

<div class="mb-3">
<label class="form-label">Preço</label>
<input type="text" name="preco" class="form-control" value="<%= (p!=null?p.getPrecoVenda():"") %>">
</div>

<button type="submit" class="btn btn-primary">
<%= (p == null ? "Cadastrar" : "Atualizar") %>
</button>

</form>

</body>
</html>