package com.itwill.shopping.cart;

import java.util.List;
import java.util.Optional;

public interface CartDao {

    /**
     * (userId, productNo) 레코드 존재 여부
     * @return true(존재), false(없음)
     */
    boolean existsByUserIdAndProductNo(String user_id, int p_no);

    /**
     * 행 추가(신규 담기)
     * @return 영향 행 수 (보통 1)
     */
    int insert(String user_id, int p_no, int c_qty);

    /**
     * 수량 가산 (상품 상세에서 "추가" 의미라면)
     * @return 영향 행 수 (보통 1)
     */
    int increaseQtyByProductNo(String user_id, int p_no, int c_qty);

    /**
     * 수량 설정 (카트 화면에서 직접 수량 입력/수정 시)
     * @return 영향 행 수 (보통 1)
     */
    int updateQtyByCartNo(int c_no, int c_qty);

    /**
     * 사용자 장바구니 목록 (정렬 기준: cartNo ASC)
     */
    List<Cart> findByUserId(String user_id);

    /**
     * PK로 단건 조회
     */
    Optional<Cart> findByCartNo(int c_no);

    /**
     * 단품 삭제
     */
    int deleteByCartNo(int c_no);

    /**
     * 사용자 장바구니 비우기
     */
    int deleteByUserId(String user_id);

	int countByProductNo(String sUserId, int p_no);
}
