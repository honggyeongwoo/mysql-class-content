
# -------------------------------------------------------- 내용 정리
# 데이터 추가 = insert

# 1. db 선택
use post_db;

# 2. 내용 추가
#  posts 엑셀시트 안에 값들을 추가하겠다. insert into posts values
#  values 순서대로 집어 넣는다.
insert into posts 
values ("첫 게시글입니다.","안녕하세요 반갑습니다",0);
insert into posts 
values ("두첫 게시글입니다.","안녕하세요 반갑습니다",0);

# -------------------------------------------------------- 내용 정리

use product_db; 

insert into products (상품명, 가격, 재고)
values ("운동화", 100000, 20),
("셔츠", 50000, 50);
# -------------------------------------------------------- 내용 정리, 파이프라인 핵심

# 1. db 만들기 2. 저장할 표 만들기 3. 데이터 추가 4. 생성된거 확인

# -------------------------------------------------------- 내용 정리

# 벌크 인서트? bulk insert?
# 한꺼번에 여러 행 추가 할래?alter

use twitter_db;
insert into boards (내용)
values  
("오늘 날씨가 좋다! ☀"),
("Hello Twitter! 😄"),
("こんにちは！🌸");

# 실무에서는 수천~수만가지 데이터가 추가 될 때가있다. 그러한 상황.


# --------------------------------------------------------
# my sql은 대소문자 구별을 안한다? 소문자로 인식함?

# values 는 적힌 순서대로 저장해
# -------------------------------------------------------- 내용 정리
create database Users;

use Users;

# create table user 예약어는 좀 쓰지말아라!
create table user_infos(
	
    name varchar(100),
    phone varchar(100), # "010-0000-0000"
    address varchar(100)
    
);

desc user_infos;

# 첫번째 사람
insert into user_infos values ("에리나","010-1234-1234","경기도 동탄");

# 두번째 사람 (핸드폰번호는 저장 안할꺼야!)
insert into user_infos values ("알렉스","경기도 평택"); # 값의 공백때문에 칼럼와 값의 일치가 안됨

# 세번째 사람 (네트워크나 전송 오류로 인해서 데이터 순서가 변경)
insert into user_infos values ("덱스","경기도 동탄","010-1234-1234"); # 값의 위치가 잘못되어있어 칼럼와 값의 일치가 안됨

# values 단점 순서대로 들어간다. 위에 처럼 문제점이 터질 수 있다.

insert into user_infos (name,address) values("덱스","경기도 성남시"); #칼럼명을 ()에 저장하고싶은 순서대로 하면 보완 가능
insert into user_infos (phone,name) values("010-1234-1234","알렉스");


# --------------------------------------------------------

