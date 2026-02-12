<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>

<html>
    <body>
        
        
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
        %>
        
        <h1>Delete Product</h1>
        <form action="DeleteProductSuccess.jsp" method="post">
            Enter product Id: <input type="text" name="prodId"> 
            <br/>
            <br/>

            <input type="submit" value="Delete Product" />
        </form>
    </body>
</html>
