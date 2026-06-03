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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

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

        request.getRequestDispatcher("/WEB-INF/views/register.jsp")
               .forward(request, response);
    }



    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch form data

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String address = request.getParameter("address");



        // Check email already exists

        if(userDAO.isEmailExists(email)) {

            response.getWriter().println(
                    "Email already exists"
            );

            return;
        }



        // Check phone already exists

        if(userDAO.isPhoneExists(phone)) {

            response.getWriter().println(
                    "Phone number already exists"
            );

            return;
        }



        // Create user object

        User user = new User();

        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPassword(password);
        user.setAddress(address);



        // Register user

        boolean isRegistered =
                userDAO.registerUser(user);



        // Redirect

        if(isRegistered) {

            response.sendRedirect(
                    request.getContextPath() + "/login"
            );

        } else {

            response.getWriter().println(
                    "Registration Failed"
            );
        }
    }
}