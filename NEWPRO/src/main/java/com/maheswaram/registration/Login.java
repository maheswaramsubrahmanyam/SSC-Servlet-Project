package com.maheswaram.registration;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class Login
 */
@WebServlet("/login")
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String uname = request.getParameter("username");
		
		String upassword = request.getParameter("password");
//		RequestDispatcher dispatcher =null;
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			
			e.printStackTrace();
		}
		try {
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/COMPANY","root","Subbu@2004");
			PreparedStatement psms = con.prepareStatement("SELECT * FROM users WHERE EMAIL_ID=? AND USER_PASSWORD=?");
			psms.setString(1, uname);
			psms.setString(2, upassword);
			
			ResultSet rs = psms.executeQuery();
			if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("email", rs.getString("EMAIL_ID"));
                session.setAttribute("role", rs.getString("role")); 


                response.sendRedirect("index.jsp");
            } else {
                request.setAttribute("status", "failed");
                RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
                rd.forward(request, response);
            }

            con.close();


		} catch (SQLException e) {
			e.printStackTrace();
		}

	}
}
