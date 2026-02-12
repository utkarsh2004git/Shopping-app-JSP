<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>
<html>
    <body>

        
                   
        <%
            List<Product> products = (List<Product>)session.getAttribute("products");
            String id = (String)request.getParameter("prodId");
            boolean found = false; 
            int price=0;
            String name="";
            for(Product p:products){
                if(p.getProdId().equals(id)){
                   name = p.getProdName();
                   price = p.getProdPrice();
                   break;
                }
            }
            
            
            if(!request.getParameter("prodName").equals("")){
                 name = (String)request.getParameter("prodName");
            }
            if(!request.getParameter("prodPrice").equals("")){
                price = Integer.parseInt(request.getParameter("prodPrice"));
            }
            for(Product p:products){
                if(p.getProdId().equals(id)){
                   p.setProdName(name);
                   p.setProdPrice(price);
                   found= true;
                   break;
                }
            }
            if(found){
                out.println("<h1>Product Updated Succesfully</h1>");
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
