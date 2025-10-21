<%@page import="java.net.URLEncoder"%>
<%@page import="com.itwill.shopping.user.User"%>
<%@page import="com.itwill.shopping.user.PasswordMismatchException"%>
<%@page import="com.itwill.shopping.user.UserNotFoundException"%>
<%@page import="com.itwill.shopping.user.UserService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	if(request.getMethod().equalsIgnoreCase("GET")){
		String ret = request.getParameter("returnUrl");
		if(ret == null) ret = "";
		response.sendRedirect("user_login_form.jsp?returnUrl=" + URLEncoder.encode(ret, "UTF-8"));
		return;
	}
	String userId=null;
	String password=null;
	try{
		userId=request.getParameter("user_id");
		password=request.getParameter("password");
		String returnUrl = request.getParameter("returnUrl");
		UserService userService=new UserService();
		User loginUser = userService.login(userId, password);
		session.setAttribute("sUserId", loginUser.getUser_id());
		session.setAttribute("sUser", loginUser);
		
		if(returnUrl != null && !returnUrl.isEmpty()) {
			response.sendRedirect(returnUrl);
		} else {
			response.sendRedirect(request.getContextPath() + "/shopping_main.jsp");
		}
		
		
		
	}catch(UserNotFoundException e){
		/*********************case3[forward]****************/
		request.setAttribute("msg1", e.getMessage());
		request.setAttribute("fuser",new User(userId,password,"","","",""));
		RequestDispatcher rd=
				request.getRequestDispatcher("user_login_form.jsp");
		rd.forward(request, response);
		/***********************************/
		/***************case1[redirect]****************
		response.sendRedirect("user_login_form.jsp?msg1="+URLEncoder.encode(e.getMessage(), "UTF-8"));
		************************************/
		/*****************case2[정상응답]**********************
		out.println("<script>");
		out.println("alert('"+e.getMessage()+"');");
		out.println("location.href='user_login_form.jsp';");
		out.println("</script>");
		********************************************/
		
	}catch(PasswordMismatchException e){
		
		/*********************case3[forward]****************/
		request.setAttribute("msg2", e.getMessage());
		request.setAttribute("fuser",new User(userId,password,"","","",""));
		RequestDispatcher rd=
				request.getRequestDispatcher("user_login_form.jsp");
		rd.forward(request, response);
		/***********************************/
		/***************case1[redirect]****************
		response.sendRedirect("user_login_form.jsp?msg2="+URLEncoder.encode(e.getMessage(), "UTF-8"));
		************************************/
		/*****************case2[정상응답]********************
		out.println("<script>");
		out.println("alert('"+e.getMessage()+"');");
		out.println("location.href='user_login_form.jsp';");
		out.println("</script>");
		********************************************/
	}catch(Exception e){
		e.printStackTrace();
		
		RequestDispatcher rd=
				request.getRequestDispatcher("user_error.jsp");
		rd.forward(request, response);
		
	}
%>








