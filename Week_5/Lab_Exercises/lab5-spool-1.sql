SQL> select distinct P.PRJ_NAME from PRJ_DETAILS P where P.BUDGET > all (
  2  select sum(E.SALARY) from EMP E join WORK_EXP W on E.EMPCODE=W.EMPCODE where W.PRJID=P.PRJID group by W.PRJID);
select distinct P.PRJ_NAME from PRJ_DETAILS P where P.BUDGET > all (
                                                    *
ERROR at line 1:
ORA-00904: "P"."BUDGET": invalid identifier 


SQL> select distinct P.PRJ_NAME from PRJ_DETAILS P where P.BUDGET_ALLOCATED > all (
  2  select sum(E.SALARY) from EMP E join WORK_EXP W on E.EMPCODE=W.EMPCODE where W.PRJID=P.PRJID group by W.PRJID);

PRJ_NAME                                                                        
----------                                                                      
MARS                                                                            
Alpha                                                                           
Beta                                                                            

SQL> select P.PRJ_NAME, count(E.EMPCODE) as "Number of Employees" from PRJ_DETAILS P
  2  join WORK_EXP W on P.PRJID=W.PRJID join EMP E on W.EMPCODE=E.EMPCODE
  3  where W.RATING in ('A','B') group by P.PRJ_NAME order by count(E.EMPCODE) desc;

PRJ_NAME   Number of Employees                                                  
---------- -------------------                                                  
SPYDER                       3                                                  
APOLLO                       2                                                  
JUPITOR                      1                                                  
SATURN                       1                                                  
UNICORN                      1                                                  
ZEUS                         1                                                  
VENUS                        1                                                  

7 rows selected.

SQL> select P.PRJ_NAME from PRJ_DETAILS P join WORK_EXP W on P.PRJID=W.PRJID group by P.PRJ_NAME having count(W.EMPCODE)>2;

PRJ_NAME                                                                        
----------                                                                      
APOLLO                                                                          
JUPITOR                                                                         
SPYDER                                                                          

SQL> select E.NAME, count(F.EMPCODE) as "Number of Dependents" from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE=F.EMPCODE group by E.NAME;
select E.NAME, count(F.EMPCODE) as "Number of Dependents" from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE=F.EMPCODE group by E.NAME
                                                                                                           *
ERROR at line 1:
ORA-00904: "F"."EMPCODE": invalid identifier 


SQL> select E.NAME, count(F.EMPCODE) as "Number of Dependents" from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE=F.EMPNO group by E.NAME;
select E.NAME, count(F.EMPCODE) as "Number of Dependents" from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE=F.EMPNO group by E.NAME
                     *
ERROR at line 1:
ORA-00904: "F"."EMPCODE": invalid identifier 


SQL> select E.NAME, count(F.EMPNO) as "Number of Dependents" from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE=F.EMPNO group by E.NAME;

NAME       Number of Dependents                                                 
---------- --------------------                                                 
RAVI                          3                                                 
MANISH                        1                                                 
VIJAY                         1                                                 
RAJESH                        2                                                 

SQL> select sum(M.PREMIUM) as "Total Premium Amount", extract(year from M.POLICYDATE) as "Year" from MEDICAL_POLICY M group by extract(year from M.POLICYDATE);

Total Premium Amount       Year                                                 
-------------------- ----------                                                 
               46000       2021                                                 
               32000       2020                                                 

SQL> with T as (select E.NAME, sum(ES.SKILL_EXPERIENCE) as "Total Skill Experience" from EMP E join EMP_SKILL ES on E.EMPCODE=ES.EMPNO group by E.NAME)
  2  select * from T where "Total Skill Experience" > 20;

NAME       Total Skill Experience                                               
---------- ----------------------                                               
RAVI                           23                                               
BHASKAR                        34                                               
AJAY                           23                                               
MANISH                         23                                               
VIJAY                          38                                               
RAJ                            32                                               
RAJESH                         25                                               

7 rows selected.

SQL> create table EMP_PRJ as select E.NAME as "Emp_Name", P.BUDGET_ALLOCATED
  2  as "Budget", P.PRJ_NAME as "Project_Name" from EMP E
  3  join PRJ_DETAILS P on E.EMPCODE=P.LEAD_BY_EMPCODE where E.EMPCODE=110;

Table created.

SQL> update EMP set SALARY = case when DESIGNATION='PROJECT LEADER' then SALARY*1.1 when DESIGNATION='DEVELOPER' then SALARY*1.05 else SALARY end;

10 rows updated.

SQL> create view EMP_SKILL_EXPERIENCE as select E.NAME, S.SKILLNAME, ES.SKILL_EXPERIENCE from EMP E
  2  join EMP_SKILL ES on E.EMPCODE=ES.EMPNO join SKILL S on ES.SKILLID=S.SKILLID where ES.SKILL_EXPERIENCE > 20;

View created.

SQL> update EMP_SKILL_EXPERIENCE set SKILL_EXPERIENCE=SKILL_EXPERIENCE+1 where NAME='VIJAY';

0 rows updated.

SQL> update EMP_SKILL_EXPERIENCE set SKILL_EXPERIENCE=SKILL_EXPERIENCE+1 where NAME='RAJESH';

0 rows updated.

SQL> SELECT * FROM EMP_SKILL_EXPERIENCE;

no rows selected

SQL> create view EMP_DESIGNATION as select EMPCODE, NAME, SALARY from EMP where DESIGNATION in ('DEVELOPER', 'PROJECT LEADER');

View created.

SQL> update EMP_DESIGNATION set SALARY=SALARY+1000 where NAME='VIJAY';

0 rows updated.

SQL> update EMP_DESIGNATION set SALARY=SALARY+1000 where NAME='RAJESG';

0 rows updated.

SQL> update EMP_DESIGNATION set SALARY=SALARY+1000 where NAME='RAJESH';

1 row updated.

SQL> select E.NAME, (select count(W.PRJID) from WORK_EXP W where W.EMPCODE=E.EMPCODE) as "Number of Projects" from EMP E;

NAME       Number of Projects                                                   
---------- ------------------                                                   
RAJESH                      2                                                   
RAVI                        2                                                   
VIJAY                       3                                                   
AJAY                        1                                                   
BHASKAR                     2                                                   
RAJ                         2                                                   
MANISH                      3                                                   
PRASAD                      0                                                   
PRAYAS                      0                                                   
ABHINDRA                    0                                                   

10 rows selected.

SQL> spool off
