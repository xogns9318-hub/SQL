/*
	함수(Function)
    전달된 컬럼값을 읽어서 함수(기능)를 실행한 결과를 반환
    -단일행 : N개의 값을 읽어서 N개의 결과값을 반환(행마다 실행 결과를 반환)
    -그룹함수 : N개의 값을 읽어서 1개의 결과값을 반환(그룹별로 함수 실행 결과를 반환)
*/

-- ------단일행 함수---------
/*
	문자처리함수
    CHAR_LENGTH(컬럼 | 문자열) : 해당 문자열의 글자수를 반환
    LENGTH(컬럼 | 문자열) : 해당 문자열의 바이트 수를 반환
    
    MYSQL(UTF-8 기준) 한글은 글자당 3바이트, 영어/숫자/특수문자는 1바이트 사용
*/

SELECT CHAR_LENGTH('오라클'), LENGTH('오라클');
SELECT CHAR_LENGTH('ORACLE'), LENGTH('ORACLE');

SELECT EMP_NAME, CHAR_LEGNTH(EMP_NAME), LEGNTH(EMP_NAME)
FROM EMPLOYEE;

/*
	INSTR / LOCATE
    문자열로부터 특정 문자의 시작위치를 찾아서 반환
    INSTR(문자열, '찾고자하는 문자')
	LOCATE('찾고자하는 문자, 문자열, [시작위치])
*/

SELECT INSTR('AABAACAABBAA', 'B');
SELECT LOCATE('B', 'AABAACAABBAA');
SELECT LOCATE('B', 'AABAACAABBAA', 4);

SELECT EMAIL, LOCATE('@', EMAIL)
FROM EMPLOYEE;

/*
	SUBSTR | SUBSTRING
    문자열에서 특정 문자열을 추출해서 반환
    
    SUBSTRING(컬럼 | 문자열, 추출 시작위치, [추출글자수])
*/

SELECT SUBSTRING('SHOWMETHEMONEY', 7);
SELECT SUBSTRING('SHOWMETHEMONEY', 5, 2);
SELECT SUBSTRING('SHOWMETHEMONEY', 1, 6);
SELECT SUBSTRING('SHOWMETHEMONEY', -8, 3);

-- 사원들의 성별 판별
SELECT EMP_NAME, EMP_NO, SUBSTRING(EMP_NO, 8, 1) AS 성별
FROM EMPLOYEE;

-- 사원들 중 여자 사원들만 이름과 주민등록번호를 조회
select emp_name, emp_no
from employee
where substring(emp_no, 8, 1) in('2', '4');

-- 함수 중첩 사용 가능(이메일 아이디 부분만 추출)
select emp_name, email, substring(email, 1, instr(email, '@')-1)
from employee;


/*
	★거의 쓸일 없다.★
	LPAD / RPAD 
    문자열을 조회할 때 통일감 있게 조회하고자 정렬하는 함수
    
    LPAD/RPAD(문자열, 최종 반환 길이, 빈공간을 대체할 문자)
*/
-- 이메일을 동일하게 길이 30으로 출력
select emp_name, lpad(email, 30, '#')
from employee;

select emp_name, rpad(email, 30, '#')
from employee;

-- lpad | rpad -> 대체문자를 ''로 설정시 더한 길이가 목표길이가 되지 못해 에러 발생
select emp_name, lpad(email, 30, '')
from employee;

-- 사원들의 사원명, 주민등록번호 블라인드 처리("123456-1xxxxxx")
select emp_name, rpad(substring(emp_no, 1,8), 14, 'x')
from employee;

select emp_name, concat(substring(emp_no, 1,8), 'xxxxxx')
from employee;

/*
	ltrim / rtrim / trim
    문자열에서 특정 문자를 제거한 나머지를 반환
    
    ltrim / rtrim -> 공백만 제거가능
*/
select ltrim('     k  h      ');
select rtrim('     k  h      ');

-- trim([leading | trailing | both] 제거할문자열 from 원본문자열)
select trim('        k  h          '); -- 기본적으로 양쪽의 공백제거
select trim(both '#' from '#####k###h######');
select trim(leading '#' from '#####k###h######');
select trim(trailing '#' from '#####k###h######');

/*
	lower / upper
    lower : 모든 문자열을 소문자로 변경
    upper : 모든 문자열을 대문자로 변경
*/
select lower("Hello");
select upper("Hello");

/*
	concat / concat_ws
    concat : 2개이상의 문자열을 하나로 합해서 반환
    concat_ws : 지정한 구분자를 포함해서 합해서 반환
*/
select concat('자바', 'sql', 'web');
select concat_ws('-', '자바', 'sql', 'web');
select concat_ws('/', emp_name, job_code, dept_code)
from employee;

/*
	replace
    특정 문자열에서 특정 부분을 치환
    
    replace(문자열, 타겟문자, 치환할문자)
*/
select email, replace(email, 'kh,co.kr', 'gmail.com') as mail
from employee;

-- -----------------숫자처리함수---------------
-- abs : 절대값
select abs(-10), abs(-20.5);

-- mod : 나머지 값
select mod(10, 4);
select mod(11.8, 3);

-- round(숫자, 위치값) : 반올림(위치값이 양수면 소수점 뒤, 음수면 소수점 앞 정수부)
select round(123.456); --
select round(123.456, 1); -- 소수점 1번째자리까지는 표시
select round(123.456, -1); -- 소수점 앞 정수부에서 반올림 하겠다
select round(123.456, -2); 

-- ceil : 올림/ floor : 버림
-- 따로 위치값 설정없이 무조건 소수점기준
select ceil(123.45);
select floor(123.45);

-- truncate(숫자, 위치값)
-- 버림처리함수(자릿수 지정 필수)
select truncate(123.456, 0);
select truncate(123.456, 1);
select truncate(123.456, -1);

