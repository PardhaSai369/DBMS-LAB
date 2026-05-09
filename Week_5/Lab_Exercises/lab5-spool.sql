SQL> select A.NAME from EMP A join EMP B on A.DESIGNATION = B.DESIGNATION where B.EMPCODE=100;

NAME                                                                            
----------                                                                      
RAJESH                                                                          
MANISH                                                                          
PRAYAS                                                                          

SQL> select A.NAME from EMP A in (select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY'));
select A.NAME from EMP A in (select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY'))
                         *
ERROR at line 1:
ORA-00933: SQL command not properly ended 


SQL> select A.NAME from EMP A where A.NAME in (select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY'));

NAME
----------
RAVI
AJAY

SQL> select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY');

no rows selected

SQL> select C.EMPCODE from EMP C where C.NAME='VIJAY';

no rows selected

SQL> select * from EMP;

   EMPCODE NAME       QUALIFI      PHONE EMAIL                                  
---------- ---------- ------- ---------- --------------------                   
DESIGNATION              SALARY REPORTS_TO                                      
-------------------- ---------- ----------                                      
       100 RAJESH     BTECH              rajesh@digisol.com                     
DEVELOPER                              101                                      
                                                                                
       101 RAVI       MTECH              ravi@digisol.com                       
PROJECT LEADER                         102                                      
                                                                                
       102 VIJAY	     BTECH              vijay@digisol.com                      
PROJECT MANAGER                        110                                      
                                                                                

   EMPCODE NAME       QUALIFI      PHONE EMAIL                                  
---------- ---------- ------- ---------- --------------------                   
DESIGNATION              SALARY REPORTS_TO                                      
-------------------- ---------- ----------                                      
       108 AJAY       BTECH              ajay@digisol.com                       
TECHNICAL HEAD                         106                                      
                                                                                
       110 BHASKAR    MTECH              bhaskar@digisol.com                    
PROJECT DIRECTOR                       106                                      
                                                                                
       106 RAJ        MSC                raj@digisol.com                        
PROJECT LEADER                         110                                      
                                                                                

   EMPCODE NAME       QUALIFI      PHONE EMAIL                                  
---------- ---------- ------- ---------- --------------------                   
DESIGNATION              SALARY REPORTS_TO                                      
-------------------- ---------- ----------                                      
       105 MANISH     MCA                manish@digisol.com                     
DEVELOPER                              106                                      
                                                                                
       107 PRASAD     PHD                prasad@digisol.com                     
CEO                                                                             
                                                                                
       112 PRAYAS     MTECH              prayas@digisol.com                     
DEVELOPER                150000        100                                      
                                                                                

   EMPCODE NAME       QUALIFI      PHONE EMAIL                                  
---------- ---------- ------- ---------- --------------------                   
DESIGNATION              SALARY REPORTS_TO                                      
-------------------- ---------- ----------                                      
       113 ABHINDRA   MSC                abhindra@digisol.com                   
PROJECT MANAGER          180000        100                                      
                                                                                

10 rows selected.

SQL> desc EMP;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 EMPCODE                                   NOT NULL NUMBER(3)
 NAME                                               VARCHAR2(10)
 QUALIFICATION                                      VARCHAR2(7)
 PHONE                                              NUMBER(10)
 EMAIL                                              VARCHAR2(20)
 DESIGNATION                                        VARCHAR2(20)
 SALARY                                             NUMBER(7)
 REPORTS_TO                                         NUMBER(3)

SQL> select EMPCODE from EMP where NAME='VIJAY';

no rows selected

SQL> select NAME from EMP;

NAME                                                                            
----------                                                                      
RAJESH                                                                          
RAVI                                                                            
VIJAY	                                                                          
AJAY                                                                            
BHASKAR                                                                         
RAJ                                                                             
MANISH                                                                          
PRASAD                                                                          
PRAYAS                                                                          
ABHINDRA                                                                        

10 rows selected.

SQL> select EMPCODE from EMP where NAME='VIJAY ';

no rows selected

SQL> select EMPCODE from EMP where NAME='AJAY';

   EMPCODE                                                                      
----------                                                                      
       108                                                                      

SQL> select EMPCODE from EMP where NAME='VIJAY  ';

no rows selected

SQL> select EMPCODE from EMP where NAME='VIJAY	';

   EMPCODE                                                                      
----------                                                                      
       102                                                                      

SQL> update EMP set NAME='VIJAY' where EMPCODE=102;

1 row updated.

SQL> select A.NAME from EMP A where A.NAME in (select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY'));

NAME                                                                            
----------                                                                      
RAVI                                                                            

SQL> select C.EMPCODE from EMP C where C.NAME='VIJAY';

   EMPCODE                                                                      
----------                                                                      
       102                                                                      

SQL> select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY');

NAME                                                                            
----------                                                                      
RAVI                                                                            

SQL> select EMPCODE, NAME, REPORTS_TO from EMP;

   EMPCODE NAME       REPORTS_TO                                                
---------- ---------- ----------                                                
       100 RAJESH            101                                                
       101 RAVI              102                                                
       102 VIJAY             110                                                
       108 AJAY              106                                                
       110 BHASKAR           106                                                
       106 RAJ               110                                                
       105 MANISH            106                                                
       107 PRASAD                                                               
       112 PRAYAS            100                                                
       113 ABHINDRA          100                                                

10 rows selected.

SQL> update EMP set REPORTS_TO = 102 where EMPCODE = 108;

1 row updated.

SQL> select EMPCODE, NAME, REPORTS_TO from EMP;

   EMPCODE NAME       REPORTS_TO                                                
---------- ---------- ----------                                                
       100 RAJESH            101                                                
       101 RAVI              102                                                
       102 VIJAY             110                                                
       108 AJAY              102                                                
       110 BHASKAR           106                                                
       106 RAJ               110                                                
       105 MANISH            106                                                
       107 PRASAD                                                               
       112 PRAYAS            100                                                
       113 ABHINDRA          100                                                

10 rows selected.

SQL> select A.NAME from EMP A where A.NAME in (select B.NAME from EMP B where B.REPORTS_TO=(select C.EMPCODE from EMP C where C.NAME='VIJAY'));

NAME                                                                            
----------                                                                      
RAVI                                                                            
AJAY                                                                            

SQL> select distinct E.NAME, E.DESIGNATION, E.EMAIL from EMP E where E.EMPCODE in (
  2  select distinct W.EMPCODE from WORK_EXP W where W.PRJID in (
  3  select WE.PRJID from WORK_EXP WE where WE.EMPCODE=(select C.EMPCODE from EMP C where C.NAME='VIJAY')));

NAME       DESIGNATION          EMAIL                                           
---------- -------------------- --------------------                            
RAJESH     DEVELOPER            rajesh@digisol.com                              
AJAY       TECHNICAL HEAD       ajay@digisol.com                                
MANISH     DEVELOPER            manish@digisol.com                              
VIJAY      PROJECT MANAGER      vijay@digisol.com                               
RAVI       PROJECT LEADER       ravi@digisol.com                                

SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select F.EMPNO from FAMILY_DEPENDENTS where F.RELATIONSHIP='DAUGHTER');
select F.EMPNO from FAMILY_DEPENDENTS where F.RELATIONSHIP='DAUGHTER')
                                            *
ERROR at line 2:
ORA-00904: "F"."RELATIONSHIP": invalid identifier 


SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select F.EMPNO from FAMILY_DEPENDENTS F where F.RELATIONSHIP='DAUGHTER');

no rows selected

SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select F.EMPNO from FAMILY_DEPENDENTS F where F.RELATIONSHIP='DAUGTHER');

