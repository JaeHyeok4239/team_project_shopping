package com.itwill.shopping.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Select;

import com.itwill.shopping.review.Review;

public interface ReviewMapper {
	public int insertByReview(Review review);
	//public int deleteByReviewNo(int re_no);
	//public int updateByReviewNo(Review review);
	@Select("select * from review")
	public List<Review> selectByAll();
	//public List<Review> findByProduct(int p_no);
	
	
	//@Select("select * from review where re_no =#{re_no}")
	//public Review findByNo(int re_no);
}
