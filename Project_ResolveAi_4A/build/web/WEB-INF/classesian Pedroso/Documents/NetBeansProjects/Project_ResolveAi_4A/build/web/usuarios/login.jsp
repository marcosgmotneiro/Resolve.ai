<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
   
  request.setCharacterEncoding("UTF-8");
  String erro = (String) request.getAttribute("erro");
  String emailVal = (String) request.getAttribute("email");
  if (emailVal == null) emailVal = "";
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Login</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>

  <div class="header"><div class="wrap">ResolveAí</div></div>

  <div class="container">
    <div class="card" style="max-width:560px;margin:40px auto;">
      <div class="card-header">
        <div class="card-title">Acesso ao sistema</div>
      </div>
      <div class="card-body">

        <% if (erro != null) { %>
          <div class="message error"><%= erro %></div>
        <% } %>

        <form action="executar_login.jsp" method="post">
          <div class="form-grid">
            <div class="full">
              <label class="label">E-mail</label>
              <input class="input" type="email" name="email" value="<%=emailVal%>" placeholder="voce@empresa.com">
            </div>
            <div class="full">
              <label class="label">Senha</label>
              <input class="password" type="password" name="senha" placeholder="••••••••">
            </div>
          </div>

          <div class="actions">
            <button class="btn btn-primary" type="submit">Entrar</button>
          </div>
        </form>

      </div>
    </div>
  </div>

</body>
</html>