NAME                                                                            
----------                                                                      
RAJESH                                                                          
RAVI                                                                            

SQL> update FAMILY_DEPENDENTS set RELATIONSHIP='DAUGHTER' where RELATIONSHIP='DAUGTHER';

2 rows updated.

SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select F.EMPNO from FAMILY_DEPENDENTS F where F.RELATIONSHIP='DAUGHTER');

NAME                                                                            
----------                                                                      
RAJESH                                                                          
RAVI                                                                            

SQL> select distinct E.NAME from EMP E where E.EMPCODE not in (
  2  select distinct W.EMPCODE from WORK_EXP W where W.PRJ_NAME='SPYDER');
select distinct W.EMPCODE from WORK_EXP W where W.PRJ_NAME='SPYDER')
                                                *
ERROR at line 2:
ORA-00904: "W"."PRJ_NAME": invalid identifier 


SQL> select distinct E.NAME from EMP E where E.EMPCODE not in (
  2  select distinct W.EMPCODE from WORK_EXP W where W.PRJID=(select P.PRJID from PRJ_DETAILS P where P.PRJ_NAME='SPYDER'));

NAME                                                                            
----------                                                                      
BHASKAR                                                                         
AJAY                                                                            
MANISH                                                                          
PRASAD                                                                          
PRAYAS                                                                          
RAJ                                                                             
ABHINDRA                                                                        

7 rows selected.

SQL> select distinct E.NAME from EMP E where E.EMPCODE in (
  2  select S.EMPNO from EMP_SKILL S where S.SKILLID in (
  3  select ES.SKILLID from EMP_SKILL ES where ES.EMPNO in (
  4  select WE.EMPCODE from WORK_EXP WE where WE.PRJID='P1')));

