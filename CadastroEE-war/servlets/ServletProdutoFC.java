package cadastroee.servlets;

import cadastroee.controller.ProdutoFacadeLocal;
import cadastroee.model.Produto;
import jakarta.ejb.EJB;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ServletProdutoFC extends HttpServlet {

    @EJB
    ProdutoFacadeLocal facade;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String acao = request.getParameter("acao");
        String destino = "ProdutoLista.jsp";

        try {

            if (acao.equals("listar")) {

                List<Produto> lista = facade.findAll();
                request.setAttribute("lista", lista);

            } else if (acao.equals("formIncluir")) {

                destino = "ProdutoDados.jsp";

            } else if (acao.equals("formAlterar")) {

                int id = Integer.parseInt(request.getParameter("id"));
                Produto p = facade.find(id);
                request.setAttribute("produto", p);
                destino = "ProdutoDados.jsp";

            } else if (acao.equals("incluir")) {

                Produto p = new Produto();
                p.setNome(request.getParameter("nome"));
                p.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));
                p.setPrecoVenda(Float.parseFloat(request.getParameter("preco")));

                facade.create(p);

                request.setAttribute("lista", facade.findAll());

            } else if (acao.equals("alterar")) {

                int id = Integer.parseInt(request.getParameter("id"));
                Produto p = facade.find(id);

                p.setNome(request.getParameter("nome"));
                p.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));
                p.setPrecoVenda(Float.parseFloat(request.getParameter("preco")));

                facade.edit(p);

                request.setAttribute("lista", facade.findAll());

            } else if (acao.equals("excluir")) {

                int id = Integer.parseInt(request.getParameter("id"));
                Produto p = facade.find(id);

                facade.remove(p);

                request.setAttribute("lista", facade.findAll());
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        RequestDispatcher rd = request.getRequestDispatcher(destino);
        rd.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}