package com.fashionstore.controller;

import java.io.IOException;

import com.fashionstore.dao.UserDAO;
import com.fashionstore.dao.impl.UserDAOImpl;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {

        userDAO = new UserDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/WEB-INF/views/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch form data

        String email = request.getParameter("email");
        String password = request.getParameter("password");



        // Validate user

        User user =
                userDAO.loginUser(email, password);



        if(user != null) {

            // Create session

            HttpSession session =
                    request.getSession();

            session.setAttribute("loggedInUser", user);



            // Redirect to home page

            response.sendRedirect(
                    request.getContextPath() + "/home"
            );

        } else {

            response.getWriter().println(
                    "Invalid Email or Password"
            );
        }
    }
}