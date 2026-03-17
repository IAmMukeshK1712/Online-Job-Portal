package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAO;
import com.DB.DBConnect;
import com.Entity.User;

@WebServlet("/update_profile")
public class UpdateUserServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			int id=Integer.parseInt(req.getParameter("id"));
			String name=req.getParameter("name");
			String qualification=req.getParameter("qua");
			String email =req.getParameter("email");
			String password=req.getParameter("ps");
			
			UserDAO dao= new UserDAO(DBConnect.getConn());
			
			User u= new User();
			u.setId(id);
			u.setName(name);
			u.setQualification(qualification);;
			u.setEmail(email);
			u.setPassword(password);
			
			boolean f=dao.updateUser(u);
			HttpSession session = req.getSession();
			if(f) {
				session.setAttribute("succMsg","Profile Updated Successfully" );
				resp.sendRedirect("home.jsp");
			}else {
				session.setAttribute("succMsg","Somthing wrong on server" );
				resp.sendRedirect("home.jsp");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	

}
