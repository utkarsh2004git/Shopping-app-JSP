<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>

<html>
    <body>
        
        
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
        %>
        
        <h1>Add Product</h1>
        <form action="AddProductSuccess.jsp" method="post">
            Enter product Id: <input type="text" name="prodId"> 
            <br/>
            <br/>
            Enter product Name: <input type="text" name="prodName">
            <br/>
            <br/>
            Enter product Price: <input type="text" name="prodPrice">
            <br/>
            <br/>
            <input type="submit" value="Add Product" />
        </form>
    </body>
</html>
