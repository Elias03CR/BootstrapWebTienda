<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Producto"%>

<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Productos</title>

  <!-- Bootstrap Local -->
  <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<%@ include file="includes/navbar.jspf" %>

<div class="container py-4">

  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="m-0">Lista de productos</h3>
    <a class="btn btn-primary" href="ProductoServlet?accion=nuevo">+ Nuevo producto</a>
  </div>

  <%
    String msg = request.getParameter("msg");
    if (msg != null) {
      String texto = "Acción realizada.";
      String tipo = "secondary";

      if ("creado".equals(msg)) { texto = "Producto creado correctamente."; tipo="success"; }
      if ("actualizado".equals(msg)) { texto = "Producto actualizado correctamente."; tipo="success"; }
      if ("eliminado".equals(msg)) { texto = "Producto eliminado correctamente."; tipo="warning"; }
      if ("error".equals(msg)) { texto = "Ocurrió un error al ejecutar la acción."; tipo="danger"; }
  %>
      <div class="alert alert-<%=tipo%>"><%=texto%></div>
  <%
    }
  %>

  <div class="card shadow-sm">
    <div class="card-body">
      <div class="table-responsive">
        <table class="table table-striped table-hover align-middle">
          <thead class="table-dark">
            <tr>
              <th>ID</th>
              <th>Nombre</th>
              <th>Precio</th>
              <th>Stock</th>
              <th class="text-end">Acciones</th>
            </tr>
          </thead>
          <tbody>
          <%
            List<Producto> lista = (List<Producto>) request.getAttribute("lista");
            if (lista != null && !lista.isEmpty()) {
              for (Producto p : lista) {
          %>
              <tr>
                <td><%=p.getId()%></td>
                <td><%=p.getNombre()%></td>
                <td>₡ <%=String.format("%,.2f", p.getPrecio())%></td>
                <td><%=p.getStock()%></td>
                <td class="text-end">
                  <a class="btn btn-sm btn-outline-primary"
                     href="ProductoServlet?accion=editar&id=<%=p.getId()%>">Editar</a>

                  <a class="btn btn-sm btn-outline-danger"
                     href="ProductoServlet?accion=eliminar&id=<%=p.getId()%>"
                     onclick="return confirm('¿Seguro que desea eliminar este producto?');">
                     Eliminar
                  </a>
                </td>
              </tr>
          <%
              }
            } else {
          %>
              <tr>
                <td colspan="5" class="text-center text-muted py-4">No hay productos registrados.</td>
              </tr>
          <%
            }
          %>
          </tbody>
        </table>
      </div>
    </div>
  </div>

</div>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
