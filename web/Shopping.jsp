<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>
<html>
    <body>
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
        %>
        <h1>Shopping page</h1>
        <form action="Calculate.jsp" method="post">
            <table border="2" cellpadding="10">
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Qty</th>
                </tr>
            <%
                for(Product p: products){             
                   out.println("<tr>");
                   out.println("<td>"); out.println(p.getProdId());out.println("</td>");
                   out.println("<td>"); out.println(p.getProdName());out.println("</td>");
                   out.println("<td>"); out.println(p.getProdPrice()+" Rs");out.println("</td>");
                   out.println("<td>"); out.println("<input type='text' name= '"+p.getProdId()+"_qty'" );out.println("</td>");

                   out.println("</tr>");
                }
            %>
            </table>
            <br/>
            <button type="submit">
                Purchase
            </button>
        </form>
    </body>
</html>
