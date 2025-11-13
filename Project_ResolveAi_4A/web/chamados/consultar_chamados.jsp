<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, MODEL.Chamado" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Consultar Chamados</title>

  <!-- TailwindCSS -->
  <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 p-6">

  <div class="max-w-6xl mx-auto bg-white p-8 rounded-lg shadow-xl">

    <h1 class="text-3xl font-bold mb-8 text-blue-700 text-center">
      Lista de Chamados
    </h1>

    <!-- Botões -->
    <div class="flex gap-3 mb-6 justify-center">
      <a href="${pageContext.request.contextPath}/abrir_chamado.jsp"
         class="bg-blue-600 text-white px-4 py-2 rounded-lg font-semibold hover:bg-blue-700 transition">
        Abrir Chamado
      </a>

      <a href="chamado?acao=listar"
         class="bg-gray-200 px-4 py-2 rounded-lg font-semibold hover:bg-gray-300 transition">
        Todos
      </a>
    </div>

    <!-- Tabela -->
    <div class="overflow-x-auto">
      <table class="w-full border-collapse">

        <thead class="bg-blue-50">
          <tr>
            <th class="border p-3 text-left">ID</th>
            <th class="border p-3 text-left">Título</th>
            <th class="border p-3 text-left">Tipo</th>
            <th class="border p-3 text-left">Prioridade</th>
            <th class="border p-3 text-left">Status</th>
            <th class="border p-3 text-left">Abertura</th>
          </tr>
        </thead>

        <tbody>
        <%
          List<Chamado> lista = (List<Chamado>) request.getAttribute("listaChamados");
          if (lista != null && !lista.isEmpty()) {
            for (Chamado c : lista) {
        %>
          <tr class="hover:bg-gray-50 transition">
            <td class="border p-3"><%= c.getId() %></td>
            <td class="border p-3 font-semibold"><%= c.getTitulo() %></td>
            <td class="border p-3"><%= c.getTipo() %></td>
            <td class="border p-3"><%= c.getPrioridade() %></td>
            <td class="border p-3"><%= c.getStatus() %></td>
            <td class="border p-3"><%= c.getDataAbertura() %></td>
          </tr>
        <%
            }
          } else {
        %>
          <tr>
            <td colspan="6" class="text-center p-6 text-gray-500">
              Nenhum chamado encontrado
            </td>
          </tr>
        <% } %>
        </tbody>

      </table>
    </div>

  </div>

</body>
</html>