-- ---------------- 날짜 처리 함수 ---------------
-- now() / sysdate() / curdate() : 현재 날짜 및 시간 반환
select now(), sysdate(), curdate();
select now(), stsdate(); -- 년 월 일 시 분 초
select curdate(); -- 년 월 일

-- datediff(기준일, 뺄 날짜) : 두 날짜 사이의 일 수차이
select emp_name, hire_date, datediff(now(), hire_date) as 근무일수
from employee;

-- timestampdiff(단위, 뺄 날짜, 기준일) : 두 날짜 사이의 지정된 단위(년, 월...)차이 반환
select emp_name, hire_date, timestampdiff(month, hire_date, now()) as 근무월수
from employee;

select emp_name, hire_date, timestampdiff(year, hire_date, now()) as 근무년수
from employee;

select emp_name, hire_date, timestampdiff(day, hire_date, now()) as 근무일수
from employee;

-- date_add / date_sub : 특정 날짜에 값을 더하거나 빼는 함수
-- date_add(기준날짜, interval 값 단위)
select date_add(now(), interval 7 month); -- 7개월 더하기
select date_sub(now(), interval 7 month); -- 7개월 빼기

-- 사원명, 수습기간 종료일
select emp_name, date_add(now(), interval 3 month) as 수습종료일
from employee;

-- last_day(날짜) : 해당월의 마지막 날짜 반환
select last_day(now());

/*
	year / month / day
    특정 날짜의 년,월,일 값을 추출
*/

select emp_name, hire_date,
		year(hire_date), month(hire_date), day(hire_date)
from employee;


-- ----------------------형변환 함수------------------------------
-- ★ 자바 스크립트에서 중요 ★ --
-- format(숫자, 소수점_자리수) : 숫자에 3자리마다 콤마를 찍어 문자열로 반환
select format(2000000, 1);

-- date_format(날짜데이터, 포멧형식)
-- 날짜타입을 원하는 형태의 문자열로 변환
-- %Y(4자리 연도), %Y(2자리 연도), %M(2자리 월), %d(일), %H(시간24), %h(시간12)
-- %i(분), %s(초)
select date_format(now(), '%Y-%m-%d');
select date_format(now(), '%Y년%m월%d일 %H:%i:%s');

-- str_to_date(문자열, 문자열의형식) : 문자열을 날짜 타입으로 변경
select str_to_date('20260101', '%Y%m%d');
select str_to_date('2026년01월01일 13시32분20초', '%Y년%m월%d일 %H시%i분%s초');



-- cast(변환할값 AS 변경할데이터타입) : 표준형변환
-- unsigned(양수), signed(음수포함정수), char(문자열), date(날짜), datetime(날짜+시간)
select cast('2025-12-31' as date);

-- ------------null 처리 함수 -----------------
-- ifnull(컬럼, null대체값) : null일 경우 대체값으로 치환
select emp_name, ifnull(bonus, 0)
from employee;

-- coalesce() : 입력받은 인자들 중에서 처음으로 null이 아닌 값을 반환
select coalesce(null, null, '대체값', '두번째값');
select emp_name, coalesce(bonus, 0) from employee;

-- nullif(비교대상1, 비교대상2) : 두 값이 일치하면 null, 불일치 비교대상1 반환
select nullif('123', '123');
select nullif('123', '456');

-- ------------- 조건분기함수 --------------
-- if(조건, 참일때결과, 거짓일때결과) 
select emp_name, bonus, if(bonus is not null, 'o', 'x') as isbonus
from employee;

select emp_name, emp_no, 
if(substring(emp_no, 8, 1) in ('1','3'), '남', '여')
from employee;

/*
	case문 : 복잡한 다중 조건처리시 사용
    
    case
		when 조건1 then 결과1
        when 조건2 then 결과2
        ...
        else 기본결과
	 end
*/

-- 급여 수준에 따른 직금 분류
select emp_name, salary,
	case
     when salary >= 5000000 then '시니어'
     when salary >= 3500000 then '미들'
     else '주니어'
	end as '등급'
from employee;

-- 직급별 차등 급여인상()
select emp_name, job_code,
	case job_code
      when 'j7' then salary * 1.1
      when 'j6' then salary * 1.15
      else salary * 1.2
	end as '인상후'
from employee;

-- --------------그룹함수--------------
-- 특정 그룹에 함수를 적용해서 하나의 결과를 반환

-- sum(컬럼) : 총합계
select sum(salary) from employee;

-- 남자사원들의 총 급여
select sum(salary)
from employee
where substring(emp_no, 8, 1) in ('1','3');

-- avg(컬럼) : 평균
select avg(salary)
from employee;

-- min(컬럼) : 최소값
select min(salary), min(emp_name), min(hire_date)
from employee;

-- max(컬럼) : 최대값
select max(salary), max(emp_name), max(hire_date)
from employee;

-- count(* | 컬럼 | distinct 컬럼) : 행의 개수
-- count(*) : 모든 행의 개수(null포함)
-- count(컬럼) : 해당 컬럼이 null이 아닌 데이터 개수
-- count(distinct 컬럼) : 고유한 컬럼값의 개수

-- 전체사원수
select count(*)
from employee;

-- 보너스를 받는사람
select count(bonus)
from employee;

-- 보너스를 안받는 사람
select  count(*)
from employee
where bonus is null;

-- 보너스를 받는사람
select count(bonus)
from employee;

select dept_code
from employee;

-- 부서의 종류 개수
select count(distinct dept_code)
from employee;

-- select문의 기본 실행 순서
/*
	select 컬럼, 컬럼...  --3
    from 테이블명		   --1
    where 조건식         --2
    ...
*/
