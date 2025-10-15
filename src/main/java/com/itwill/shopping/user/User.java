package com.itwill.shopping.user;

import java.util.List;

import com.itwill.shopping.cart.Cart;
import com.itwill.shopping.order.Order;


/*
 *  사용자관리를 위하여 필요한 도메인클래스(VO,DTO)
 *  USERINFO 테이블의 각컬럼에해당하는 멤버를 가지고있다
 */

public class User {
	/*
	 * =================================== 
	 * 이름 		널? 		유형
	 * =================================== 
	 * USERID 	NOT NULL VARCHAR2(100) 
	 * PASSWORD	NOT NULL VARCHAR2(100) 
	 * NAME 	NOT NULL VARCHAR2(200) 
	 * EMAIL 			 VARCHAR2(300)
	 * ===================================
	 */
	private String user_id;
	private String password;
	private String name;
	private String birth;
	private String phone_no;
	private String gender;
	
	// 필요하면 가져와야함
	private List<Order> orderList;
	private List<Cart> cartList;
	public User() {
		// TODO Auto-generated constructor stub
	}
	
	
	
	public User(String user_id, String password, String name, String birth, String phone_no, String gender) {
		super();
		this.user_id = user_id;
		this.password = password;
		this.name = name;
		this.birth = birth;
		this.phone_no = phone_no;
		this.gender = gender;

	}


	public String getUser_id() {
		return user_id;
	}


	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getBirth() {
		return birth;
	}


	public void setBirth(String birth) {
		this.birth = birth;
	}


	public String getPhone_no() {
		return phone_no;
	}


	public void setPhone_no(String phone_no) {
		this.phone_no = phone_no;
	}


	public String getGender() {
		return gender;
	}


	public void setGender(String gender) {
		this.gender = gender;
	}


	public List<Order> getOrderList() {
		return orderList;
	}


	public void setOrderList(List<Order> orderList) {
		this.orderList = orderList;
	}


	public List<Cart> getCartList() {
		return cartList;
	}


	public void setCartList(List<Cart> cartList) {
		this.cartList = cartList;
	}


	/*
	 *패쓰워드 일치여부 검사 
	 */
	public boolean isMatchPassword(String password){
		boolean isMatch=false;
		if(this.password.equals(password)){
			isMatch=true;
		}
		return isMatch;
	}


	@Override
	public String toString() {
		return "User [user_id=" + user_id + ", password=" + password + ", name=" + name + ", birth=" + birth
				+ ", phone_no=" + phone_no + ", gender=" + gender + ", orderList=" + orderList + ", cartList="
				+ cartList + "]";
	}
	
	

}







