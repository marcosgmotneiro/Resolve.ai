<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
        if (session.getAttribute("usuarioId") == null) {
      response.sendRedirect(request.getContextPath() + "/usuarios/login.jsp");
      return;
  }
  
  request.setCharacterEncoding("UTF-8");
  String nomeSessao  = (String) session.getAttribute("usuarioNome");
  String perfil      = (String) session.getAttribute("usuarioPerfil");
  boolean tecnico = "TECNICO".equalsIgnoreCase(perfil);

  // Números de exemplo — depois você substitui por consultas reais
  int resolvidos   = 11;
  int andamento    = 3;
  int abertos      = 1;
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Painel - ResolveAí</title>

  <!-- SEU CSS -->
  <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">

 

  <script>
    function toggleSub(id, btn){
      btn.classList.toggle('open');
      const el = document.getElementById(id);
      if (!el) return;
      el.style.display = (el.style.display === 'block') ? 'none' : 'block';
    }
    function toggleSidebar(){
      document.querySelector('.sidebar').classList.toggle('collapsed');
    }
  </script>
</head>
<body>

  <!-- Topbar -->
  <div class="header">
    <div class="wrap">ResolveAí — Olá, <%= nomeSessao %>!</div>
  </div>

  <!-- Layout principal -->
  <div class="layout">

    <!-- ===== Sidebar ===== -->
    <aside class="sidebar">
      <div class="brand">
        <button class="toggle" onclick="toggleSidebar()">☰ <span class="text">Menu</span></button>
      </div>

      <ul class="nav">
        <% if (tecnico) { %>
        <li>
          <button class="linklike" onclick="toggleSub('sub-users', this)">👤 <span class="text">Usuários</span></button>
          <ul class="sub" id="sub-users">
            <li><a href="<%=request.getContextPath()%>/usuarios/inserir.jsp">• Cadastrar</a></li>
            <li><a href="<%=request.getContextPath()%>/usuarios/listar.jsp">• Listar</a></li>
            <li><a href="<%=request.getContextPath()%>/usuarios/listar.jsp?q=&status=inativos">• Inativos</a></li>
          </ul>
        </li>
        <% } %>

        <li>
          <button class="linklike" onclick="toggleSub('sub-tickets', this)">🎟️ <span class="text">Chamados</span></button>
          <ul class="sub" id="sub-tickets">
            <li><a href="<%=request.getContextPath()%>/chamados/novo.jsp">• Cadastrar Chamados</a></li>
            <li><a href="<%=request.getContextPath()%>/chamados/listar.jsp">• Consultar Chamados</a></li>
          </ul>
        </li>

        <li><a href="<%=request.getContextPath()%>/usuarios/logout.jsp">🚪 <span class="text">Sair</span></a></li>
      </ul>
    </aside>

    <!-- ===== Conteúdo ===== -->
    <main class="content">
      <div class="container" style="margin:0; padding:0;">

        <!-- KPIs -->
        <div class="kpis">
          <div class="kpi green">
            <div class="value"><%= resolvidos %></div>
            <div class="label">Chamados Resolvidos</div>
          </div>
          <div class="kpi orange">
            <div class="value"><%= andamento %></div>
            <div class="label">Chamados em Andamento</div>
          </div>
          <div class="kpi red">
            <div class="value"><%= abertos %></div>
            <div class="label">Chamados Abertos</div>
          </div>
        </div>

        <!-- Resumo -->
        <div class="card">
          <div class="card-header"><div class="card-title">Resumo</div></div>
          <div class="card-body">
            <p>Bem-vindo ao painel do ResolveAí. Use o menu ao lado para navegar.</p>
            <% if (tecnico) { %>
              <p>Como <strong>Técnico</strong>, você gerencia usuários e chamados de toda a empresa.</p>
            <% } else { %>
              <p>Como <strong>Cliente</strong>, você pode abrir chamados e acompanhar o andamento dos seus chamados.</p>
            <% } %>
          </div>
        </div>

      </div>
    </main>
  </div>

</body>
</html>
