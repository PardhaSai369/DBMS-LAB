select * from CLIENT;
CLI NAME       PHONE          EMAIL                                             
--- ---------- -------------- --------------------                              
C2  LTS        +91-78389379   bbb@lts.com                                       
C3  RK         +44-67838934   ccc@rk.com                                        
C4  MMA        +31-77839093   ddd@mma.com                                       
C5  AKS        +81-66822903   eee@aks.com                                       
C6  GKS        +48-75628982   fff@gks.com                                       


select NAME, PHONE, EMAIL from EMP where DESIGNATION = 'DEVELOPER';
NAME            PHONE EMAIL                                                     
---------- ---------- --------------------                                      
RAJESH                rajesh@digisol.com                                        
MANISH                manish@digisol.com                                        
PRAYAS                prayas@digisol.com   

select NAME from EMP where REPORTS_TO = 106;
NAME                                                                            
----------                                                                      
AJAY                                                                            
BHASKAR                                                                         
MANISH      

select NAME, EMAIL from EMP where DESIGNATION = 'TECHNICAL HEAD' and QUALIFICATION = 'BTECH';
NAME       EMAIL                                                                
---------- --------------------                                                 
AJAY       ajay@digisol.com      

update EMP set SALARY = 150000 where EMPCODE = 112;
update EMP set SALARY = 180000 where EMPCODE = 113;
select NAME from EMP where SALARY >= 100000 and SALARY <= 200000;
NAME                                                                            
----------                                                                      
PRAYAS                                                                          
ABHINDRA    
select NAME from EMP where SALARY between 100000 and 200000;
NAME                                                                            
----------                                                                      
PRAYAS                                                                          
ABHINDRA                                                                                                                   

select SKILLID from EMP_SKILL where EMPNO = 101;
SKI                                                                             
---                                                                             
S01                                                                             
S02                                                                             
S03    

select S.SKILLNAME from EMP_SKILL E join SKILL S on E.SKILLID = S.SKILLID where E.EMPNO = 101;
SKILLNAME                                                                       
--------------------                                                            
Full stack                                                                      
Python                                                                          
Java    

select EMPCODE from WORK_EXP where (CLIENTID = 'C1' or CLIENTID = 'C2') and (RATING = 'A' or RATING = 'B');
   EMPCODE                                                                      
----------                                                                      
       102                                                                      
       105     

select E.NAME from EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE where W.CLIENTID = 'C2' and RATING = 'B';
NAME                                                                            
----------                                                                      
VIJAY	                                                                          
MANISH   

select F.DEP_NAME from FAMILY_DEPENDENTS F join EMP E on F.EMPNO = E.EMPCODE where E.NAME = 'RAVI';
DEP_NAME                                                                        
--------------------                                                            
AAKANKSH                                                                        
AARYA                                                                           
ANITHA         

select NAME, DESIGNATION, SALARY * 12 as ANNUAL_SALARY from EMP;
NAME       DESIGNATION          ANNUAL_SALARY                                   
---------- -------------------- -------------                                                          
PRAYAS     DEVELOPER                  1800000                                   
ABHINDRA   PROJECT MANAGER            2160000      

select E.NAME, F.DEP_NAME from EMP E full join FAMILY_DEPENDENTS F on E.EMPCODE = F.EMPNO;
NAME       DEP_NAME                                                             
---------- --------------------                                                 
RAJESH     AJITH                                                                
RAJESH     PRITHVI                                                              
RAVI       AAKANKSH                                                             
RAVI       AARYA                                                                
RAVI       ANITHA                                                               

insert into PRJ_DETAILS values ('P9', 'Alpha', to_date('2024-01-01', 'YYYY-MM-DD'), 
to_date('2024-12-31', 'YYYY-MM-DD'), to_date('2024-12-31', 'YYYY-MM-DD'), 101, 500000, 450000);
insert into PRJ_DETAILS values ('P10', 'Beta', to_date('2023-06-01', 'YYYY-MM-DD'), 
to_date('2024-06-01', 'YYYY-MM-DD'), to_date('2024-06-01', 'YYYY-MM-DD'), 106, 400000, 380000);
select E.NAME as PROJECT_LEADER, P.PRJ_NAME from EMP E join PRJ_DETAILS P on E.EMPCODE = P.LEAD_BY_EMPCODE 
where ACTUAL_END_DATE = END_DATE and ACTUAL_BUDGET <= BUDGET_ALLOCATED;
PROJECT_LE PRJ_NAME                                                             
---------- ----------                                                           
RAVI       Alpha                                                                
RAJ        Beta         

