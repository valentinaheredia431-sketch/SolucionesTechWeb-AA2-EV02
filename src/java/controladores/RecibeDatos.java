package controladores;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet controlador para validar el inicio de sesión mediante GET y POST.
 */
public class RecibeDatos extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String usuario = request.getParameter("usuario");
        String clave = request.getParameter("clave");
        String metodoHttp = request.getMethod();

        String mensajeResultado;
        boolean accesoValido;

        if ("admin".equals(usuario) && "1234".equals(clave)) {
            mensajeResultado = "Registro Exitoso";
            accesoValido = true;
        } else {
            mensajeResultado = "Registro Invalido";
            accesoValido = false;
        }

        request.setAttribute("attrUsuario", usuario);
        request.setAttribute("attrMetodo", metodoHttp);
        request.setAttribute("attrMensaje", mensajeResultado);
        request.setAttribute("attrValido", accesoValido);

        request.getRequestDispatcher("respuesta.jsp").forward(request, response);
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