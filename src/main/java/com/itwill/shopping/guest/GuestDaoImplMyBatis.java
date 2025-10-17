package com.itwill.shopping.guest;

import java.util.Date;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.shopping.mapper.GuestMapper;

public class GuestDaoImplMyBatis implements GuestDao{

	private SqlSessionFactory sqlSessionFactory;
	public GuestDaoImplMyBatis() throws Exception {
		this.sqlSessionFactory = new SqlSessionFactoryBuilder()
				.build(Resources.getResourceAsStream("mybatis-config.xml"));
	}
	public int insert(Guest guest) throws Exception {
		int insertRowCount = sqlSessionFactory.openSession(true).getMapper(GuestMapper.class).insert(guest);
		return guest.getGuestNo();
	}

	public int update(Guest guest) throws Exception {
		return sqlSessionFactory
					.openSession(true)
						.getMapper(GuestMapper.class)
							.update(guest);
	}

	public int delete(int guestNo) throws Exception {
		return sqlSessionFactory
					.openSession(true)
						.getMapper(GuestMapper.class)
							.delete(guestNo);
	}

	public Guest findByGuestNo(int guestNo) throws Exception {
		return sqlSessionFactory
					.openSession(true)
						.getMapper(GuestMapper.class)
							.findByGuestNo(guestNo);
	}
	

	public List<Guest> findByAll() throws Exception{
		return sqlSessionFactory
					.openSession(true)
						.getMapper(GuestMapper.class)
							.findByAll();
	}
	/**********************************
	 방명록 이름,제목,내용,날짜 로검색
	***********************************/
    public List<Guest> findByGuestName(String guestName) throws Exception{
	    	return sqlSessionFactory
					.openSession(true)
						.getMapper(GuestMapper.class)
							.findByGuestName(guestName);
    }
    public List<Guest> findByGuestTitle(String guestTitle) throws Exception{
     	return sqlSessionFactory
				.openSession(true)
					.getMapper(GuestMapper.class)
						.findByGuestTitle(guestTitle);
    }
	public List<Guest> findByGuestContent(String guestContent) throws Exception{
		return sqlSessionFactory
				.openSession(true)
					.getMapper(GuestMapper.class)
						.findByGuestContent(guestContent);
	}
	public List<Guest> findByGuestDate(Map<String, Date> paramDateMap) throws Exception{
		return sqlSessionFactory
				.openSession(true)
					.getMapper(GuestMapper.class)
						.findByGuestDate(paramDateMap);
	}
	
}
