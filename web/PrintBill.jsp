
<html>

    <body>
        <h1>Thank You! 
            <%= session.getAttribute("username") %>
        </h1>
        <h1>Your Bill = 
            <%= session.getAttribute("total")  %> Rs only
        </h1>
    </body>
</html>
