/*
사내 미니 프로젝트를 위해 신입 개발자가 부서(DEPARTMENT) 테이블과 사원(EMPLOYEE) 
테이블을 생성하는 DDL 스크립트를 작성했습니다. 
하지만 이 스크립트를 전체 실행하면 에러가 연속으로 발생하며 테이블이 정상적으로 만들어지지 않습니다.

-- [2] 부서 테이블 생성   // 부모 테이블 먼저 생성 후 자식 테이블 생성 //
CREATE TABLE DEPARTMENT (
    DEPT_ID VARCHAR(10) PRIMARY KEY,
    DEPT_NAME VARCHAR(50) NOT NULL
    );  
    
-- [1] 사원 테이블 생성
CREATE TABLE EMPLOYEE (
    EMP_ID INT AUTO_INCREMENT PRIMARY KEY,
    EMP_NAME VARCHAR(50) NOT NULL,
    DEPT_ID int,
    HIRE_DATE DATE DEFAULT sysdate,
    FOREIGN KEY (DEPT_ID) REFERENCES DEPARTMENT(DEPT_ID) ON DELETE CASCADE
);*/
    
/*--  인사팀의 요청으로 '마케팅부(D3)'의 부서코드를 'M1'으로 변경하려 합니다.o
-- 현재 EMPLOYEE 테이블에는 //'D3' 부서에 속한 사원들이 여러 명 존재//하며, 두 테이블은 외래키(FK)로 연결되어 있습니다.
START TRANSACTION;
UPDATE DEPARTMENT 
SET DEPT_ID = 'M1' 
WHERE DEPT_ID = 'D3';
TRUNCATE TABLE EMPLOYEE;
ROLLBACK;

select * from department;


트랜잭션 중 update라는(ddl)을 사용하고 있다가
truncate(dcl)어를 사용했기 때문에 진행중인 트랜잭션을 전부 강제로 commit이 되어서 rollback되지 않는다.

UPDATE 구문이 실행될 때 발생하는 무결성 제약조건 에러의 원인을 설명하고
ROLLBACK을 실행했음에도 불구하고, EMPLOYEE 테이블의 데이터가 전부 날아간 채 복구되지 않는 이유를 서술하시오.​
*/

/*SELECT D.DEPT_TITLE, E.EMP_NAME, MIN(E.HIRE_DATE) AS FIRST_HIRE
FROM DEPARTMENT D
LEFT JOIN EMPLOYEE E ON (D.DEPT_ID = E.DEPT_CODE)
WHERE E.ENT_YN = 'N'
GROUP BY D.DEPT_TITLE;


-- "모든 부서의 부서명과, 해당 부서에서 가장 먼저 입사한(최고참) 사원의 이름과 입사일을 조회해 줘."
-- (단, 현재 사원이 한 명도 없는 신생 부서도 결과에 포함해야 하고, 퇴사한 직원은 제외할 것) 
-- 이라는 요건을 받고 아래와 같이 쿼리를 작성했습니다.
SELECT D.DEPT_TITLE, E.EMP_NAME, E.HIRE_DATE
FROM DEPARTMENT D
LEFT JOIN (
    SELECT DEPT_CODE, MIN(HIRE_DATE) AS FIRST_HIRE
    FROM EMPLOYEE
    WHERE ENT_YN = 'N'
    GROUP BY DEPT_CODE
) V ON D.DEPT_ID = V.DEPT_CODE
LEFT JOIN EMPLOYEE E
    ON E.DEPT_CODE = V.DEPT_CODE
   AND E.HIRE_DATE = V.FIRST_HIRE
   AND E.ENT_YN = 'N';
이 쿼리는 에러를 발생시키며, 설령 에러 모드를 끄더라도 요건을 전혀 충족하지 못하는 엉터리 데이터가 나옵니다.
LEFT JOIN이 내부 조인처럼 동작하게 된 원인을 설명하고,
MIN(E.HIRE_DATE)와 E.EMP_NAME이 매칭되지 않는 그룹화 논리 오류를 설명한 뒤,
요건을 완벽하게 충족하도록 인라인 뷰(Inline View)를 사용하여 올바른 쿼리로 재작성하시오.​*/