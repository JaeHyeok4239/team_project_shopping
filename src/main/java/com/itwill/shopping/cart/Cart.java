package com.itwill.shopping.cart;

import com.itwill.shopping.product.Product;

/*CREATE TABLE cart(
		c_no                          		NUMBER(10)		 NULL ,
		p_no                          		NUMBER(10)		 NULL ,
		c_qty                         		NUMBER(10)		 NULL ,
		user_id                       		VARCHAR2(100)		 NULL 
);
*/

public class Cart {
	private int c_no;
	private int c_qty;
	//FK
	private String user_id;
	private Product product;
	
	public Cart() {
		// TODO Auto-generated constructor stub
	}
	public Cart(int c_no, int c_qty, String user_id, Product product) {
		super();
		this.c_no = c_no;
		this.c_qty = c_qty;
		this.user_id = user_id;
		this.product = product;
	}
	public int getC_no() {
		return c_no;
	}
	public void setC_no(int c_no) {
		this.c_no = c_no;
	}
	public int getC_qty() {
		return c_qty;
	}
	public void setC_qty(int c_qty) {
		this.c_qty = c_qty;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	public Product getProduct() {
		return product;
	}
	public void setProduct(Product product) {
		this.product = product;
	}
	
	@Override
	public String toString() {
		return "Cart [c_no=" + c_no + ", c_qty=" + c_qty + ", user_id=" + user_id + ", product=" + product + "]";
	}
	
	
	
	
}
