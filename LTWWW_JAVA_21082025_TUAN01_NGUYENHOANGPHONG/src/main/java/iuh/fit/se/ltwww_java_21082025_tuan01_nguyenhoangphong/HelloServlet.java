package iuh.fit.se.ltwww_java_21082025_tuan01_nguyenhoangphong;

import java.io.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet(name = "helloServlet", value = "/hello-servlet")
public class HelloServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        // Lấy dữ liệu từ form
        String firstName = request.getParameter("firstName");
        String lastName  = request.getParameter("lastName");
        String username  = request.getParameter("username");
        String email     = request.getParameter("email");
        String password  = request.getParameter("password"); // (thường không hiển thị)
        String facebook  = request.getParameter("facebook");
        String bio       = request.getParameter("bio");

        // Gửi qua JSP
        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName",  lastName);
        request.setAttribute("username",  username);
        request.setAttribute("email",     email);
        request.setAttribute("password",  password);
        request.setAttribute("facebook",  facebook);
        request.setAttribute("bio",       bio);

        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }
}
