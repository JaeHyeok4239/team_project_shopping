package com.itwill.shopping.review;

import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

public class ReviewDaoImplMybatis implements ReviewDao{
	
	private SqlSessionFactory sqlSessionFactory;
	
	public ReviewDaoImplMybatis() throws Exception{
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybais-config.xml"));
	}

	
	
	@Override
	public int insertByReview(Review review) throws Exception {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public int deleteByReviewNo(int re_no) throws Exception {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public int updateByReviewNo(Review review) throws Exception {
		// TODO Auto-generated method stub
		return 0;
	}

	@Override
	public List<Review> selectByAll() throws Exception {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<Review> findByProduct(int p_no) throws Exception {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<Review> findByNo(int re_no) throws Exception {
		// TODO Auto-generated method stub
		return null;
	}

}
