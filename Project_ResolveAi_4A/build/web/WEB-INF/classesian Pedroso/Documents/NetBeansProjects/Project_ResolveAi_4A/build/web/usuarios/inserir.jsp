<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%    
  //Verifica se existe uma sessão ativa válida...
  if(session.getAttribute("usuarioId")==null){
    response.sendRedirect(request.getContextPath()+"/usuarios/login.jsp");
    return;
   } 
   
  String nomeVal   = (String) request.getAttribute("nome");
  String emailVal  = (String) request.getAttribute("email");
  String perfilVal = (String) request.getAttribute("perfil");
  String erroMsg   = (String) request.getAttribute("erro");

  if (perfilVal == null || perfilVal.isBlank()) perfilVal = "CLIENTE"; // default
  if (nomeVal == null)  nomeVal = "";
  if (emailVal == null) emailVal = "";
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Cadastro de Usuários</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>

  <div class="header"><div class="wrap">ResolveAí</div></div>

  <div class="container">
    <div class="card">
      <div class="card-header">
        <div class="card-title">Novo Usuário</div>
      </div>
      <div class="card-body">

        <% if (request.getParameter("ok") != null) { %>
          <div class="message success">Usuário cadastrado com sucesso.</div>
        <% } %>

        <% if (erroMsg != null) { %>
          <div class="message error"><%= erroMsg %></div>
        <% } %>

        <form action="executar_inserir.jsp" method="post">
          <div class="form-grid">
            <div class="full">
              <label class="label">Nome</label>
              <input class="input" type="text" name="nome" placeholder="Ex.: Maria Silva" value="<%= nomeVal %>">
            </div>

            <div>
              <label class="label">E-mail</label>
              <input class="input" type="email" name="email" placeholder="maria@empresa.com" value="<%= emailVal %>">
            </div>

            <div>
              <label class="label">Senha</label>
              <input class="password" type="password" name="senha" placeholder="••••••••">
            </div>

            <div class="full">
              <label class="label">Perfil</label>
              <select class="select" name="perfil">
                <option value="CLIENTE" <%= "CLIENTE".equals(perfilVal) ? "selected" : "" %>>Cliente</option>
                <option value="TECNICO" <%= "TECNICO".equals(perfilVal) ? "selected" : "" %>>Técnico</option>
              </select>
            </div>
          </div>

          <div class="actions">
            <a class="btn btn-secondary" href="<%=request.getContextPath()%>/index.jsp">Cancelar</a>
            <button class="btn btn-primary" type="submit">Salvar usuário</button>
          </div>
        </form>

      </div>
    </div>
  </div>

</body>
</html>