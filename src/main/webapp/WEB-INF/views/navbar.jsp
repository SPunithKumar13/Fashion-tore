<%@ page import="com.fashionstore.model.User" %>

<div class="navbar">

    <!-- Logo -->

    <div class="logo">

        <a href="<%= request.getContextPath() %>/home">

            FashionStore

        </a>

    </div>



    <!-- Search Box -->

    <div class="search-box">

        <form action="<%= request.getContextPath() %>/products"
              method="get">

            <input type="text"
                   name="search"
                   placeholder="Search fashion...">

        </form>

    </div>



    <!-- Navigation Links -->

    <div class="nav-links">

        <!-- Home -->

        <a href="<%= request.getContextPath() %>/home">
            Home
        </a>



        <!-- Products -->

        <a href="<%= request.getContextPath() %>/products">
            Products
        </a>



        <!-- Cart -->

        <a href="<%= request.getContextPath() %>/cart">
            Cart
        </a>



        <%

            User loggedInUser =
                (User) session.getAttribute("loggedInUser");

            if(loggedInUser == null){

        %>

            <!-- Login -->

            <a href="<%= request.getContextPath() %>/login">
                Login
            </a>



            <!-- Register -->

            <a href="<%= request.getContextPath() %>/register">
                Register
            </a>

        <%

            } else {

        %>

            <!-- Welcome User -->

            <span class="welcome-user">

                Welcome,
                <%= loggedInUser.getFullName() %>

            </span>



            <!-- Logout -->

            <a href="<%= request.getContextPath() %>/logout">
                Logout
            </a>

        <%

            }

        %>

    </div>

</div>