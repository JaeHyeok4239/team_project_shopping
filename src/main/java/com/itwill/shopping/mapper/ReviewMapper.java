package com.itwill.shopping.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import com.itwill.shopping.review.Review;

public interface ReviewMapper {
	
	
	@Insert("insert into review(re_no,re_name,re_content,re_rating,p_no) values(review_re_no_seq.NEXTVAL,#{re_name},#{re_content},#{re_rating},#{p_no})")
	public int insertByReview(Review review);
	
	
	
	//public int deleteByReviewNo(int re_no);
	//public int updateByReviewNo(Review review);
	@Select("select * from review")
	public List<Review> selectByAll();
	//public List<Review> findByProduct(int p_no);
	
	
	
	@Select("select * from review where p_no = #{p_no} ")
	public List<Review> selectByProductNo(@Param("p_no") int p_no);
	
	
	
	
	
	//@Select("select * from review where re_no =#{re_no}")
	//public Review findByNo(int re_no);
}
