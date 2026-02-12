<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>
<html>
    <body>

                   
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
            
            String id = (String)request.getParameter("prodId");
            boolean found = false; 
            for(Product p:products){
                if(p.getProdId().equals(id)){
                    products.remove(p);
                    found=true;
                    break;
                }
            }
            if(found){
                out.println("<h1>Product Deleted Succesfully</h1>");
            }else{
                out.println("<h1>Product Not Found</h1>");
            }
            session.setAttribute("products", products);   
            
        %>
        
        <button>
            <a href="/JSP_ShoppingApp/AdminPanel.jsp">Go To Admin Panel</a>
        </button>

    </body>
</html>
