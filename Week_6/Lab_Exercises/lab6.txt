select upper(NAME) from EMP;
select lower(NAME) from EMP;
select concat(upper(substr(NAME, 1, 1)), lower(substr(NAME, 2, length(NAME)))) as Capitalized from EMP;

select NAME || ' works as ' || DESIGNATION as Description from EMP;

select lpad(SALARY, 10, '*') as SALARY from EMP;

select rpad(SALARY, 10, '*') as SALARY from EMP;

select NAME, length(NAME) as LENGTH from EMP;

select substr(EMAIL, 3, 9) as EMAIL_PART from EMP;

select replace(EMAIL, 'digisol', 'digitech') as MODIFIED_EMAIL from EMP;

select concat(E.NAME,F.DEP_NAME) as CONCATTED from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE = F.EMPNO;

select CLIENTID, length(CLIENTID) as LENGTH from CLIENT;

select rtrim(CLIENTID), length(rtrim(CLIENTID)) as LENGTH from CLIENT;

select ltrim(CLIENTID), length(rtrim(CLIENTID)) as LENGTH from CLIENT;
select trim(CLIENTID), length(trim(CLIENTID)) as LENGTH from CLIENT;

select ASCII('A') as ASCII, CHR(65) as CHR from dual;

select trunc(123.456, 2) as TRUNCATED from dual;

select sqrt(9), power(9, 2), power(9, 5) from dual;

select round(123.456, 2) as ROUNDED from dual;

select abs(-123), mod(123, 10) from dual;

select floor(234.36), ceil(-234.26) from dual;

select to_char(START_DATE, 'DD-Month-YYYY') as S, to_char(END_DATE, 'DD-Month-YYYY') as E from PRJ_DETAILS;

select to_char(ACTUAL_END_DATE, 'Month-YYYY') as CLOSE_DATE from PRJ_DETAILS;

select to_char(START_DATE, 'Month-Day-Year') from PRJ_DETAILS;

select PRJ_NAME, MONTHS from PRJ_DETAILS P, (select PRJID as ID, MONTHS_BETWEEN(ACTUAL_END_DATE, START_DATE) as MONTHS from PRJ_DETAILS) where ID = P.PRJID;

select PRJ_NAME, END_DATE, ADD_MONTHS(END_DATE, 2) as TWO_MONTHS_AFTER_END from PRJ_DETAILS;

select NEXT_DAY(SYSDATE, 'THURSDAY') as NEXT_THURSDAY from dual;