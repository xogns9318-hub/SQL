-- 문제 1
-- EMPLOYEE 테이블에서 사번(EMP_ID), 직원명(EMP_NAME), 직급코드(JOB_CODE)만 조회하는 인라인 뷰를 만들고,
-- 그 /가상 테이블/에서 직급코드가 'J5' 또는 'J6'인 사원만 조회하시오.
create or replace view vw_emp as
select emp_id, emp_name, job_code
from employee 
where job_code in('j5','j6');

select * from vw_emp;


-- 문제 2.
-- 각 부서별(DEPT_CODE)로 가장 높은 급여(MAX_SAL)를 구하는 인라인 뷰를 작성하고, 
-- 이를 EMPLOYEE 테이블과 조인하여 '자신이 속한 부서에서 가장 높은 급여를 받는 사원'의
-- 직원명(EMP_NAME), 부서코드(DEPT_CODE), 급여(SALARY)를 조회하시오.
select E.emp_name, E.dept_code, E.salary
from employee E
join(select dept_code, max(salary) as max_sal
	from employee
	group by dept_code) as G_max
    on(E.dept_Code = G_max.dept_code)
    where E.salary = G_max.max_sal;

select dept_code, max(salary)
from employee
group by dept_code;

/*create or replace view vw_emp as
select E.emp_name, E.dept_code, E.salary
from employee E
join (select dept_code, max(salary) as max_sal
	  from employee
      group by dept_code) as V on(E.dept_code = V.dept_code)
where E.salary = V.max_sal
order by dept_code;

select * from vw_emp;*/

-- 문제 3
-- 입사일(HIRE_DATE)이 가장 빠른(오래된) /'최고참 사원 3명'/의 직원명과 입사일을 조회하시오.
select emp_name, hire_Date
from employee
order by hire_date
limit 3; 
                    
                    
                    
