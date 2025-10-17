package com.itwill.shopping.review;

import java.util.List;



public class ReviewService {
	private ReviewDao reviewDao;
	public ReviewService() throws Exception{
		
		reviewDao=new ReviewDaoImplMybatis();
	}
	/*
	 * 전체상품보기
	 */
	public List<Review> reviewList() throws Exception{
			return reviewDao.selectByAll();
	}
	/*
	 * 상품상세보기
	 */
	public int reviewInsert(Review review) throws Exception{
		return reviewDao.insertByReview(review);
	}
	public List<Review> reviewListByProductNo(int p_no) throws Exception {
	    return reviewDao.selectByProductNo(p_no);
	}
	
}



