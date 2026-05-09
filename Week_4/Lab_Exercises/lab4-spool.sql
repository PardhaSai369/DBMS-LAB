SQL> select * from CLIENT;

CLI NAME       PHONE          EMAIL                                             
--- ---------- -------------- --------------------                              
C2  LTS        +91-78389379   bbb@lts.com                                       
C3  RK         +44-67838934   ccc@rk.com                                        
C4  MMA        +31-77839093   ddd@mma.com                                       
C5  AKS        +81-66822903   eee@aks.com                                       
C6  GKS        +48-75628982   fff@gks.com                                       
C7  BB         +91-64839839   ggg@bb.com                                        
C8  ABT        +91-67554667                                                     
C9  XYZ                       xyz@ab.com                                        
C10 FSF        +48-30248903   hhh@fsf.com                                       
C11 OFM        +81-23939084   iii@ofm.com                                       

10 rows selected.

SQL> select NAME, PHONE, EMAIL from EMP where DESIGNATION = 'DEVELOPER';

NAME            PHONE EMAIL                                                     
---------- ---------- --------------------                                      
RAJESH                rajesh@digisol.com                                        
MANISH                manish@digisol.com                                        
PRAYAS                prayas@digisol.com                                        

SQL> select NAME from EMP where REPORTS_TO = 106;

NAME                                                                            
----------                                                                      
AJAY                                                                            
BHASKAR                                                                         
MANISH                                                                          

SQL> select NAME, EMAIL from EMP where DESIGNATION = 'TECHNICAL HEAD' and QUALIFICATION = 'BTECH';

NAME       EMAIL                                                                
---------- --------------------                                                 
AJAY       ajay@digisol.com                                                     

SQL> select NAME from EMP where SALARY >= 100000 and SALARY <= 200000;

no rows selected

SQL> select NAME from EMP where SALARY between 100000 and 200000;

no rows selected

SQL> update EMP set SALARY = 150000 where EMPCODE = 112;

1 row updated.

SQL> update EMP set SALARY = 180000 where EMPCODE = 113;

1 row updated.

SQL> select NAME from EMP where SALARY >= 100000 and SALARY <= 200000;

NAME                                                                            
----------                                                                      
PRAYAS                                                                          
ABHINDRA                                                                        

SQL> select NAME from EMP where SALARY between 100000 and 200000;

NAME                                                                            
----------                                                                      
PRAYAS                                                                          
ABHINDRA                                                                        

SQL> select SKILLID from EMP_SKILL where EMPNO = 101;

SKI                                                                             
---                                                                             
S01                                                                             
S02                                                                             
S03                                                                             

SQL> select S.SKILLNAME from EMP_SKILL E join SKILL S on E.SKILLID = S.SKILLID where E.EMPNO = 101;

SKILLNAME                                                                       
--------------------                                                            
Full stack                                                                      
Python                                                                          
Java                                                                            

SQL> select EMPCODE from WORK_EXP where (CLIENTID = 'C1' or CLIENTID = 'C2') and (RATING = 'A' or RATING = 'B');

   EMPCODE                                                                      
----------                                                                      
       102                                                                      
       105                                                                      

SQL> select E.NAME from EMP E join WORK_EMP W on E.EMPCODE = W.EMPCODE where W.CLIENTID = 'C2' and RATING = 'B';
select E.NAME from EMP E join WORK_EMP W on E.EMPCODE = W.EMPCODE where W.CLIENTID = 'C2' and RATING = 'B'
                              *
ERROR at line 1:
ORA-00942: table or view does not exist 


SQL> select E.NAME from EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE where W.CLIENTID = 'C2' and RATING = 'B';

NAME                                                                            
----------                                                                      
VIJAY	                                                                          
MANISH                                                                          

SQL> select F.DEP_NAME from FAMILY_DEPENDENTS F join EMP E on F.EMPNO = E.EMPCODE where E.NAME = 'RAVI';

DEP_NAME                                                                        
--------------------                                                            
AAKANKSH                                                                        
AARYA                                                                           
ANITHA                                                                          

SQL> select NAME, DESIGNATION, SALARY * 12 as 'ANNUAL SALARY' from EMP;
select NAME, DESIGNATION, SALARY * 12 as 'ANNUAL SALARY' from EMP
                                         *
ERROR at line 1:
ORA-00923: FROM keyword not found where expected 