insert into PAY_CHECK values (112, to_date('01-03-2021', 'dd-mm-yyyy'), 2000, NULL, NULL, NULL, 2500, 5000);
insert into PAY_CHECK values (113, to_date('05-03-2022', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 2200, 3000);
select E.NAME, E.SALARY, P.PAY_DATE, P.REGULAR_INCREMENT, P.OTHER_INCENTIVES, P.ADVANCE_TAX 
from EMP E join PAY_CHECK P on E.EMPCODE = P.EMPCODE where extract(month from P.PAY_DATE) = 3;
NAME           SALARY PAY_DATE  REGULAR_INCREMENT OTHER_INCENTIVES ADVANCE_TAX  
---------- ---------- --------- ----------------- ---------------- -----------  
ABHINDRA       180000 05-MAR-22              3000             2200        3000  
PRAYAS         150000 01-MAR-21              2000             2500        5000  

select A.NAME as EMPLOYEE_NAME, B.NAME as HIGHER_AUTHORITY_NAME, B.PHONE from EMP A join EMP B on A.REPORTS_TO = B.EMPCODE;
EMPLOYEE_N HIGHER_AUT      PHONE                                                
---------- ---------- ----------                                                
ABHINDRA   RAJESH                                                               
PRAYAS     RAJESH                                                               
RAJESH     RAVI                                                                 
RAVI       VIJAY	                                                               
AJAY       RAJ                          

select * from PRJ_DETAILS order by ACTUAL_END_DATE desc;
PRJ PRJ_NAME   START_DAT END_DATE  ACTUAL_EN LEAD_BY_EMPCODE BUDGET_ALLOCATED   ACTUAL_BUDGET                                                                   
--- ---------- --------- --------- --------- --------------- ----------------   -------------                                                    
P3  UNICORN    03-SEP-21 10-OCT-23                       106          7500000   8000000                                                                                                                             
P6  MARS       21-FEB-22 07-AUG-23                       110                                                                                                                                                     
P1  SPYDER     10-JAN-20 11-OCT-22                       102          2000000   1990000                                                                                                                         
P9  Alpha      01-JAN-24 31-DEC-24 31-DEC-24             101           500000   450000                
P10 Beta       01-JUN-23 01-JUN-24 01-JUN-24             106           400000   380000
                                                                          
select E.NAME, S.SKILLNAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO order by ES.SKILL_EXPERIENCE desc;
NAME       SKILLNAME                                                            
---------- --------------------                                                 
BHASKAR    Oracle                                                               
AJAY       Oracle                                                               
VIJAY	     C++                                                                  
RAJESH     Full stack                                                           
BHASKAR    Full stack                                     

select E.NAME, F.DEP_NAME, F.AGE from EMP E join FAMILY_DEPENDENTS F on E.EMPCODE = F.EMPNO where F.RELATIONSHIP = 'SON' order by E.NAME asc, F.AGE desc;
NAME       DEP_NAME                    AGE                                      
---------- -------------------- ----------                                      
RAJESH     AJITH                        12                                      
RAVI       AAKANKSH                     11                                      
VIJAY	   SAI                          15      

select E.NAME, P.PRJ_NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID order by E.NAME asc, P.PRJ_NAME desc;
NAME       PRJ_NAME                                                             
---------- ----------                                                           
AJAY       APOLLO                                                               
BHASKAR    ZEUS                                                                 
BHASKAR    JUPITOR                                                              
MANISH     VENUS                                                                
MANISH     JUPITOR          

select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID where P.PRJ_NAME = 'SPYDER'
union 
select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID where P.PRJ_NAME = 'APOLLO';
NAME                                                                            
----------                                                                      
AJAY                                                                            
MANISH                                                                          
RAJESH                                                                          
RAVI                                                                            
VIJAY	   

select E.NAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO where S.SKILLNAME = 'Oracle'
union 
select E.NAME from EMP E join (SKILL S join EMP_SKILL ES on ES.SKILLID = S.SKILLID) on E.EMPCODE = ES.EMPNO where S.SKILLNAME = 'AZURE';
NAME                                                                            
----------                                                                      
AJAY                                                                            
BHASKAR                                                                         
RAJ          

select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID
minus
select E.NAME from PRJ_DETAILS P join (EMP E join WORK_EXP W on E.EMPCODE = W.EMPCODE) on W.PRJID = P.PRJID where P.PRJ_NAME = 'JUPITOR';
NAME                                                                            
----------                                                                      
AJAY                                                                            
RAJ                                                                             
RAJESH                                                                          
VIJAY	              

select NAME from EMP where REPORTS_TO is NULL;
NAME                                                                            
----------                                                                      
PRASAD                     

select NAME from EMP where EMAIL like 'ra%';
NAME                                                                            
----------                                                                      
RAJ                                                                             
RAJESH                                                                          
RAVI                                                                            

select PRJ_NAME from PRJ_DETAILS where START_DATE >= to_date('01-01-2020', 'dd-mm-yyyy') and START_DATE <= to_date('14-12-2020', 'dd-mm-yyyy');
PRJ_NAME                                                                        
----------                                                                      
SPYDER                                                                          
ZEUS                                                                            
VENUS      

select distinct A.NAME from EMP A join EMP_SKILL ES on ES.EMPNO = A.EMPCODE where ES.SKILLID in (select E.SKILLID from EMP_SKILL E where E.EMPNO = 101);
NAME                                                                            
----------                                                                      
RAVI                                                                            
BHASKAR                                                                         
RAJ                                                                             
VIJAY	                                                                          
RAJESH     