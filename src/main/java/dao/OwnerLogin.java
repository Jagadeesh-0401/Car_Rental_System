package dao;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ownerlogin")
public class OwnerLogin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // Retrieve parameters safely
        String name = req.getParameter("name");
        String pass = req.getParameter("pass");

//        System.out.println("Entered Name: " + name);
//        System.out.println("Entered Pass: " + pass);

        // Valid login credentials (mock "database")
        String dbname = "Jagadeesh";
        String dbpass = "0401";

        if (dbname.equals(name) && dbpass.equals(pass)) {

            // ✅ Create a new session
            HttpSession session = req.getSession(true);
            session.setAttribute("ownerName", name);

            // ✅ Set session timeout to 2 minutes (120 seconds)
            session.setMaxInactiveInterval(120);

            // Forward to OwnerHome page
            RequestDispatcher rd = req.getRequestDispatcher("OwnerHome.html");
            rd.forward(req, resp);

        } else {
            // Invalid login → redirect back
            resp.sendRedirect("OwnerLogin.html");
        }
    }
}
