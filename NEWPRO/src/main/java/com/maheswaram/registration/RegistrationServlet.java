package com.maheswaram.registration;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
//		
//		Connection conn = DriverManager
		String uname = request.getParameter("name");
		String uemail = request.getParameter("email");
		String upass = request.getParameter("pass");
		String ucontact = request.getParameter("contact");
		String role = request.getParameter("role");
		RequestDispatcher dispatcher = null;
		Connection conn = null;
//		PrintWriter out = response.getWriter();
//		out.print(uname);
//		out.print(uemail);
//		out.print(upass);
//		out.print(ucontact);
		try 
		{
			Class.forName("com.mysql.cj.jdbc.Driver");
			 conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/COMPANY","root","Subbu@2004");
			PreparedStatement psms = conn.prepareStatement("INSERT INTO users(USER_NAME,USER_PASSWORD,EMAIL_ID,MOBILE_NO,role) VALUES(?,?,?,?,?)");
			psms.setString(1, uname);
			psms.setString(2, upass);
			psms.setString(3, uemail);
			psms.setString(4, ucontact);
			psms.setString(5, role);
			int rowCount =  psms.executeUpdate();
			if (rowCount >0) 
			{
				request.setAttribute("status","success");
				dispatcher = request.getRequestDispatcher("registration.jsp");

		    }
			else {
		    	 request.setAttribute("status", "failed");
		     }
			dispatcher.forward(request,response);
			
	    }
		catch (Exception e)
		{
			e.printStackTrace();
		}
		finally 
		{
			try {
				conn.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
	}
}
