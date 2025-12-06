<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
String msg="";
try{
    int id=Integer.parseInt(request.getParameter("id"));
    Class.forName("com.mysql.cj.jdbc.Driver");
   Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/labdb?useSSL=false&serverTimezone=UTC",
    "root",
    ""
);
    PreparedStatement ps=con.prepareStatement("SELECT * FROM Customers WHERE CustomerId=?");
    ps.setInt(1,id);
    ResultSet rs=ps.executeQuery();
    if(rs.next()){
        msg=rs.getString("Name")+"<br>"+rs.getString("Address")+"<br>"+rs.getString("City")+"<br>"+rs.getString("State")+"<br>"+rs.getString("Zip")+"<br>Phone: "+rs.getString("Phone")+"<br><a href='mailto:"+rs.getString("Email")+"'>"+rs.getString("Email")+"</a>";
    }else msg="Customer ID "+id+" not found.";
    rs.close(); ps.close(); con.close();
}catch(Exception e){ msg="Error: "+e; }
out.print(msg);
%>
