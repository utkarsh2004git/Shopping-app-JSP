<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>

<html>

    <body>
                
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
            int total = 0;
            
            for(Product p:products){
                if(!request.getParameter(p.getProdId()+"_qty").equals("")){
                    total+= p.getProdPrice()*Integer.parseInt(request.getParameter(p.getProdId()+"_qty"));
                }
            }
            
            session.setAttribute("total", total);
            response.sendRedirect("PrintBill.jsp");
        %>
        
    </body>
</html>
