<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="model.Product"%>

<html>
    <body>
        <%
            List<Product> products = (List<Product>) session.getAttribute("products");
            if(products == null){
                products = new ArrayList<Product>();
                products.add(new Product("P101","Mobile",10000));
                products.add(new Product("P102","Laptop",20000));
                products.add(new Product("P103","Machine",50000));
                products.add(new Product("P104","MAC",70000));
                session.setAttribute("products", products);
            }
        %>
        
        <h1>Admin Panel</h1>
        <div>
            Add Product : <a href="products/AddProduct.jsp"><button>Go</button></a>
        </div>
        <br/>
        <div>
            View Product : <a href="products/ViewProduct.jsp"><button>Go</button></a>
        </div>
        <br/>
        <div>
            Update Product : <a href="products/UpdateProduct.jsp"><button>Go</button></a>
        </div>
        <br/>
        <div>
            Delete Product : <a href="products/DeleteProduct.jsp"><button>Go</button></a>
        </div>
        <br/>
    </body>
</html>
