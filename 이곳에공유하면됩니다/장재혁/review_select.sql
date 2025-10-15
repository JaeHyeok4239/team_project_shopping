-- 모든 리뷰 조회
SELECT 
    re_no, 
    re_name, 
    re_content, 
    re_rating, 
    p_no
FROM 
    review
ORDER BY 
    re_no DESC;
    
-- 특정ㅇ 상품의 리뷰 조회
SELECT 
    re_no, 
    re_name, 
    re_content, 
    re_rating
FROM 
    review
WHERE 
    p_no = :p_no
ORDER BY 
    re_no DESC;