SQL> select NAME, DESIGNATION, SALARY * 12 as ANNUAL SALARY from EMP;
select NAME, DESIGNATION, SALARY * 12 as ANNUAL SALARY from EMP
                                                *
ERROR at line 1:
ORA-00923: FROM keyword not found where expected 


SQL> select NAME, DESIGNATION, SALARY * 12 as ANNUAL_SALARY from EMP;

NAME       DESIGNATION          ANNUAL_SALARY                                   
---------- -------------------- -------------                                   
RAJESH     DEVELOPER                                                            
RAVI       PROJECT LEADER                                                       
VIJAY	     PROJECT MANAGER                                                      
AJAY       TECHNICAL HEAD                                                       
BHASKAR    PROJECT DIRECTOR                                                     
RAJ        PROJECT LEADER                                                       
MANISH     DEVELOPER                                                            
PRASAD     CEO                                                                  
PRAYAS     DEVELOPER                  1800000                                   
ABHINDRA   PROJECT MANAGER            2160000                                   

10 rows selected.

SQL> select E.NAME, F.DEP_NAME from EMP E full join FAMILY_DEPENDENTS F on E.EMPCODE = F.EMPNO;

NAME       DEP_NAME                                                             
---------- --------------------                                                 
RAJESH     AJITH                                                                
RAJESH     PRITHVI                                                              
RAVI       AAKANKSH                                                             
RAVI       AARYA                                                                
RAVI       ANITHA                                                               
VIJAY	     SAI                                                                  
AJAY                                                                            
BHASKAR                                                                         
RAJ                                                                             
MANISH     PRIYA                                                                
PRASAD                                                                          

NAME       DEP_NAME                                                             
---------- --------------------                                                 
PRAYAS                                                                          
ABHINDRA                                                                        

13 rows selected.

SQL> select E.NAME as PROJECT_LEADER, P.PRJ_NAME from EMP E join PRJ_DETAILS P on E.EMPCODE = P.LEAD_BY_EMPCODE
  2  where ACTUAL_END_DATE = END_DATE and ACTUAL_BUDGET <= BUDGET_ALLOCATED;

no rows selected

SQL> insert into PRJ_DETAILS values ('P001', 'Project Alpha', to_date('2024-01-01', 'YYYY-MM-DD'),
  2  to_date('2024-12-31', 'YYYY-MM-DD'), to_date('2024-12-31', 'YYYY-MM-DD'), 101, 500000, 450000);
