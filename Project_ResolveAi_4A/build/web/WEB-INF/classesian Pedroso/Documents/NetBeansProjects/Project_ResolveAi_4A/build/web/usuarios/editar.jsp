<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="DAO.UsuarioDAO"%>
<%@page import="MODEL.Usuario"%>
<%
  request.setCharacterEncoding("UTF-8");
  String sid = request.getParameter("id");
  if(sid == null || sid.isBlank()){ response.sendRedirect("listar.jsp?msg=ID%20inválido"); return; }
  int id = Integer.parseInt(sid);
  UsuarioDAO dao = new UsuarioDAO();
  Usuario u = dao.buscarPorId(id);
  if(u == null){ response.sendRedirect("listar.jsp?msg=Usuário%20não%20encontrado"); return; }
  String erroMsg = (String) request.getAttribute("erro");
  String nomeVal = (String) request.getAttribute("nome");
  String emailVal = (String) request.getAttribute("email");
  String perfilVal = (String) request.getAttribute("perfil");
  if(nomeVal == null)  nomeVal = u.getNome();
  if(emailVal == null) emailVal = u.getEmail();
  if(perfilVal == null) perfilVal = u.getPerfil();
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Editar Usuário</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>
  <div class="header"><div class="wrap">ResolveAí</div></div>
  <div class="container">
    <div class="card">
      <div class="card-header"><div class="card-title">Editar Usuário</div></div>
      <div class="card-body">
        <% if (erroMsg != null) { %><div class="message error"><%= erroMsg %></div><% } %>
        <form action="executar_atualizar.jsp" method="post">
          <input type="hidden" name="id" value="<%= u.getId_usuario() %>">
          <div class="form-grid">
            <div class="full">
              <label class="label">Nome</label>
              <input class="input" type="text" name="nome" value="<%= nomeVal %>">
            </div>
            <div>
              <label class="label">E-mail</label>
              <input class="input" type="email" name="email" value="<%= emailVal %>">
            </div>
            <div>
              <label class="label">Perfil</label>
              <select class="select" name="perfil">
                <option value="CLIENTE" <%= "CLIENTE".equals(perfilVal) ? "selected" : "" %>>Cliente</option>
                <option value="TECNICO" <%= "TECNICO".equals(perfilVal) ? "selected" : "" %>>Técnico</option>
              </select>
            </div>
          </div>
          <div class="actions">
            <a class="btn btn-secondary" href="listar.jsp">Cancelar</a>
            <button class="btn btn-primary" type="submit">Salvar alterações</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</body>
</html>


