select A.NAME from EMP A join EMP B on A.DESIGNATION = B.DESIGNATION where B.EMPCODE=100;

select A.NAME from EMP A where A.NAME in (select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY'));

select distinct E.NAME, E.DESIGNATION, E.EMAIL from EMP E where E.EMPCODE in (
select distinct W.EMPCODE from WORK_EXP W where W.PRJID in (
select WE.PRJID from WORK_EXP WE where WE.EMPCODE=(select C.EMPCODE from EMP C where C.NAME='VIJAY')));

select E.NAME from EMP E where E.EMPCODE in (
select F.EMPNO from FAMILY_DEPENDENTS F where F.RELATIONSHIP='DAUGHTER');

select distinct E.NAME from EMP E where E.EMPCODE not in (
select distinct W.EMPCODE from WORK_EXP W where W.PRJID=(select P.PRJID from PRJ_DETAILS P where P.PRJ_NAME='SPYDER'));

select distinct E.NAME from EMP E where E.EMPCODE in (
select S.EMPNO from EMP_SKILL S where S.SKILLID in (
select ES.SKILLID from EMP_SKILL ES where ES.EMPNO in (
select WE.EMPCODE from WORK_EXP WE where WE.PRJID='P1')));

select E.NAME from EMP E where E.EMPCODE in (
select WE1.EMPCODE from WORK_EXP WE1 join PRJ_DETAILS PD1 on WE1.PRJID = PD1.PRJID where PD1.PRJID = 'P1' and WE1.WORK_EXPERIENCE > all (
select WE2.WORK_EXPERIENCE from WORK_EXP WE2 join PRJ_DETAILS PD2 ON WE2.PRJID = PD2.PRJID where PD2.PRJID = 'P2'));

select E.NAME from EMP E, CLIENT C where E.EMPCODE in (
select A.EMPCODE from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100) and C.CLIENTID in (
select B.CLIENTID from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100);

select E.NAME from EMP E where E.EMPCODE not in (
select WE.EMPCODE from WORK_EXP WE where WE.PRJID in (
select W.PRJID from WORK_EXP W where W.EMPCODE=106));

-- Find the name of projects for which Allocated budget is at least more than the total salary of employees working on those projects. (correlation variable)
select distinct P.PRJ_NAME from PRJ_DETAILS P where P.BUDGET_ALLOCATED > all (
select sum(E.SALARY) from EMP E join WORK_EXP W on E.EMPCODE=W.EMPCODE where W.PRJID=P.PRJID group by W.PRJID);

-- Display project name and the number of employees working on those projects and who obtained A or B ratings on the project they have worked. Sort the displayed records in descending order of number of employees worked. 
select P.PRJ_NAME, count(E.EMPCODE) as "Number of Employees" from PRJ_DETAILS P 
join WORK_EXP W on P.PRJID=W.PRJID join EMP E on W.EMPCODE=E.EMPCODE 
where W.RATING in ('A','B') group by P.PRJ_NAME order by count(E.EMPCODE) desc;

-- Display the name of projects under which more than 2 employees are working
select P.PRJ_NAME from PRJ_DETAILS P join WORK_EXP W on P.PRJID=W.PRJID group by P.PRJ_NAME having count(W.EMPCODE)>2;

-- Find Employee name and the number of dependents they are having.
select E.NAME, count(F.EMPNO) as "Number of Dependents" from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE=F.EMPNO group by E.NAME;

-- Retrieve total premium amount collected each year.
select sum(M.PREMIUM) as "Total Premium Amount", extract(year from M.POLICYDATE) as "Year" from MEDICAL_POLICY M group by extract(year from M.POLICYDATE);

-- Find employee name and having more than 20 months of total skill experience (irrespective of kind of skill) Use WITH clause.
with T as (select E.NAME, sum(ES.SKILL_EXPERIENCE) as "Total Skill Experience" from EMP E join EMP_SKILL ES on E.EMPCODE=ES.EMPNO group by E.NAME) 
select * from T where "Total Skill Experience" > 20;

-- Create a table called EMP_PRJ containing Employee name (Emp_Name), Project Budget (Budget) and Name of the project (Project_Name) which are led by employee with code 110
create table EMP_PRJ as select E.NAME as "Emp_Name", P.BUDGET_ALLOCATED
as "Budget", P.PRJ_NAME as "Project_Name" from EMP E 
join PRJ_DETAILS P on E.EMPCODE=P.LEAD_BY_EMPCODE where E.EMPCODE=110;

-- Increment the salary of employees by 10% for the employees who are PROJECT LEADER and 5% for employees who are DEVELOPER (use update ... case.)
update EMP set SALARY = case when DESIGNATION='PROJECT LEADER' then SALARY*1.1 when DESIGNATION='DEVELOPER' then SALARY*1.05 else SALARY end;

-- Create a view EMP_SKILL_EXPERIENCE containing employee name, skill_name & skill_experience where experience is more than 20 months.
create view EMP_SKILL_EXPERIENCE as select E.NAME, S.SKILLNAME, ES.SKILL_EXPERIENCE from EMP E
join EMP_SKILL ES on E.EMPCODE=ES.EMPNO join SKILL S on ES.SKILLID=S.SKILLID where ES.SKILL_EXPERIENCE > 20;

-- After creating view, update the skill_ experience of any employee and confirm the result with reasoning.
update EMP_SKILL_EXPERIENCE set SKILL_EXPERIENCE=SKILL_EXPERIENCE+1 where NAME='VIJAY';

-- Create a view EMP_DESIGNATION containing Empno, Name, Salary of employees working with role DEVELOPER, PROJECT LEADER. After creating view, update the salary of any employee and confirm the result with reasoning.
create view EMP_DESIGNATION as select EMPCODE, NAME, SALARY from EMP where DESIGNATION in ('DEVELOPER', 'PROJECT LEADER');
update EMP_DESIGNATION set SALARY=SALARY+1000 where NAME='VIJAY';

-- Display employee name and number of projects in which they are working (using scalar sub query)
select E.NAME, (select count(W.PRJID) from WORK_EXP W where W.EMPCODE=E.EMPCODE) as "Number of Projects" from EMP E;