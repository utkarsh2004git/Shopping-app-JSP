
<html>
    <body>
        <%   
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String role = request.getParameter("role");
            
            session.setAttribute("username", username);
            session.setAttribute("role",role);
            if(role.equals("admin") && username.equals("admin") && password.equals("123")){

                response.sendRedirect("AdminPanel.jsp");
            }else if(role.equals("customer") && username.equals("utkarsh") && password.equals("123")){

                response.sendRedirect("Shopping.jsp");
            }else{
                out.println("Invalid credentials");
                RequestDispatcher disp = request.getRequestDispatcher("Login.jsp");
                disp.include(request, response);
            }
            
        %>
    </body>
</html>