NAME                                                                            
----------                                                                      
RAVI                                                                            
BHASKAR                                                                         
MANISH                                                                          
VIJAY                                                                           
RAJ                                                                             
RAJESH                                                                          

6 rows selected.

SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select WE.EMPCODE from WORK_EXP WE join PRJ_DETAILS PD1 on WE1.PRJID = PD1.PRJID where PD1.PRJID = 'P1' and WE1.WORK_EXPERIENCE > all (
  3  select WE2.WORK_EXPERIENCE from WORK_EXP WE2 join PRJ_DETAILS PD2 ON WE2.PRJID = PD2.PRJID where PD2.PRJID = 'P2'));
  
ERROR:
ORA-01756: quoted string not properly terminated 


SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select WE.EMPCODE from WORK_EXP WE join PRJ_DETAILS PD1 on WE1.PRJID = PD1.PRJID where PD1.PRJID = 'P1' and WE1.WORK_EXPERIENCE > all (
  3  select WE2.WORK_EXPERIENCE from WORK_EXP WE2 join PRJ_DETAILS PD2 ON WE2.PRJID = PD2.PRJID where PD2.PRJID = 'P2'));
select WE.EMPCODE from WORK_EXP WE join PRJ_DETAILS PD1 on WE1.PRJID = PD1.PRJID where PD1.PRJID = 'P1' and WE1.WORK_EXPERIENCE > all (
                                                           *
ERROR at line 2:
ORA-00904: "WE1"."PRJID": invalid identifier 


SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select WE1.EMPCODE from WORK_EXP WE1 join PRJ_DETAILS PD1 on WE1.PRJID = PD1.PRJID where PD1.PRJID = 'P1' and WE1.WORK_EXPERIENCE > all (
  3  select WE2.WORK_EXPERIENCE from WORK_EXP WE2 join PRJ_DETAILS PD2 ON WE2.PRJID = PD2.PRJID where PD2.PRJID = 'P2'));

NAME                                                                            
----------                                                                      
RAJESH                                                                          

SQL> 
SQL> spool off
SQL> select E.NAME from EMP E join CLIENT C where E.EMPCODE, C.CLIENTID in (
  2  select A.EMPCODE, B.CLIENTID from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100);
select E.NAME from EMP E join CLIENT C where E.EMPCODE, C.CLIENTID in (
                                       *
ERROR at line 1:
ORA-00905: missing keyword 


SQL> select E.NAME from EMP E, CLIENT C where E.EMPCODE, C.CLIENTID in (
  2  select A.EMPCODE, B.CLIENTID from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100);
select E.NAME from EMP E, CLIENT C where E.EMPCODE, C.CLIENTID in (
                                                  *
ERROR at line 1:
ORA-00920: invalid relational operator 


SQL> select E.NAME from EMP E, CLIENT C where E.EMPCODE in (
  2  select A.EMPCODE from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100) and C.CLIENTID in (
  3  select B.CLIENTID from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100);

NAME                                                                            
----------                                                                      
RAJESH                                                                          

SQL> select E.NAME from EMP E where E.EMPCODE in (
  2  select A.EMPCODE from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100) and C.CLIENTID in (
  3  select B.CLIENTID from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100);
select A.EMPCODE from WORK_EXP A join CLIENT B on B.CLIENTID=A.CLIENTID where A.EMPCODE=100) and C.CLIENTID in (
                                                                                                 *
ERROR at line 2:
ORA-00904: "C"."CLIENTID": invalid identifier 


SQL> select distinct E.NAME from EMP E where E.EMPCODE not in (
  2  select distinct W.EMPCODE from WORK_EXP W where W.PRJID=(select P.PRJID from PRJ_DETAILS P where P.EMPCODE=106));
select distinct W.EMPCODE from WORK_EXP W where W.PRJID=(select P.PRJID from PRJ_DETAILS P where P.EMPCODE=106))
                                                                                                 *
ERROR at line 2:
ORA-00904: "P"."EMPCODE": invalid identifier 


SQL> select E.NAME from EMP E where E.EMPCODE not in (
  2  select WE.EMPCODE from WORK_EXP WE where WE.PRJID in (
  3  select W.PRJID from WORK_EXP W where W.EMPCODE=106));

NAME                                                                            
----------                                                                      
RAVI                                                                            
VIJAY                                                                           
MANISH                                                                          
PRASAD                                                                          
AJAY                                                                            
PRAYAS                                                                          
ABHINDRA                                                                        

7 rows selected.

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
