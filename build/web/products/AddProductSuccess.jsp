<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>
<html>
    <body>

        <h1>Product Added Succesfully</h1>
                   
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
            
            String id = (String)request.getParameter("prodId");
            String name = (String)request.getParameter("prodName");
            int price = Integer.parseInt(request.getParameter("prodPrice"));
            
            products.add(new Product(id,name,price));
            session.setAttribute("products", products);   
            
        %>
        
        <button>
            <a href="/JSP_ShoppingApp/AdminPanel.jsp">Go To Admin Panel</a>
        </button>

    </body>
</html>
