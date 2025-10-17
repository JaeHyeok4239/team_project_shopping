package com.itwill.shopping.guest;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class GuestServiceImpl implements GuestService{
		private GuestDao guestDao;
		public GuestServiceImpl() throws Exception{
			this.guestDao=new GuestDaoImplMyBatis();
		}
		
		/*
		 * 방명록쓰기
		 */
		@Override
		public int guestWrite(Guest guest) 
				throws Exception{
			/*
			<< GuestDao객체사용>>
			*/
			return guestDao.insert(guest);
		}
		/*
		 * 방명록번호로 1개보기
		 */
		@Override
		public Guest guestDetail(int guest_no) throws Exception{
			return guestDao.findByGuestNo(guest_no);
		}
		/*
		 * 방명록번호로삭제
		 */
		@Override
		public int guestDelete(int guest_no) 
				throws Exception{
			return guestDao.delete(guest_no);
		}
		/*
		 * 방명록 리스트보기
		 */
		@Override
		public List<Guest> guestList()throws Exception {
			return guestDao.findByAll();
		}
		/*
		 * 방명록수정
		 */
		@Override
		public int guestUpdate(Guest guest) throws Exception{
			return guestDao.update(guest);
		}
		
		
		/**********************************
		 방명록 이름,제목,내용,날짜 로검색
		***********************************/
		public List<Guest> findByGuest(int searchType,String searchString,String searchDate1,String searchDate2)throws Exception{
			List<Guest> guestList=new ArrayList<Guest>();
			switch (searchType) {
			case GuestService.GUEST_SEARCH_BY_ALL:
				guestList = guestDao.findByAll();
				break;
			case GuestService.GUEST_SEARCH_BY_NAME:
				guestList=guestDao.findByGuestName(searchString);
				break;
			case GuestService.GUEST_SEARCH_BY_TITLE:
				guestList=guestDao.findByGuestTitle(searchString);
				break;
			case GuestService.GUEST_SEARCH_BY_CONTENT:
				guestList=guestDao.findByGuestContent(searchString);
				break;
			case GuestService.GUEST_SEARCH_BY_DATE:
				Map<String, Date> dateParameterMap=new HashMap<>();
				Date date1 =new SimpleDateFormat("yyyy-MM-dd").parse(searchDate1);
				Date date2 =new SimpleDateFormat("yyyy-MM-dd").parse(searchDate2);
				dateParameterMap.put("searchDate1", date1);
				dateParameterMap.put("searchDate2", date2);
				guestList=guestDao.findByGuestDate(dateParameterMap);
				break;
			}
			return guestList;
		}
		
	
		
		
		
	}