<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.UsuarioDAO"%>
<%@page import="MODEL.Usuario" %>
<%@page import="org.mindrot.jbcrypt.BCrypt" %>
<%
    try{
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");
        
        String erro = null;
        if(email == null || email.isBlank()) erro = "Email é obrigatório";
        else if (senha == null || senha.isBlank()) erro = "Senha é obrigatória";
        
        UsuarioDAO dao = new UsuarioDAO();
        Usuario u = null;
        
        if(erro == null){
            u = dao.buscarPorEmailParaLogin(email);
            if(u == null){
                erro = "Email ou senha inválidos";
            }else if(!u.isAtivo()){
                erro = "Usuário inativo";
            }else if(u.getSenha() == null || !BCrypt.checkpw(senha, u.getSenha())){
                erro = "Email ou senha inválidos";
            }            
        }
        
        if(erro != null){
            request.setAttribute("erro", erro);
            request.setAttribute("email", email);
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        // Sessão válida
        session.setAttribute("usuarioId", u.getId_usuario());
        session.setAttribute("usuarioNome", u.getNome());
        session.setAttribute("usuarioEmail", u.getEmail());
        session.setAttribute("usuarioPerfil", u.getPerfil());
        
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        
    }catch(Exception erro){
        request.setAttribute("erro","Falha no Login: "+erro.getMessage());
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
%>