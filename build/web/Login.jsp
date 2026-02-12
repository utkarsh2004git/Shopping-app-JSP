
<html>
    <body>
        <form action="Check.jsp" method="post">
            Username: <input type="text" name="username" required /> <br/> 
            <br/>
            Password: <input type="text" name="password" required/> <br/>
            <br/>
            Select role:
            <input type="radio" name="role" id="admin" value="admin" required/>
            <label for="admin">Admin</label>
            <input type="radio" name="role" id="customer" value="customer" required/>
            <label for="customer">Customer</label>
            <br/>
            <input type="submit" name="b1" value="SignIn"/> <br/>
        </form>
    </body>
</html>
