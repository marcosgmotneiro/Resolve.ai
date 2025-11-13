<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="DAO.UsuarioDAO"%>
<%@page import="MODEL.Usuario"%>
<%
  //Verifica se existe uma sessão ativa válida...
  if(session.getAttribute("usuarioId")==null){
    response.sendRedirect(request.getContextPath()+"/usuarios/login.jsp");
    return;
   } 
    
  request.setCharacterEncoding("UTF-8");
  String q = request.getParameter("q");
  UsuarioDAO dao = new UsuarioDAO();
  List<Usuario> usuarios = (q != null && !q.trim().isEmpty())
      ? dao.listarPorNome(q.trim())
      : dao.listarTodos();

  String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Usuários - Listagem</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>

  <div class="header"><div class="wrap">ResolveAí</div></div>

  <div class="container">
    <div class="card">
      <div class="card-header">
        <div class="card-title">Usuários</div>
      </div>
      <div class="card-body">

        <% if (msg != null) { %>
          <div class="message <%= "ok".equals(msg) ? "success" : "error" %>">
            <%= "ok".equals(msg) ? "Operação realizada com sucesso." : msg %>
          </div>
        <% } %>

        <div class="toolbar">
          <form class="search" method="get" action="listar.jsp">
            <input class="input" type="text" name="q"
                   placeholder="Pesquisar por nome..."
                   value="<%= (q == null ? "" : q) %>">
            <button class="btn btn-secondary btn-sm" type="submit">Pesquisar</button>
          </form>

          <a class="btn btn-primary btn-sm" href="inserir.jsp">+ Novo usuário</a>
        </div>

        <table class="table">
          <thead>
            <tr>
              <th>Nome</th>
              <th>E-mail</th>
              <th>Perfil</th>
              <th>Status</th>
              <th class="right">Ações</th>
            </tr>
          </thead>
          <tbody>
          <%
            if (usuarios.isEmpty()){
          %>
              <tr><td colspan="5">Nenhum usuário encontrado.</td></tr>
          <%
            } else {
              for(Usuario u : usuarios){
          %>
                <tr>
                  <td><%= u.getNome() %></td>
                  <td><%= u.getEmail() %></td>
                  <td><%= u.getPerfil() %></td>
                  <td><%= u.isAtivo() ? "Ativo" : "Inativo" %></td>
                  <td class="right">
                    <div class="row-actions">
                      <a class="btn btn-secondary btn-sm" href="editar.jsp?id=<%=u.getId_usuario()%>">Atualizar</a>
                      <form action="executar_excluir.jsp" method="post" style="display:inline"
                            onsubmit="return confirm('Excluir o usuário &quot;<%=u.getNome()%>&quot;?');">
                        <input type="hidden" name="id" value="<%=u.getId_usuario()%>">
                        <button class="btn btn-danger btn-sm" type="submit">Excluir</button>
                      </form>
                    </div>
                  </td>
                </tr>
          <%
              }
            }
          %>
          </tbody>
        </table>

      </div>
    </div>
  </div>

</body>
</html>