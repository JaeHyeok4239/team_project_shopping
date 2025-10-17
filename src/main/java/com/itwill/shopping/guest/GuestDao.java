package com.itwill.shopping.guest;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;

public interface GuestDao {

	int insert(Guest guest) throws Exception;

	int update(Guest guest) throws Exception;

	int delete(int guestNo) throws Exception;

	Guest findByGuestNo(int guestNo) throws Exception;
	List<Guest> findByAll() throws Exception;
	
	/**********************************
	 방명록 이름,제목,내용,날짜 로검색
	***********************************/
	List<Guest> findByGuestName(String guestName) throws Exception;
	List<Guest> findByGuestTitle(String guestTitle) throws Exception;
	List<Guest> findByGuestContent(String guestContent) throws Exception;
	List<Guest> findByGuestDate(Map<String, Date> paramDateMap) throws Exception;
	/*******************************************/
}