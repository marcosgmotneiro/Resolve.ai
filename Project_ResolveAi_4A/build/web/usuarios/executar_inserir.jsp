<%@page import="javax.management.RuntimeErrorException"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="MODEL.Usuario"%>
<%@page import="DAO.UsuarioDAO"%>
<%@page import="org.mindrot.jbcrypt.BCrypt"%>
<%
    try{
    String nome = request.getParameter("nome");
    String email = request.getParameter("email");
    String senha = request.getParameter("senha");
    String perfil = request.getParameter("perfil");
    
    String erro = null;
    if(nome == null || nome.isBlank()) erro = "Nome é obrigatório!";
    else if (email == null || email.isBlank()) erro = "Email é obrigatório";
    else if (senha == null || senha.isBlank()) erro = "Senha é obrigatório";
    else if (perfil == null || (!perfil.equals("CLIENTE") && !perfil.equals("TECNICO"))) 
    erro = "Perfil inválido";
    //Objeto Gravar
    UsuarioDAO dao = new UsuarioDAO();
    
    if (erro == null && dao.emailExiste(email)){
        erro = "Email já cadastrado";
    }
    
    if (erro != null){
        request.setAttribute("erro", erro);
        request.setAttribute("nome", nome);
        request.setAttribute("email", email);
        request.setAttribute("perfil", (perfil == null || perfil.isBlank()) ? "CLIENTE" : perfil);
        request.getRequestDispatcher("inserir.jsp").forward(request, response);
        return;
    }
    
    Usuario u = new Usuario();
    u.setNome(nome);
    u.setEmail(email);
    u.setSenha(BCrypt.hashpw(senha, BCrypt.gensalt()));
    u.setPerfil(perfil == null || perfil.isBlank() ? "CLIENTE" : perfil);    
    u.setAtivo(true);
    
    dao.inserir(u);
    response.sendRedirect("inserir.jsp?ok=1");

    }catch(Exception erro){
        request.setAttribute("erro", "Falha ao cadastrar: "+erro.getMessage() );
        request.getRequestDispatcher("inserir.jsp").forward(request, response);
    }
%>