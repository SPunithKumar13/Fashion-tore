<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Register - Fashion Store</title>

<link rel="stylesheet"
href="<%= request.getContextPath() %>/assets/css/style.css">

</head>

<body>

    <!-- Navbar -->

    <jsp:include page="components/navbar.jsp" />



    <!-- Registration Form -->

    <div class="form-container">

        <h2>Create Account</h2>

        <form action="<%= request.getContextPath() %>/register"
              method="post">

            <!-- Full Name -->

            <div class="form-group">

                <label>Full Name</label>

                <input type="text"
                       name="fullName"
                       required>

            </div>



            <!-- Email -->

            <div class="form-group">

                <label>Email</label>

                <input type="email"
                       name="email"
                       required>

            </div>



            <!-- Phone -->

            <div class="form-group">

                <label>Phone</label>

                <input type="text"
                       name="phone"
                       required>

            </div>



            <!-- Password -->

            <div class="form-group">

                <label>Password</label>

                <input type="password"
                       name="password"
                       required>

            </div>



            <!-- Address -->

            <div class="form-group">

                <label>Address</label>

                <textarea name="address"
                          required></textarea>

            </div>



            <!-- Submit Button -->

            <button type="submit"
                    class="primary-btn">

                Register

            </button>

        </form>

    </div>



    <!-- Footer -->

    <jsp:include page="components/footer.jsp" />

</body>

</html>