# 데이터베이스?
	# 테이블들을 모아놓은 큰 창고!

	# 테이블?
		# 창고 안에 있는 표 하나! (엑셀 시트)
 --------------------------------------------- 파이프라인       
create database member_db; 
# ctrl enter를 눌러 실행하고, Schema에서 refresh하면 생성된 것이 보인다.

# DB 선택하는 명령어
use member_db;

# 테이블 생성(엑셀시트, 표 하나)
create table members(
	# 저장할 항목들 작성(클래스 변수들)
    # string name xxxx 타입-변수명 순서가 아니에요
    
    name varchar(50), #varchar 타입의 name 50글짜까지 저장 가능한
    age int  ## int 타입의 age
);

# 테이블을 만들면 구조를 꼭 확인해라
# desc 테이블이름;

desc members;
---------------------------------------------
# 데이터베이스에서 사용하는 Type
	# 정수 int
    # 문자 varchar(크기)
    # 블로그-게시글,자기소개글 같이 긴 글 text
    # 날짜 Date (생년월일)
    # 날짜 + 시간 Datetime (가입일, 작성일)
    # 실수 double
    # 돈,가격 decimal (숫자,자리수)
    # ~인가? is? 결과 true/false boolean
    
    --------------------------------------------- 파이프라인
# 게시글 
# 1. 게시글들을 저장하는 디비!
create database post_db;

# 2. 디비 선택 
use post_db;

# 3. 표하나 (엑셀시트) 
create table posts(
	제목 varchar(100), # 100글자만 저장한다.
	내용 text,         # 게시글이 긴 글을 저장한다.
    조회수 int          # 조회 수 저장한다.
);

# 4. 구조 확인
desc posts; 
--------------------------------------------- 파이프라인
# 쇼핑몰 (상품)
#  상품들을 저장하는 디비!

# 1. 창고 만들기
create database product_db;

# 2. 창고 선택
use product_db;

# 3. 표 하나 생성 (엑셀시트)
create table products(
	상품명 varchar(100),
    가격 decimal(10,2), #  (전체자리수, 소수점 아래 수)  = 12345678.12
    
    재고 int
);

# 4. 구조 확인?
desc products;

# 실행 종류 2가지
#  방금 하는 것 처럼 명령문 작성후 한줄씩 실행 ctrl + enter;
#  자바 처럼 한꺼번에 확인하는 명령문 실행 ctrl + shift + enter;


# 다이어리 프로그램!
# 읽기들을 저장하는 디비!
# 1. 창고 만들기  // create database
create database diray_db;

# 2. 디비 선택; // use
use diray_db;

# 3. 표 하나(엑셀시트) // create table
#    제목 100 넘지 않기!
#     

#    테이블 이름은 diaries

create table diaries(
	제목 varchar(100), # // 제목 100 넘지 않기!
    내용 text, # // 내용  긴 글
    작성일 date # // 작성일  날짜만 들어갈것! 작성일까지 할꺼면 datatime
);

# 4. 구조확인
desc diaries;
---------------------------------------------





