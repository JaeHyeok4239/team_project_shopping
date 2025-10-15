package com.itwill.shopping.review;

public class Review {
/*	
	CREATE TABLE review(
			re_no                         		NUMBER(10)		 NULL ,
			re_name                       		VARCHAR2(100)		 NULL ,
			re_content                    		VARCHAR2(500)		 NULL ,
			re_rating                     		NUMBER(10)		 NULL ,
			p_no                          		NUMBER(10)		 NULL 
	);

*/
	
	
	    private int re_no;
	    private String re_name;
	    private String re_content;
	    private int re_rating;
	    private int p_no;

	    public Review() {}

	    public Review(int re_no, String re_name, String re_content, int re_rating, int p_no) {
	        this.re_no = re_no;
	        this.re_name = re_name;
	        this.re_content = re_content;
	        this.re_rating = re_rating;
	        this.p_no = p_no;
	    }

	    public int getRe_no() {
	        return re_no;
	    }

	    public void setRe_no(int re_no) {
	        this.re_no = re_no;
	    }

	    public String getRe_name() {
	        return re_name;
	    }

	    public void setRe_name(String re_name) {
	        this.re_name = re_name;
	    }

	    public String getRe_content() {
	        return re_content;
	    }

	    public void setRe_content(String re_content) {
	        this.re_content = re_content;
	    }

	    public int getRe_rating() {
	        return re_rating;
	    }

	    public void setRe_rating(int re_rating) {
	        this.re_rating = re_rating;
	    }

	    public int getP_no() {
	        return p_no;
	    }

	    public void setP_no(int p_no) {
	        this.p_no = p_no;
	    }

	    @Override
	    public String toString() {
	        return "Review [re_no=" + re_no + ", re_name=" + re_name + ", re_content=" + re_content
	                + ", re_rating=" + re_rating + ", p_no=" + p_no + "]";
	    }
	}

