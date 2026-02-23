package servlet;

import dao.ProductoDAO;
import model.Producto;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    private ProductoDAO dao;

    @Override
    public void init() {
        dao = new ProductoDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        try {
            switch (accion) {
                case "nuevo":
                    request.setAttribute("producto", null);
                    request.getRequestDispatcher("producto-form.jsp").forward(request, response);
                    break;

                case "editar": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    Producto p = dao.obtenerPorId(id);
                    request.setAttribute("producto", p);
                    request.getRequestDispatcher("producto-form.jsp").forward(request, response);
                    break;
                }

                case "eliminar": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    boolean ok = dao.eliminar(id);
                    response.sendRedirect("ProductoServlet?accion=listar&msg=" + (ok ? "eliminado" : "error"));
                    break;
                }

                case "listar":
                default: {
                    List<Producto> lista = dao.listar();
                    request.setAttribute("lista", lista);
                    request.getRequestDispatcher("productos.jsp").forward(request, response);
                    break;
                }
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) accion = "insertar";

        try {
            switch (accion) {
                case "insertar": {
                    String nombre = request.getParameter("nombre");
                    double precio = Double.parseDouble(request.getParameter("precio"));
                    int stock = Integer.parseInt(request.getParameter("stock"));

                    boolean ok = dao.insertar(new Producto(nombre, precio, stock));
                    response.sendRedirect("ProductoServlet?accion=listar&msg=" + (ok ? "creado" : "error"));
                    break;
                }

                case "actualizar": {
                    int id = Integer.parseInt(request.getParameter("id"));
                    String nombre = request.getParameter("nombre");
                    double precio = Double.parseDouble(request.getParameter("precio"));
                    int stock = Integer.parseInt(request.getParameter("stock"));

                    boolean ok = dao.actualizar(new Producto(id, nombre, precio, stock));
                    response.sendRedirect("ProductoServlet?accion=listar&msg=" + (ok ? "actualizado" : "error"));
                    break;
                }

                default:
                    response.sendRedirect("ProductoServlet?accion=listar");
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
