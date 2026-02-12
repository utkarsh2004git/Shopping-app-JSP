<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>

<html>
    <body>
        
        
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
        %>
        
        <h1>Update Product</h1>
        <form action="UpdateProductSuccess.jsp" method="post">
            Enter product Id: <input type="text" name="prodId" required> 
            <br/>
            <br/>
            Enter product new Name: <input type="text" name="prodName">
            <br/>
            <br/>
            Enter product new Price: <input type="text" name="prodPrice">
            <br/>
            <br/>
            <input type="submit" value="Update Product" />
        </form>
    </body>
</html>