insert into PRJ_DETAILS values ('P001', 'Project Alpha', to_date('2024-01-01', 'YYYY-MM-DD'),
                                *
ERROR at line 1:
ORA-12899: value too large for column "DSE095"."PRJ_DETAILS"."PRJID" (actual: 
4, maximum: 3) 


SQL> insert into PRJ_DETAILS values ('P002', 'Project Beta', to_date('2023-06-01', 'YYYY-MM-DD'),
  2  to_date('2024-06-01', 'YYYY-MM-DD'), to_date('2024-06-01', 'YYYY-MM-DD'), 106, 400000, 380000);
insert into PRJ_DETAILS values ('P002', 'Project Beta', to_date('2023-06-01', 'YYYY-MM-DD'),
                                *
ERROR at line 1:
ORA-12899: value too large for column "DSE095"."PRJ_DETAILS"."PRJID" (actual: 
4, maximum: 3) 


SQL> select E.NAME as PROJECT_LEADER, P.PRJ_NAME from EMP E join PRJ_DETAILS P on E.EMPCODE = P.LEAD_BY_EMPCODE
  2  
SQL> insert into PRJ_DETAILS values ('P9', 'Alpha', to_date('2024-01-01', 'YYYY-MM-DD'),
  2  to_date('2024-12-31', 'YYYY-MM-DD'), to_date('2024-12-31', 'YYYY-MM-DD'), 101, 500000, 450000);

1 row created.

SQL> insert into PRJ_DETAILS values ('P10', 'Beta', to_date('2023-06-01', 'YYYY-MM-DD'),
  2  to_date('2024-06-01', 'YYYY-MM-DD'), to_date('2024-06-01', 'YYYY-MM-DD'), 106, 400000, 380000);

1 row created.

SQL> select E.NAME as PROJECT_LEADER, P.PRJ_NAME from EMP E join PRJ_DETAILS P on E.EMPCODE = P.LEAD_BY_EMPCODE
  2  where ACTUAL_END_DATE = END_DATE and ACTUAL_BUDGET <= BUDGET_ALLOCATED;

PROJECT_LE PRJ_NAME                                                             
---------- ----------                                                           
RAVI       Alpha                                                                
RAJ        Beta                                                                 

SQL> select E.NAME, E.SALARY, P.* from EMP E join PAY_CHECK P on E.EMPCODE = P.EMPCODE where extract(month from P.PAY_DATE) = 3;

no rows selected

SQL> insert into PAY_CHECK values (112, to_date('01-03-2021', 'dd-mm-yyyy'), 1800, NULL, NULL, NULL, 2500, 5000);
insert into PAY_CHECK values (112, to_date('01-03-2021', 'dd-mm-yyyy'), 1800, NULL, NULL, NULL, 2500, 5000)
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.VALID_INCREMENT) violated 


SQL> insert into PAY_CHECK values (113, to_date('05-03-2022', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 2200, 3000);

1 row created.

SQL> select E.NAME, E.SALARY, P.* from EMP E join PAY_CHECK P on E.EMPCODE = P.EMPCODE where extract(month from P.PAY_DATE) = 3;

NAME           SALARY    EMPCODE PAY_DATE  REGULAR_INCREMENT                    
---------- ---------- ---------- --------- -----------------                    
PERFORMANCE_INCENTIVE         DA         PF OTHER_INCENTIVES ADVANCE_TAX        
--------------------- ---------- ---------- ---------------- -----------        
ABHINDRA       180000        113 05-MAR-22              3000                    
                                                        2200        3000        
                                                                                

SQL> select E.NAME, E.SALARY, P.PAY_DATE, P.REGULAR_INCREMENT, P.OTHER_INCENTIVES, P.ADVANCE_TAX
  2  from EMP E join PAY_CHECK P on E.EMPCODE = P.EMPCODE where extract(month from P.PAY_DATE) = 3;

NAME           SALARY PAY_DATE  REGULAR_INCREMENT OTHER_INCENTIVES ADVANCE_TAX  
---------- ---------- --------- ----------------- ---------------- -----------  
ABHINDRA       180000 05-MAR-22              3000             2200        3000  

SQL> insert into PAY_CHECK values (112, to_date('01-03-2021', 'dd-mm-yyyy'), 2000, NULL, NULL, NULL, 2500, 5000);

1 row created.

SQL> select E.NAME, E.SALARY, P.PAY_DATE, P.REGULAR_INCREMENT, P.OTHER_INCENTIVES, P.ADVANCE_TAX
  2  from EMP E join PAY_CHECK P on E.EMPCODE = P.EMPCODE where extract(month from P.PAY_DATE) = 3;

NAME           SALARY PAY_DATE  REGULAR_INCREMENT OTHER_INCENTIVES ADVANCE_TAX  
---------- ---------- --------- ----------------- ---------------- -----------  
ABHINDRA       180000 05-MAR-22              3000             2200        3000  
PRAYAS         150000 01-MAR-21              2000             2500        5000  

SQL> select A.NAME as EMPLOYEE_NAME, B.NAME as HIGHER_AUTHORITY_NAME, B.PHONE from EMP A join EMP B on A.REPORTS_TO = B.EMPCODE;

EMPLOYEE_N HIGHER_AUT      PHONE                                                
---------- ---------- ----------                                                
ABHINDRA   RAJESH                                                               
PRAYAS     RAJESH                                                               
RAJESH     RAVI                                                                 
RAVI       VIJAY	                                                               
AJAY       RAJ                                                                  
BHASKAR    RAJ                                                                  
MANISH     RAJ                                                                  
VIJAY	     BHASKAR                                                              
RAJ        BHASKAR                                                              

9 rows selected.

SQL> select * from PRJ_DETAILS order by ACTUAL_END_DATE desc;

PRJ PRJ_NAME   START_DAT END_DATE  ACTUAL_EN LEAD_BY_EMPCODE BUDGET_ALLOCATED   
--- ---------- --------- --------- --------- --------------- ----------------   
ACTUAL_BUDGET                                                                   
-------------                                                                   
P3  UNICORN    03-SEP-21 10-OCT-23                       106          7500000   
      8000000                                                                   
                                                                                
P6  MARS       21-FEB-22 07-AUG-23                       110                    
                                                                                
                                                                                
P1  SPYDER     10-JAN-20 11-OCT-22                       102          2000000   
      1990000                                                                   
                                                                                

PRJ PRJ_NAME   START_DAT END_DATE  ACTUAL_EN LEAD_BY_EMPCODE BUDGET_ALLOCATED   
--- ---------- --------- --------- --------- --------------- ----------------   
ACTUAL_BUDGET                                                                   
-------------                                                                   
P9  Alpha      01-JAN-24 31-DEC-24 31-DEC-24             101           500000   
       450000                                                                   
                                                                                
P10 Beta       01-JUN-23 01-JUN-24 01-JUN-24             106           400000   
       380000                                                                   
                                                                                
P8  VENUS      05-MAR-20 18-NOV-23 25-NOV-23             107         12000000   
     11800000                                                                   
                                                                                

PRJ PRJ_NAME   START_DAT END_DATE  ACTUAL_EN LEAD_BY_EMPCODE BUDGET_ALLOCATED   
--- ---------- --------- --------- --------- --------------- ----------------   
ACTUAL_BUDGET                                                                   
-------------                                                                   
P7  SATURN     10-JAN-19 12-DEC-21 15-JAN-22             107         15000000   
     14500000                                                                   
                                                                                
P4  ZEUS       28-FEB-20 09-JUN-21 10-JAN-22             110          5500000   
      5000000                                                                   
                                                                                
P2  APOLLO     01-JAN-19 10-JUL-21 30-DEC-21             108          3000000   
      3600000                                                                   
                                                                                

PRJ PRJ_NAME   START_DAT END_DATE  ACTUAL_EN LEAD_BY_EMPCODE BUDGET_ALLOCATED   
--- ---------- --------- --------- --------- --------------- ----------------   
ACTUAL_BUDGET                                                                   
-------------                                                                   
P5  JUPITOR    07-AUG-18 04-FEB-20 01-NOV-20             110          9000000   
      9000000                                                                   
                                                                                

10 rows selected.

SQL> select E.NAME, S.SKILLNAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO order by ES.SKILL_EXPERIENCE desc;

NAME       SKILLNAME                                                            
---------- --------------------                                                 
BHASKAR    Oracle                                                               
AJAY       Oracle                                                               
VIJAY	     C++                                                                  
RAJESH     Full stack                                                           
BHASKAR    Full stack                                                           
MANISH     Android                                                              
RAJ        Oracle                                                               
MANISH     IOS                                                                  
VIJAY	     Android                                                              
RAJESH     Java                                                                 
RAJ        Python                                                               

NAME       SKILLNAME                                                            
---------- --------------------                                                 
RAVI       Python                                                               
RAJ        AZURE                                                                
VIJAY	     Java                                                                 
RAVI       Java                                                                 
RAVI       Full stack                                                           
AJAY       DOT NET                                                              

17 rows selected.

SQL> select E.NAME, F.DEP_NAME. F.AGE from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE = F.EMPNO where F.RELATIONSHIP = 'SON' order by E.NAME asc, F.AGE desc;
select E.NAME, F.DEP_NAME. F.AGE from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE = F.EMPNO where F.RELATIONSHIP = 'SON' order by E.NAME asc, F.AGE desc
               *
ERROR at line 1:
ORA-00904: "F"."DEP_NAME"."F"."AGE": invalid identifier 


SQL> select E.NAME, F.DEP_NAME, F.AGE from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE = F.EMPNO where F.RELATIONSHIP = 'SON' order by E.NAME asc, F.AGE desc;

NAME       DEP_NAME                    AGE                                      
---------- -------------------- ----------                                      
RAJESH     AJITH                        12                                      
RAVI       AAKANKSH                     11                                      
VIJAY	     SAI                          15                                      

SQL> select E.NAME, P.PRJ_NAME from EMP E (join WORK_EXP W on E.EMPCODE = W.EMPCODE) join PRJ_DETAILS P on W.PRJID = P.PRJID order by E.NAME asc, P.PRJ_NAME desc;
select E.NAME, P.PRJ_NAME from EMP E (join WORK_EXP W on E.EMPCODE = W.EMPCODE) join PRJ_DETAILS P on W.PRJID = P.PRJID order by E.NAME asc, P.PRJ_NAME desc
                                     *
ERROR at line 1:
ORA-00933: SQL command not properly ended 


SQL> select E.NAME, P.PRJ_NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID order by E.NAME asc, P.PRJ_NAME desc;

NAME       PRJ_NAME                                                             
---------- ----------                                                           
AJAY       APOLLO                                                               
BHASKAR    ZEUS                                                                 
BHASKAR    JUPITOR                                                              
MANISH     VENUS                                                                
MANISH     JUPITOR                                                              
MANISH     APOLLO                                                               
RAJ        ZEUS                                                                 
RAJ        UNICORN                                                              
RAJESH     UNICORN                                                              
RAJESH     SPYDER                                                               
RAVI       SPYDER                                                               

NAME       PRJ_NAME                                                             
---------- ----------                                                           
RAVI       JUPITOR                                                              
VIJAY	     SPYDER                                                               
VIJAY	     SATURN                                                               
VIJAY	     APOLLO                                                               

15 rows selected.

SQL> select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID where P.PRJ_NAME = 'SPYDER'
  2  union
  3  select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID where P.PRJ_NAME = 'APOLLO';

NAME                                                                            
----------                                                                      
AJAY                                                                            
MANISH                                                                          
RAJESH                                                                          
RAVI                                                                            
VIJAY	                                                                          

SQL> select E.NAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO where S.SKILLNAME = 'Oracle'
  2  union
  3  select E.NAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO where S.SKILLNAME = 'AZURE'
  4  
SQL> select E.NAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO where S.SKILLNAME = 'Oracle'
  2  union
  3  select E.NAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO where S.SKILLNAME = 'AZURE';

NAME                                                                            
----------                                                                      
AJAY                                                                            
BHASKAR                                                                         
RAJ                                                                             

SQL> select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID
  2  except
  3  select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID where P.PRJ_NAME = 'JUPITOR';
except
*
ERROR at line 2:
ORA-00933: SQL command not properly ended 


SQL> select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID
  2  minus
  3  select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID where P.PRJ_NAME = 'JUPITOR';

NAME                                                                            
----------                                                                      
AJAY                                                                            
RAJ                                                                             
RAJESH                                                                          
VIJAY	                                                                          

SQL> select NAME from EMP where REPORTS_TO = '';

no rows selected

SQL> select NAME from EMP where REPORTS_TO = NULL;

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

SQL> select NAME from EMP where REPORTS_TO is NULL;

NAME                                                                            
----------                                                                      
PRASAD                                                                          

SQL> select NAME from EMP where EMAIL like 'RA%';

no rows selected

SQL> select NAME from EMP where EMAIL like 'ra%';

NAME                                                                            
----------                                                                      
RAJ                                                                             
RAJESH                                                                          
RAVI                                                                            

SQL> select PRJ_NAME from PRJ_DETAILS where START_DATE >= to_date('01-01-2020', 'dd-mm-yyyy') and START_DATE <= to_date('14-12-2020', 'dd-mm-yyyy');

PRJ_NAME                                                                        
----------                                                                      
SPYDER                                                                          
ZEUS                                                                            
VENUS                                                                           

SQL> select A.NAME from EMP A join EMP_SKILL ES on ES.EMPNO = A.EMPCODE where ES.SKILLID in (select E.SKILLID from EMP_SKILL E where E.EMPCODE = 101);
select A.NAME from EMP A join EMP_SKILL ES on ES.EMPNO = A.EMPCODE where ES.SKILLID in (select E.SKILLID from EMP_SKILL E where E.EMPCODE = 101)
                                                                                                                                *
ERROR at line 1:
ORA-00904: "E"."EMPCODE": invalid identifier 


SQL> select A.NAME from EMP A join EMP_SKILL ES on ES.EMPNO = A.EMPCODE where ES.SKILLID in (select E.SKILLID from EMP_SKILL E where E.EMPNO = 101);

NAME                                                                            
----------                                                                      
RAJESH                                                                          
RAJESH                                                                          
RAVI                                                                            
RAVI                                                                            
RAVI                                                                            
VIJAY	                                                                          
RAJ                                                                             
BHASKAR                                                                         

8 rows selected.

SQL> select distinct A.NAME from EMP A join EMP_SKILL ES on ES.EMPNO = A.EMPCODE where ES.SKILLID in (select E.SKILLID from EMP_SKILL E where E.EMPNO = 101);

NAME                                                                            
----------                                                                      
RAVI                                                                            
BHASKAR                                                                         
RAJ                                                                             
VIJAY	                                                                          
RAJESH                                                                          

SQL> spool off;
