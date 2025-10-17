package com.itwill.shopping.review;

import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.shopping.mapper.ReviewMapper;

public class ReviewDaoImplMybatis implements ReviewDao{
	
	private SqlSessionFactory sqlSessionFactory;
	
	public ReviewDaoImplMybatis() throws Exception{
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}

	
	
	@Override
	public int insertByReview(Review review) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.insertByReview(review);
		sqlSession.close();
		return rowCount;
	}
/*
	@Override
	public int deleteByReviewNo(int re_no) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.deleteByReviewNo(re_no);
		sqlSession.close();
		return rowCount;
	}

	@Override
	public int updateByReviewNo(Review review) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		int rowCount = reviewMapper.updateByReviewNo(review);
		sqlSession.close();
		return rowCount;
	}
	*/

	@Override
	public List<Review> selectByAll() throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		List<Review> reviewList = reviewMapper.selectByAll();
		sqlSession.close();
		return reviewList;
	}

	@Override
	public List<Review> selectByProductNo(int p_no) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		List<Review> reviewList = reviewMapper.selectByProductNo(p_no);
		sqlSession.close();
		return reviewList;
	}
/*
	@Override
	public Review findByNo(int re_no) throws Exception {
		SqlSession sqlSession = sqlSessionFactory.openSession(true);
		ReviewMapper reviewMapper = sqlSession.getMapper(ReviewMapper.class);
		Review review = reviewMapper.findByNo(re_no);
		sqlSession.close();
		return review;
		
	}
	*/
}
