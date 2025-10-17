package com.itwill.shopping.review;

import java.util.List;


public interface ReviewDao {
	//리뷰 작성
	public int insertByReview(Review review) throws Exception;
	//리뷰 삭제
	//public int deleteByReviewNo(int re_no) throws Exception;
	//리뷰 수정
	//public int updateByReviewNo(Review review) throws Exception;
	//리뷰 전체 조회
	public List<Review> selectByAll() throws Exception;
	
	//상품의 리뷰 조회
//	public List<Review> findByProduct(int p_no) throws Exception;
	
	
	//상품 번호로 리뷰 조회
	//public Review findByNo(int re_no) throws Exception;
	
	public List<Review> selectByProductNo(int p_no) throws Exception;
	
	
	
	

}
