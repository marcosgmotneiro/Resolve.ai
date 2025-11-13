<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.UsuarioDAO" %>
<%@page import="MODEL.Usuario" %>
<%
    try{
        String sid = request.getParameter("id");
        String nome = request.getParameter("nome");
        String email = request.getParameter("email");
        String perfil = request.getParameter("perfil");
        
        if(sid ==null || sid.isBlank()){
            response.sendRedirect("listar.jsp?msg=ID%20inválido");
            return;
        }
        int id = Integer.parseInt(sid);
        String erro = null;
        if(nome == null || nome.isBlank()) erro = "Nome é obrigatório!";
        else if (email == null || email.isBlank()) erro = "Email é obrigatório";    
        else if (perfil == null || (!perfil.equals("CLIENTE") && !perfil.equals("TECNICO"))) 
        erro = "Perfil inválido";
        
        UsuarioDAO dao = new UsuarioDAO();
        Usuario atual = dao.buscarPorId(id);
        if(atual == null){
            response.sendRedirect("listar.jsp?msg=Usuário%20não%20encontrado");
            return;
        }
        if(email == null || dao.emailExisteOutro(email, id)){
            erro = "Email já cadastrado em outro usuário";
        }
        
        if(erro !=null){
            request.setAttribute("erro", erro);
            request.setAttribute("nome", nome);
            request.setAttribute("email", email);
            request.setAttribute("perfil", perfil);
            request.getRequestDispatcher("editar.jsp?id="+id).forward(request, response);
            return;
        }
        //Atualizar os valores
        Usuario u = new Usuario();
        u.setId_usuario(id);
        u.setNome(nome);
        u.setEmail(email);
        u.setPerfil(perfil);
        u.setAtivo(atual.isAtivo());
        dao.atualizar(u);
        response.sendRedirect("listar.jsp?msg=ok");
    }catch(Exception erro){
        throw new RuntimeException("Erro ao Atualizar"+erro.getMessage());
    }
%>
