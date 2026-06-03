<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Login - Fashion Store</title>

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/style.css">

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/auth.css">

</head>

<body>

    <!-- Navbar -->

    <jsp:include page="components/navbar.jsp" />



    <!-- Login Page -->

    <div class="auth-page">

        <div class="auth-card">

            <h2>Login</h2>

            <form action="<%= request.getContextPath() %>/login"
                  method="post">

                <!-- Email -->

                <div class="form-group">

                    <label>Email</label>

                    <input type="email"
                           name="email"
                           placeholder="Enter your email"
                           required>

                </div>



                <!-- Password -->

                <div class="form-group">

                    <label>Password</label>

                    <input type="password"
                           name="password"
                           placeholder="Enter your password"
                           required>

                </div>



                <!-- Login Button -->

                <button type="submit"
                        class="primary-btn auth-btn">

                    Login

                </button>

            </form>



            <!-- Register Link -->

            <div class="auth-footer">

                <p>
                    Don't have an account?

                    <a href="<%= request.getContextPath() %>/register">
                        Create Account
                    </a>
                </p>

            </div>

        </div>

    </div>



    <!-- Footer -->

    <jsp:include page="components/footer.jsp" />

</body>

</html>