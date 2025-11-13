<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Abrir Chamado</title>

  <!-- TailwindCSS -->
  <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

  <div class="min-h-screen flex items-center justify-center">
    <div class="bg-white w-full max-w-2xl p-8 rounded-lg shadow-xl">

      <h1 class="text-3xl font-bold mb-6 text-blue-700 text-center">
        Abrir Novo Chamado
      </h1>

      <form action="chamado" method="post" class="space-y-5">

        <div>
          <label class="font-semibold text-gray-700">Título</label>
          <input type="text" name="titulo" required
                 class="w-full mt-1 p-3 border rounded-lg focus:ring-2 focus:ring-blue-600 focus:outline-none">
        </div>

        <div>
          <label class="font-semibold text-gray-700">Descrição</label>
          <textarea name="descricao" required rows="5"
                    class="w-full mt-1 p-3 border rounded-lg focus:ring-2 focus:ring-blue-600 focus:outline-none"></textarea>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
          <div>
            <label class="font-semibold text-gray-700">Tipo</label>
            <select name="tipo"
                    class="w-full mt-1 p-3 border rounded-lg bg-white focus:ring-2 focus:ring-blue-600 focus:outline-none">
              <option>Incidente</option>
              <option>Solicitação</option>
              <option>Sugestão</option>
            </select>
          </div>

          <div>
            <label class="font-semibold text-gray-700">Prioridade</label>
            <select name="prioridade"
                    class="w-full mt-1 p-3 border rounded-lg bg-white focus:ring-2 focus:ring-blue-600 focus:outline-none">
              <option>Baixa</option>
              <option>Média</option>
              <option>Alta</option>
            </select>
          </div>
        </div>

        <button type="submit"
                class="w-full bg-blue-600 text-white py-3 rounded-lg text-lg font-semibold hover:bg-blue-700 transition">
          Enviar Chamado
        </button>

      </form>

    </div>
  </div>

</body>
</html>
