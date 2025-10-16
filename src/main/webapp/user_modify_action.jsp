<%@page import="com.itwill.shopping.user.UserService"%>
<%@page import="com.itwill.shopping.user.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="login_check.jspf" %>     
<%
	if(request.getMethod().equals("GET")){
		response.sendRedirect("user_modify_form.jsp");
		return;
	}
	try{
		request.setCharacterEncoding("UTF-8");
		String password=request.getParameter("password");
		String name=request.getParameter("name");
		String birth=request.getParameter("birth");
		String phone_no=request.getParameter("phone_no");
		String gender=request.getParameter("gender");
		User user=new User(sUserId,password,name,birth,phone_no,gender);
		UserService userService=new UserService();
		int updateRowCount=userService.update(user);
		
		response.sendRedirect("user_view.jsp");
	}catch(Exception e){
		e.printStackTrace();
		response.sendRedirect("user_error.jsp");
	}
	
%>






