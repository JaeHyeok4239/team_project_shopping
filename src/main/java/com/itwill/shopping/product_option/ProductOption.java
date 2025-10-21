package com.itwill.shopping.product_option;

/*CREATE TABLE product_option(
		p_option                      		NUMBER(10)		 NULL ,
		op1                           		VARCHAR2(100)		 NULL ,
		op2                           		VARCHAR2(100)		 NULL ,
		op3                           		VARCHAR2(100)		 NULL ,
		op4                           		VARCHAR2(100)		 NULL ,
		p_no                          		NUMBER(10)		 NULL 
);

*/
public class ProductOption {
	private int p_option;
	private String op1;
	private String op2;
	private String op3;
	private String op4;
	private int p_no;
	
	public ProductOption() {
		
	}
	
	
	public ProductOption(int p_option, String op1, String op2, String op3, String op4, int p_no) {
		super();
		this.p_option = p_option;
		this.op1 = op1;
		this.op2 = op2;
		this.op3 = op3;
		this.op4 = op4;
		this.p_no = p_no;
	}
	
	

	public int getP_option() {
		return p_option;
	}
	public void setP_option(int p_option) {
		this.p_option = p_option;
	}
	public String getOp1() {
		return op1;
	}
	public void setOp1(String op1) {
		this.op1 = op1;
	}
	public String getOp2() {
		return op2;
	}
	public void setOp2(String op2) {
		this.op2 = op2;
	}
	public String getOp3() {
		return op3;
	}
	public void setOp3(String op3) {
		this.op3 = op3;
	}
	public String getOp4() {
		return op4;
	}
	public void setOp4(String op4) {
		this.op4 = op4;
	}
	public int getP_no() {
		return p_no;
	}
	public void setP_no(int p_no) {
		this.p_no = p_no;
	}
	
	@Override
	public String toString() {
		return "Product_Option [p_option=" + p_option + ", op1=" + op1 + ", op2=" + op2 + ", op3=" + op3 + ", op4="
				+ op4 + ", p_no=" + p_no + "]";
	}
  
	
	
}
	