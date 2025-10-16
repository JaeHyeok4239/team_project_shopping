<%@page import="com.itwill.shopping.cart.CartService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@include file="login_check.jspf"%>       
<%
       if(request.getMethod().equalsIgnoreCase("GET")){
       		response.sendRedirect("product_list.jsp");
       		return;
       	}
       	/*
       	1.파라메타받기(cart_qty,p_no)
       	2.장바구니에 제품을담고 cart_view.jsp로redirection
       	*/
       	try{
       	String cart_qtyStr=request.getParameter("c_qty");
       	String cart_qty2Str=request.getParameter("c_qty");
       	String p_noStr=request.getParameter("p_no");
       	CartService cartService=new CartService();
       	cartService.addCart(sUserId,Integer.parseInt(p_noStr),Integer.parseInt(cart_qtyStr));
       	}catch(Exception e){
       	 out.println("오류 발생: " + e.getMessage());
       	}
       	finally{
       	String referer=request.getHeader("referer");
    	response.sendRedirect(referer);
       	}
       	/*
       	response.sendRedirect("cart_view.jsp");
       	response.sendRedirect("cart_view_select.jsp");
       	response.sendRedirect("cart_view_select_update_qty.jsp");
       	response.sendRedirect("cart_view_select_update_qyt_all_check_delete_image.jsp");
       	*/
       %>