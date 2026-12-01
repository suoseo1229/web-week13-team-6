-- Locally created demonstration data; not recovered textbook records.

INSERT INTO t_shopping_member (member_id, member_pw, member_name, member_gender, member_birth_y, member_birth_m, member_birth_d, member_birth_gn, hp1, hp2, hp3, email1, email2, zipcode, roadAddress, jibunAddress, namujiAddress) VALUES ('lee', '1212', '실습회원', '남', '2000', '1', '1', '양력', '010', '0000', '0000', 'lee', 'example.com', '00000', '실행 확인용 주소', '실행 확인용 주소', '테스트');

INSERT INTO t_shopping_member (member_id, member_pw, member_name, member_gender, member_birth_y, member_birth_m, member_birth_d, member_birth_gn, hp1, hp2, hp3, email1, email2, zipcode, roadAddress, jibunAddress, namujiAddress) VALUES ('admin', '1212', '실습관리자', '남', '2000', '1', '1', '양력', '010', '0000', '0000', 'admin', 'example.com', '00000', '실행 확인용 주소', '실행 확인용 주소', '테스트');

INSERT INTO t_shopping_goods (goods_id, goods_sort, goods_title, goods_writer, goods_publisher, goods_price, goods_sales_price, goods_point, goods_published_date, goods_total_page, goods_isbn, goods_delivery_price, goods_delivery_date, goods_status, goods_writer_intro, goods_intro, goods_contents_order, goods_publisher_comment, goods_recommendation) VALUES (9001, '컴퓨터와 인터넷', '실행 확인용 도서 1', '실습용 저자', '실습용 출판사', 20000, 18000, 900, TRUNC(SYSDATE), 300, 'LOCAL-SAMPLE-1', '0', TRUNC(SYSDATE)+2, 'bestseller', '자동 생성된 실습용 소개입니다.', '원본 교재 데이터가 아닌 로컬 실행 확인용 상품입니다.', '1. 환경 설정 2. 실행 확인', '실행 확인용 상품', '실습용');

INSERT INTO t_goods_detail_image (image_id, goods_id, fileName, fileType, reg_id) VALUES (9001, 9001, 'local-sample.png', 'main_image', 'admin');

INSERT INTO t_shopping_goods (goods_id, goods_sort, goods_title, goods_writer, goods_publisher, goods_price, goods_sales_price, goods_point, goods_published_date, goods_total_page, goods_isbn, goods_delivery_price, goods_delivery_date, goods_status, goods_writer_intro, goods_intro, goods_contents_order, goods_publisher_comment, goods_recommendation) VALUES (9002, '컴퓨터와 인터넷', '실행 확인용 도서 2', '실습용 저자', '실습용 출판사', 20000, 18000, 900, TRUNC(SYSDATE), 300, 'LOCAL-SAMPLE-2', '0', TRUNC(SYSDATE)+2, 'newbook', '자동 생성된 실습용 소개입니다.', '원본 교재 데이터가 아닌 로컬 실행 확인용 상품입니다.', '1. 환경 설정 2. 실행 확인', '실행 확인용 상품', '실습용');

INSERT INTO t_goods_detail_image (image_id, goods_id, fileName, fileType, reg_id) VALUES (9002, 9002, 'local-sample.png', 'main_image', 'admin');

INSERT INTO t_shopping_goods (goods_id, goods_sort, goods_title, goods_writer, goods_publisher, goods_price, goods_sales_price, goods_point, goods_published_date, goods_total_page, goods_isbn, goods_delivery_price, goods_delivery_date, goods_status, goods_writer_intro, goods_intro, goods_contents_order, goods_publisher_comment, goods_recommendation) VALUES (9003, '컴퓨터와 인터넷', '실행 확인용 도서 3', '실습용 저자', '실습용 출판사', 20000, 18000, 900, TRUNC(SYSDATE), 300, 'LOCAL-SAMPLE-3', '0', TRUNC(SYSDATE)+2, 'steadyseller', '자동 생성된 실습용 소개입니다.', '원본 교재 데이터가 아닌 로컬 실행 확인용 상품입니다.', '1. 환경 설정 2. 실행 확인', '실행 확인용 상품', '실습용');

INSERT INTO t_goods_detail_image (image_id, goods_id, fileName, fileType, reg_id) VALUES (9003, 9003, 'local-sample.png', 'main_image', 'admin');
