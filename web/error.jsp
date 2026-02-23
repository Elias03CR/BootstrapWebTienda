<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Error</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<%@ include file="includes/navbar.jspf" %>

<div class="container py-4">
  <div class="alert alert-danger">
    <h4 class="alert-heading">Ocurrió un error</h4>
    <p class="mb-0"><%= request.getAttribute("error") %></p>
  </div>
  <a class="btn btn-secondary" href="ProductoServlet?accion=listar">Volver</a>
</div>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
