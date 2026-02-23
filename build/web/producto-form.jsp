<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Producto"%>

<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Formulario Producto</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<%@ include file="includes/navbar.jspf" %>

<%
  Producto producto = (Producto) request.getAttribute("producto");
  boolean editando = (producto != null);
%>

<div class="container py-4">
  <div class="row justify-content-center">
    <div class="col-lg-6">

      <div class="card shadow-sm">
        <div class="card-body">
          <h3 class="mb-3"><%= editando ? "Editar producto" : "Registrar producto" %></h3>

          <form method="post" action="ProductoServlet">
            <input type="hidden" name="accion" value="<%= editando ? "actualizar" : "insertar" %>">

            <% if (editando) { %>
              <input type="hidden" name="id" value="<%= producto.getId() %>">
            <% } %>

            <div class="mb-3">
              <label class="form-label">Nombre</label>
              <input class="form-control" type="text" name="nombre" required
                     value="<%= editando ? producto.getNombre() : "" %>">
            </div>

            <div class="mb-3">
              <label class="form-label">Precio</label>
              <input class="form-control" type="number" step="0.01" name="precio" required
                     value="<%= editando ? producto.getPrecio() : "" %>">
            </div>

            <div class="mb-3">
              <label class="form-label">Stock</label>
              <input class="form-control" type="number" name="stock" required
                     value="<%= editando ? producto.getStock() : "" %>">
            </div>

            <div class="d-flex gap-2">
              <button class="btn btn-primary" type="submit">
                <%= editando ? "Guardar cambios" : "Registrar" %>
              </button>
              <a class="btn btn-outline-secondary" href="ProductoServlet?accion=listar">Cancelar</a>
            </div>
          </form>

        </div>
      </div>

    </div>
  </div>
</div>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
