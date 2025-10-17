package com.itwill.shopping.guest;

import java.util.List;

public interface GuestService {

	int GUEST_SEARCH_BY_ALL = 0;
	
	int GUEST_SEARCH_BY_NAME = 1;
	int GUEST_SEARCH_BY_TITLE = 2;
	int GUEST_SEARCH_BY_CONTENT = 3;
	int GUEST_SEARCH_BY_DATE = 4;

	/*
	 * 방명록쓰기
	 */
	int guestWrite(Guest guest) throws Exception;

	/*
	 * 방명록번호로 1개보기
	 */
	Guest guestDetail(int guest_no) throws Exception;

	/*
	 * 방명록번호로삭제
	 */
	int guestDelete(int guest_no) throws Exception;

	/*
	 * 방명록 리스트보기
	 */
	List<Guest> guestList() throws Exception;

	/*
	 * 방명록수정
	 */
	int guestUpdate(Guest guest) throws Exception;
	
	/**********************************
	 방명록 이름,제목,내용,날짜 로검색
	***********************************/
	List<Guest> findByGuest(int searchType,String searchString,String searchDate1,String searchDate2)throws Exception;

}