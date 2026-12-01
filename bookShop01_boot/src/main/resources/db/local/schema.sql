-- Reconstructed from this project VOs and MyBatis mappers. Not the textbook data dump.
-- Creates only shopping objects; never drops existing practice tables.

CREATE TABLE T_SHOPPING_MEMBER (
    member_id VARCHAR2(100) PRIMARY KEY,
    member_pw VARCHAR2(1000),
    member_name VARCHAR2(1000),
    member_gender VARCHAR2(1000),
    member_birth_y VARCHAR2(1000),
    member_birth_m VARCHAR2(1000),
    member_birth_d VARCHAR2(1000),
    member_birth_gn VARCHAR2(1000),
    tel1 VARCHAR2(1000),
    tel2 VARCHAR2(1000),
    tel3 VARCHAR2(1000),
    hp1 VARCHAR2(1000),
    hp2 VARCHAR2(1000),
    hp3 VARCHAR2(1000),
    smssts_yn VARCHAR2(1000),
    email1 VARCHAR2(1000),
    email2 VARCHAR2(1000),
    emailsts_yn VARCHAR2(1000),
    zipcode VARCHAR2(1000),
    roadAddress VARCHAR2(1000),
    jibunAddress VARCHAR2(1000),
    namujiAddress VARCHAR2(1000),
    joinDate DATE DEFAULT SYSDATE,
    del_yn VARCHAR2(1) DEFAULT 'N'
);

CREATE TABLE T_SHOPPING_GOODS (
    goods_id NUMBER PRIMARY KEY,
    goods_title VARCHAR2(1000),
    goods_writer VARCHAR2(1000),
    goods_price NUMBER DEFAULT 0,
    goods_publisher VARCHAR2(1000),
    goods_sort VARCHAR2(1000),
    goods_sales_price NUMBER DEFAULT 0,
    goods_point NUMBER DEFAULT 0,
    goods_published_date DATE,
    goods_total_page NUMBER DEFAULT 0,
    goods_isbn VARCHAR2(1000),
    goods_delivery_price VARCHAR2(30) DEFAULT '0',
    goods_delivery_date DATE,
    goods_status VARCHAR2(1000),
    goods_writer_intro CLOB,
    goods_contents_order CLOB,
    goods_intro CLOB,
    goods_publisher_comment CLOB,
    goods_recommendation CLOB,
    goods_credate DATE DEFAULT SYSDATE
);

CREATE TABLE T_SHOPPING_ORDER (
    order_seq_num NUMBER PRIMARY KEY,
    member_id VARCHAR2(1000),
    order_id NUMBER DEFAULT 0,
    goods_id NUMBER DEFAULT 0,
    goods_title VARCHAR2(1000),
    goods_sales_price NUMBER DEFAULT 0,
    total_goods_price NUMBER DEFAULT 0,
    cart_goods_qty NUMBER DEFAULT 0,
    order_goods_qty NUMBER DEFAULT 0,
    orderer_name VARCHAR2(1000),
    receiver_name VARCHAR2(1000),
    receiver_hp1 VARCHAR2(1000),
    receiver_hp2 VARCHAR2(1000),
    receiver_hp3 VARCHAR2(1000),
    receiver_tel1 VARCHAR2(1000),
    receiver_tel2 VARCHAR2(1000),
    receiver_tel3 VARCHAR2(1000),
    delivery_address VARCHAR2(1000),
    delivery_message VARCHAR2(1000),
    delivery_method VARCHAR2(1000),
    gift_wrapping VARCHAR2(1000),
    pay_method VARCHAR2(1000),
    card_com_name VARCHAR2(1000),
    card_pay_month VARCHAR2(1000),
    pay_orderer_hp_num VARCHAR2(1000),
    pay_order_time DATE DEFAULT SYSDATE,
    delivery_state VARCHAR2(40) DEFAULT 'delivery_prepared',
    final_total_price VARCHAR2(1000),
    goods_qty NUMBER DEFAULT 0,
    goods_fileName VARCHAR2(1000),
    orderer_hp VARCHAR2(1000)
);

CREATE TABLE T_GOODS_DETAIL_IMAGE (
    image_id NUMBER PRIMARY KEY,
    goods_id NUMBER NOT NULL,
    fileName VARCHAR2(1000),
    fileType VARCHAR2(100),
    reg_id VARCHAR2(100),
    regDate DATE DEFAULT SYSDATE
);

CREATE TABLE T_SHOPPING_CART (
    cart_id NUMBER PRIMARY KEY,
    goods_id NUMBER NOT NULL,
    member_id VARCHAR2(100) NOT NULL,
    cart_goods_qty NUMBER DEFAULT 1,
    creDate DATE DEFAULT SYSDATE
);

CREATE SEQUENCE seq_goods_id START WITH 10000 INCREMENT BY 1 NOCACHE;

CREATE SEQUENCE seq_image_id START WITH 10000 INCREMENT BY 1 NOCACHE;

CREATE SEQUENCE seq_order_id START WITH 10000 INCREMENT BY 1 NOCACHE;

CREATE SEQUENCE order_seq_num START WITH 10000 INCREMENT BY 1 NOCACHE;
