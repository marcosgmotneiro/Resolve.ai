/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import DAO.ChamadoDAO;
import MODEL.Chamado;
import MODEL.Usuario;
import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/chamado")
public class ChamadosServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);

        // Verifica se há um usuário logado
        Usuario u = (Usuario) session.getAttribute("usuario");
        if (u == null) {
            resp.sendRedirect(req.getContextPath() + "/usuarios/login.jsp");
            return;
        }

        Chamado c = new Chamado(
         u.getId_usuario(),

            req.getParameter("titulo"),
            req.getParameter("descricao"),
            req.getParameter("tipo"),
            req.getParameter("prioridade")
        );

        new ChamadoDAO().inserir(c);
        resp.sendRedirect("chamado?acao=listar");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String acao = req.getParameter("acao");
        ChamadoDAO dao = new ChamadoDAO();

        if ("listar".equals(acao)) {
            List<Chamado> lista = dao.listarTodos();
            req.setAttribute("listaChamados", lista);
            req.getRequestDispatcher("/chamados/consultar_chamados.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("/abrir_chamado.jsp").forward(req, resp);
        }
    }
}

