/**********************************
방명록 이름,제목,내용,날짜 로검색
***********************************/
function formatDateToYYYYMMDD(date) {
  const year = date.getFullYear();
  const month = (date.getMonth() + 1).toString().padStart(2, '0'); // Months are 0-indexed, so add 1
  const day = date.getDate().toString().padStart(2, '0');
  return `${year}-${month}-${day}`;
}
function guestSearchList() {
	if (document.searchform.searchType.selectedIndex!==4 && document.searchform.searchString.value === '') {
		alert('검색어를 입력하세요.');
		document.searchform.searchString.focus();
		return;
	}else{
		if(document.searchform.searchType.selectedIndex === 4 && (document.searchform.searchDate1.value==='' || document.searchform.searchDate2.value==='')){
			alert('검색날짜를 입력하세요.');
			document.searchform.searchDate1.focus();
		}
		console.log(document.searchform.searchDate1.value);
		console.log(document.searchform.searchDate2.value);
		const searchDate1 = new Date(document.searchform.searchDate1.value); 
		const searchDate2 = new Date(document.searchform.searchDate2.value); 
		if(searchDate1.getTime() > searchDate2.getTime()){
			alert('검색시작일이 종료일보다클수없습니다.');
			document.searchform.searchDate1.focus();
			return;
		}

	}
	document.searchform.method = 'GET';
	document.searchform.action = 'guest_search_list.jsp';
	document.searchform.submit();
}
function searchTypeSelect(selectType){
	console.log(document.searchform.searchType.selectedIndex);
	console.log(document.searchform.searchType.options[document.searchform.searchType.selectedIndex].text);
	if(selectType==4){
		document.searchform.searchString.style.display='none';
		document.searchform.searchDate1.style.display='block';
		document.searchform.searchDate2.style.display='block';
		//document.searchform.searchDate1.value=formatDateToYYYYMMDD(new Date());
		//document.searchform.searchDate2.value=formatDateToYYYYMMDD(new Date());
		
	}else{
		document.searchform.searchString.style.display='block';
		document.searchform.searchDate1.style.display='none';
		document.searchform.searchDate2.style.display='none';
	}
}

function guestCreate() {
	if (document.f.guest_name.value === '') {
		alert('이름을 입력하세요.');
		document.f.guest_name.focus();
		return;
	}
	if (document.f.guest_email.value === '') {
		alert('이메일을 입력하십시요.');
		document.f.guest_email.focus();
		return;
	}
	if (document.f.guest_homepage.value === '') {
		alert('홈페이지를 입력하십시요.');
		document.f.guest_homepage.focus();
		return;
	}
	if (document.f.guest_title.value === '') {
		alert('제목을 입력하십시요.');
		document.f.guest_name.focus();
		return;
	}
	if (document.f.guest_content.value === '') {
		alert('내용을 입력하십시요.');
		document.f.guest_name.focus();
		return;
	}

	document.f.method = 'POST';
	document.f.action = 'guest_write_action.jsp';
	document.f.submit();
	return;
}
function guestList() {
	window.location.href = 'guest_list.jsp';
}

function guestCreateForm() {
	location.href = 'guest_write_form.jsp';
}
function guestRemove() {
	if (confirm("정말 삭제하시겠습니까?")) {
		document.f.method = 'POST';
		document.f.action = 'guest_remove_action.jsp';
		document.f.submit();

	}

}
function guestModifyForm() {
	document.f.method = 'POST';
	document.f.action = 'guest_modify_form.jsp'
	document.f.submit();
}
function guestModify() {
	if (document.f.guest_name.value === '') {
		alert('이름을 입력하세요.');
		document.f.guest_name.focus();
		return;
	}
	if (document.f.guest_email.value === '') {
		alert('이메일을 입력하십시요.');
		document.f.guest_email.focus();
		return;
	}
	if (document.f.guest_homepage.value === '') {
		alert('홈페이지를 입력하십시요.');
		document.f.guest_homepage.focus();
		return;
	}
	if (document.f.guest_title.value === '') {
		alert('제목을 입력하십시요.');
		document.f.guest_name.focus();
		return;
	}
	if (document.f.guest_content.value === '') {
		alert('내용을 입력하십시요.');
		document.f.guest_name.focus();
		return;
	}
	
	/*
	포스트방식으로  
	guest_modify_action.jsp로  
	폼.submit() 요청 
	*/
	document.f.method='POST';
	document.f.action='guest_modify_action.jsp';
	document.f.submit();
	
}















