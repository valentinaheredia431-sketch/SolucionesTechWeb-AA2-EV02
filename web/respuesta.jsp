<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Date"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Respuesta - Soluciones Tech</title>
    <link rel="stylesheet" href="css/styles-global.css">
</head>
<body>
    <main class="login-wrapper">
        <section class="login-card card-container">
            <div class="logo">
                <img src="images/logo.png" alt="Logo Soluciones Tech">
            </div>

            <h2>Resultado de Validación (JSP)</h2>

            <%
                String mensaje = (String) request.getAttribute("attrMensaje");
                Boolean valido = (Boolean) request.getAttribute("attrValido");
                String colorTexto = (valido != null && valido) ? "green" : "red";
            %>

            <p style="color: <%= colorTexto %>; font-weight: bold; font-size: 18px;">
                <%= mensaje %>
            </p>

            <p><strong>Usuario:</strong> <%= request.getAttribute("attrUsuario") %></p>
            <p><strong>Método HTTP:</strong> <%= request.getAttribute("attrMetodo") %></p>
            <p><strong>Fecha del servidor:</strong> <%= new Date() %></p>

            <br>
            <% if (valido != null && valido) { %>
                <a href="dashboard.html" class="btn-primary" style="display:inline-block; text-decoration:none; text-align:center;">
                    Entrar al Dashboard
                </a>
            <% } else { %>
                <a href="index.html" class="btn-primary" style="display:inline-block; text-decoration:none; text-align:center;">
                    Volver a Intentar
                </a>
            <% } %>
        </section>
    </main>
</body>
</html>