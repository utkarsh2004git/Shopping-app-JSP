<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>

<html>
    <body>
        
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
        %>
        
        <h1>View Product</h1>
        
        <table border="2" cellpadding="10">
            
            <tr>
                <td>Id</td>
                <td>Name</td>
                <td>Price</td>
            </tr>
        <%
            for(Product p: products){             
               out.println("<tr>");
               out.println("<td>"); out.println(p.getProdId());out.println("</td>");
               out.println("<td>"); out.println(p.getProdName());out.println("</td>");
               out.println("<td>"); out.println(p.getProdPrice()+" Rs");out.println("</td>");
               out.println("</tr>");
            }
        %>
        </table>
        
    </body>
</html>
