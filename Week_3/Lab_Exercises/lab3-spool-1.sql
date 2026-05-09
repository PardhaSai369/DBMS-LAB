SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (100, 'RAJESH', 'BTECH', 'rajesh@digisol.com', 'DEVELOPER');

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (101, 'RAVI', 'MTECH', 'ravi@digisol.com', 'PROJECT LEADER');

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (102, 'VIJAY	', 'BTECH', 'vijay@digisol.com', 'PROJECT MANAGER');

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (108, 'AJAY', 'BTECH', 'ajay@digisol.com', 'TECHNICAL HEAD');

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (110, 'BHASKAR', 'MTECH', 'bhaskar@digisol.com', 'PROJECT DIRECTOR');

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (106, 'RAJ', 'MSC', 'raj@digisol.com', 'PROJECT LEADER');

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (105, 'MANISH', 'MCA', 'manish@digisol.com', 'DEVELOPER');

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (106, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL);
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (106, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL)
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated 


SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (107, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL);

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION) values (102, 'RAKESH', 'MTECH');
insert into EMP (EMPCODE, NAME, QUALIFICATION) values (102, 'RAKESH', 'MTECH')
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated 


SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, DESIGNATION) values (108, 'RAKESH', 'MTECH', 'DEVELOPER');
insert into EMP (EMPCODE, NAME, QUALIFICATION, DESIGNATION) values (108, 'RAKESH', 'MTECH', 'DEVELOPER')
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated 


SQL> insert into EMP (EMPCODE, QUALIFICATION) values (109, 'MBA');
insert into EMP (EMPCODE, QUALIFICATION) values (109, 'MBA')
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.VALID_QUALIF) violated 


SQL> insert into EMP (EMPCODE, DESIGNATION) values (110, 'S.ENGINEER');
insert into EMP (EMPCODE, DESIGNATION) values (110, 'S.ENGINEER')
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated 


SQL> insert into EMP (EMPCODE, NAME, EMAIL) values (111, 'RAJ', 'raj@digisol.com');
insert into EMP (EMPCODE, NAME, EMAIL) values (111, 'RAJ', 'raj@digisol.com')
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.UNQ_EMAIL) violated 


SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (112, 'PRAYAS', 'MTECH', 'prayas@digisol.com', 'DEVELOPER', 100);

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (113, 'ABHINDRA', 'MSC', 'abhindra@digisol.com', 'PROJECT MANAGER', 100);

1 row created.

SQL> update EMP set REPORTS_TO = 101 where EMPCODE = 100;

1 row updated.

SQL> update EMP set REPORTS_TO = 102 where EMPCODE = 101;

1 row updated.

SQL> update EMP set REPORTS_TO = 110 where EMPCODE = 102;

1 row updated.

SQL> update EMP set REPORTS_TO = 102 where EMPCODE = 108;

1 row updated.

SQL> update EMP set REPORTS_TO = 106 where EMPCODE = 110;

1 row updated.

SQL> update EMP set REPORTS_TO = 110 where EMPCODE = 106;

1 row updated.

SQL> update EMP set REPORTS_TO = 106 where EMPCODE = 105;

1 row updated.

SQL> insert into SKILL values ('S01', 'Full stack');

1 row created.

SQL> insert into SKILL values ('S02', 'Python');

1 row created.

SQL> insert into SKILL values ('S03', 'Java');

1 row created.

SQL> insert into SKILL values ('S04', 'C++');

1 row created.

SQL> insert into SKILL values ('S06', 'Oracle');

1 row created.

SQL> insert into SKILL values ('S07', 'Android');

1 row created.

SQL> insert into SKILL values ('S08', 'AZURE');

1 row created.

SQL> insert into SKILL values ('S09', 'DOT NET');

1 row created.

SQL> insert into SKILL values ('S10', 'IOS');

1 row created.

SQL> insert into SKILL values ('S11', 'Data Analysis');

1 row created.

SQL> insert into SKILL values ('S12', 'Performance Analysis');

1 row created.

SQL> commit;

Commit complete.

SQL> insert into CLIENT values ('C1', 'ABC', '+48-87489389', 'aaa@abc.com');

1 row created.

SQL> insert into CLIENT values ('C2', 'LTS', '+91-78389379', 'bbb@lts.com');

1 row created.

SQL> insert into CLIENT values ('C3', 'RK', '+44-67838934', 'ccc@rk.com');

1 row created.

SQL> insert into CLIENT values ('C4', 'MMA', '+31-77839093', 'ddd@mma.com');

1 row created.

SQL> insert into CLIENT values ('C5', 'AKS', '+81-66822903', 'eee@aks.com');

1 row created.

SQL> insert into CLIENT values ('C6', 'GKS', '+78-75628982', 'fff@gks.com');
insert into CLIENT values ('C6', 'GKS', '+78-75628982', 'fff@gks.com')
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.PHONE_FORMAT) violated 


SQL> insert into CLIENT values ('C6', 'GKS', '+48-75628982', 'fff@gks.com');

1 row created.

SQL> insert into CLIENT values ('C7', 'BB', '+91-64839839', 'ggg@bb.com');

1 row created.

SQL> insert into CLIENT (CLIENTID, NAME, PHONE) values ('C8', 'ABT', '+97-67554667');
insert into CLIENT (CLIENTID, NAME, PHONE) values ('C8', 'ABT', '+97-67554667')
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.PHONE_FORMAT) violated 


SQL> insert into CLIENT (CLIENTID, NAME, PHONE) values ('C8', 'ABT', '+91-67554667');

1 row created.

SQL> insert into CLIENT (CLIENTID, NAME, EMAIL) values ('C9', 'XYZ','xyz.ab.com');
insert into CLIENT (CLIENTID, NAME, EMAIL) values ('C9', 'XYZ','xyz.ab.com')
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.VALID_NAME) violated 


SQL> insert into CLIENT (CLIENTID, NAME, EMAIL) values ('C9', 'XYZ','xyz@ab.com');

1 row created.

SQL> commit;

Commit complete.

SQL> insert into EMP_SKILL values (100, 'S1', 15);
insert into EMP_SKILL values (100, 'S1', 15)
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.FK_SKILLID) violated - parent key not 
found 


SQL> insert into EMP_SKILL values (100, 'S01', 15);

1 row created.

SQL> insert into EMP_SKILL values (100, 'S03', 10);

1 row created.

SQL> insert into EMP_SKILL values (101, 'S01', 6);

1 row created.

SQL> insert into EMP_SKILL values (101, 'S02', 10);

1 row created.

SQL> insert into EMP_SKILL values (102, 'S04', 18);

1 row created.

SQL> insert into EMP_SKILL values (110, 'S01', 14);

1 row created.

SQL> insert into EMP_SKILL values (110, 'S06', 20);

1 row created.

SQL> 
SQL> insert into EMP_SKILL values (106, 'S02', 10);

1 row created.

SQL> insert into EMP_SKILL values (106, 'S06', 12);

1 row created.

SQL> insert into EMP_SKILL values (106, 'S08', 10);

1 row created.

SQL> insert into EMP_SKILL values (108, 'S09', 5);

1 row created.

SQL> insert into EMP_SKILL values (108, 'S06', 18);

1 row created.

SQL> insert into EMP_SKILL values (105, 'S07', 12);

1 row created.

SQL> insert into EMP_SKILL values (105, 'S10', 11);

1 row created.

SQL> insert into EMP_SKILL values (101, 'S02', 7);
insert into EMP_SKILL values (101, 'S02', 7)
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.PK_EMPNO_SKILLID) violated 


SQL> insert into EMP_SKILL values (101, 'S03', 7)
  2  
SQL> insert into EMP_SKILL values (101, 'S03', 7);

1 row created.

SQL> commit;

Commit complete.

SQL> insert into CLIENT values ('C10', 'FSF', '+48-30248903', 'hhh@fsf.com');

1 row created.

SQL> insert into CLIENT values ('C11', 'OFM', '+81-23939084', 'iii@ofm.com');

1 row created.

SQL> insert into EMP_SKILL values (102, 'S07', 11);

1 row created.

SQL> insert into EMP_SKILL values (102, 'S03', 9);

1 row created.

SQL> commit;

Commit complete.

SQL> insert into WORK_EXP values (100, 'P1', 20, 'C1', 'A');
insert into WORK_EXP values (100, 'P1', 20, 'C1', 'A')
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.SYS_C00109247) violated - parent key 
not found 


SQL> 
SQL> insert into PRJ_DETAILS (PRJ_ID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P1', 'SPYDER', TO_DATE('10-01-2020', 'dd-mm-yyyy'), TO_DATE('11-OCt-2022', 'dd-mm-yyyy'), 102, 2000000, 1990000);
insert into PRJ_DETAILS (PRJ_ID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
                         *
ERROR at line 1:
ORA-00904: "PRJ_ID": invalid identifier 


SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P1', 'SPYDER', TO_DATE('10-01-2020', 'dd-mm-yyyy'), TO_DATE('11-OCt-2022', 'dd-mm-yyyy'), 102, 2000000, 1990000);

1 row created.

SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P2', 'APOLLO', TO_DATE('01-01-2019', 'dd-mm-yyyy'), TO_DATE('11-JUL-2021', 'dd-mm-yyyy'), 108, 3000000, 3600000);

1 row created.

SQL> update PRJ_DETAILS set ACTUAL_END_DATE=TO_DATE('30-12-2021', 'dd-mm-yyyy') where PRJID='P2';

1 row updated.

SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P3', 'UNICORN', TO_DATE('03-09-2021', 'dd-mm-yyyy'), TO_DATE('10-OCT-2023', 'dd-mm-yyyy'), 106, 7500000, 8000000);

1 row created.

SQL> update PRJ_DETAILS set END_DATE=TO_DATE('10-JUL-2021', 'dd-mm-yyyy') where PRJID='P2';

1 row updated.

SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P4', 'ZEUS', TO_DATE('28-02-2020', 'dd-mm-yyyy'), TO_DATE('09-JUN-2021', 'dd-mm-yyyy'), TO_DATE('10-01-2022', 'dd-mm-yyyy'), 110, 5500000, 5000000);

1 row created.

SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P5', 'JUPITOR', TO_DATE('07-08-2018', 'dd-mm-yyyy'), TO_DATE('04-FEB-2020', 'dd-mm-yyyy'), TO_DATE('01-NOV-2020', 'dd-mm-yyyy'), 110, 9000000, 9000000);

1 row created.

SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE) values
  2  ('P6', 'MARS', TO_DATE('21-2-2022', 'dd-mm-yyyy'), TO_DATE('07-AUG-2020', 'dd-mm-yyyy'), 110);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE) values
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.END_DATE_GREATER_START_DATE) violated 


SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE) values
  2  ('P6', 'MARS', TO_DATE('21-2-2022', 'dd-mm-yyyy'), TO_DATE('07-AUG-2023', 'dd-mm-yyyy'), 110);

1 row created.

SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME) values (NULL, 'XXX');
insert into PRJ_DETAILS (PRJID, PRJ_NAME) values (NULL, 'XXX')
                                                  *
ERROR at line 1:
ORA-01400: cannot insert NULL into ("DSE095"."PRJ_DETAILS"."PRJID") 


SQL> insert into PRJ_DETAILS (PRJID, LEAD_BY_EMPCODE) values ('P7', 123);
insert into PRJ_DETAILS (PRJID, LEAD_BY_EMPCODE) values ('P7', 123)
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.FK_LEAD_EMP) violated - parent key not 
found 


SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P6', 'SATURN', TO_DATE('10-01-2019', 'dd-mm-yyyy'), TO_DATE('12-DEC-2021', 'dd-mm-yyyy'), TO_DATE('15-JAN-2022', 'dd-mm-yyyy'), 107, 15000000, 14500000);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.PK_PRJID) violated 


SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  
SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P7', 'SATURN', TO_DATE('10-01-2019', 'dd-mm-yyyy'), TO_DATE('12-DEC-2021', 'dd-mm-yyyy'), TO_DATE('15-JAN-2022', 'dd-mm-yyyy'), 107, 15000000, 14500000);

1 row created.

SQL> insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values
  2  ('P8', 'VENUS', TO_DATE('05-03-2020', 'dd-mm-yyyy'), TO_DATE('18-NOV-2023', 'dd-mm-yyyy'), TO_DATE('25-NOV-2023', 'dd-mm-yyyy'), 107, 12000000, 11800000);

1 row created.

SQL> insert into WORK_EXP values (100, 'P1', 20, 'C1', 'A');

1 row created.

SQL> insert into WORK_EXP values (100, 'P3', 15, 'C3', 'A');

1 row created.

SQL> insert into WORK_EXP values (101, 'P1', 16, 'C1', 'A');

1 row created.

SQL> insert into WORK_EXP values (102, 'P2', 18, 'C2', 'B');

1 row created.

SQL> insert into WORK_EXP values (102, 'P1', 18, 'C1', 'A');

1 row created.

SQL> insert into WORK_EXP values (108, 'P2', 12, 'C2', 'C');

1 row created.

SQL> insert into WORK_EXP values (106, 'P3', 20, 'C3', 'C');

1 row created.

SQL> insert into WORK_EXP values (106, 'P4', 10, 'C4', 'C');

1 row created.

SQL> insert into WORK_EXP values (105, 'P2', 19, 'C2', 'B');

1 row created.

SQL> insert into WORK_EXP values (110, 'P4', 12, 'C4', 'B');

1 row created.

SQL> insert into WORK_EXP values (110, 'P5', 16, 'C8', 'A');

1 row created.

SQL> insert into WORK_EXP values (105, 'P5', 5, 'C5', 'D');
insert into WORK_EXP values (105, 'P5', 5, 'C5', 'D')
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.VALID_RATING) violated 


SQL> insert into WORK_EXP values (105, 'P5', 5, 'C5', 'C');

1 row created.

SQL> insert into WORK_EXP values (111, 'P5', 5, 'C5', 'C');
insert into WORK_EXP values (111, 'P5', 5, 'C5', 'C')
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.SYS_C00109246) violated - parent key 
not found 


SQL> insert into WORK_EXP values (101, 'P5', 5, 'C5', 'C');

1 row created.

SQL> insert into WORK_EXP values (102, 'P7', 20, 'C10', 'A');

1 row created.

SQL> insert into WORK_EXP values (105, 'P8', 15, 'C11', 'B');

1 row created.

SQL> commit;

Commit complete.

SQL> insert into MEDICAL_POLICY (100, 'MED001', 10000, to_date('10-12-2020', 'dd-mm-yyyy');
insert into MEDICAL_POLICY (100, 'MED001', 10000, to_date('10-12-2020', 'dd-mm-yyyy')
                            *
ERROR at line 1:
ORA-00928: missing SELECT keyword 


SQL> insert into MEDICAL_POLICY values (100, 'MED001', 10000, to_date('10-12-2020', 'dd-mm-yyyy');
insert into MEDICAL_POLICY values (100, 'MED001', 10000, to_date('10-12-2020', 'dd-mm-yyyy')
                                                                                           *
ERROR at line 1:
ORA-00917: missing comma 


SQL> insert into MEDICAL_POLICY values (100, 'MED001', 10000, to_date('10-12-2020', 'dd-mm-yyyy'));

1 row created.

SQL> insert into MEDICAL_POLICY values (101, 'MED003', 12000, to_date('15-12-2020', 'dd-mm-yyyy'));

1 row created.

SQL> insert into MEDICAL_POLICY values (100, 'MED001', 10000, to_date('10-01-2021', 'dd-mm-yyyy'));

1 row created.

SQL> insert into MEDICAL_POLICY values (101, 'MED003', 12000, to_date('15-01-2021', 'dd-mm-yyyy'));

1 row created.

SQL> insert into MEDICAL_POLICY values (103, 'MED004', 9000, to_date('21-01-2021', 'dd-mm-yyyy'));
insert into MEDICAL_POLICY values (103, 'MED004', 9000, to_date('21-01-2021', 'dd-mm-yyyy'))
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.SYS_C00109255) violated - parent key 
not found 


SQL> insert into MEDICAL_POLICY values (106, 'MED004', 9000, to_date('21-01-2021', 'dd-mm-yyyy'));

1 row created.

SQL> insert into MEDICAL_POLICY values (102, 'MED005', 15000, to_date('03-01-2021', 'dd-mm-yyyy'));

1 row created.

SQL> insert into MEDICAL_POLICY values (108, 'MED001', 10000, to_date('06-12-2020', 'dd-mm-yyyy'));

1 row created.

SQL> commit;

Commit complete.

SQL> insert into FAMILY_DEPENDANTS values (100, 'AJITH', 'SON', 12);
insert into FAMILY_DEPENDANTS values (100, 'AJITH', 'SON', 12)
            *
ERROR at line 1:
ORA-00942: table or view does not exist 


SQL> insert into FAMILY_DEPENDANTS values (100, 'PRITHVI', 'DAUGTHER', 9);
insert into FAMILY_DEPENDANTS values (100, 'PRITHVI', 'DAUGTHER', 9)
            *
ERROR at line 1:
ORA-00942: table or view does not exist 


SQL> insert into FAMILY_DEPENDANTS values (101, 'AARYA', 'DAUGTHER', 17);
insert into FAMILY_DEPENDANTS values (101, 'AARYA', 'DAUGTHER', 17)
            *
ERROR at line 1:
ORA-00942: table or view does not exist 


SQL> insert into FAMILY_DEPENDANTS values (101, 'AAKANKSH', 'SON', 11);
insert into FAMILY_DEPENDANTS values (101, 'AAKANKSH', 'SON', 11)
            *
ERROR at line 1:
ORA-00942: table or view does not exist 


SQL> insert into FAMILY_DEPENDENTS values (100, 'AJITH', 'SON', 12);

1 row created.

SQL> insert into FAMILY_DEPENDENTS values (100, 'PRITHVI', 'DAUGTHER', 9);

1 row created.

SQL> insert into FAMILY_DEPENDENTS values (101, 'AARYA', 'DAUGTHER', 17);

1 row created.

SQL> insert into FAMILY_DEPENDENTS values (101, 'AAKANKSH', 'SON', 11);

1 row created.

SQL> insert into FAMILY_DEPENDENTS values (101, 'ANITHA', 'SPOUSE', 43);

1 row created.

SQL> commit;

Commit complete.

SQL> insert into FAMILY_DEPENDENTS values (102, 'SAI', 'SON', 15);

1 row created.

SQL> insert into FAMILY_DEPENDENTS values (105, 'PRIYA', 'SPOUSE', 36);

1 row created.

SQL> insert into PAY_CHECK values (100, to_date('01-12-2020'), 2000, NULL, NULL, NULL, 2500, 5000);
insert into PAY_CHECK values (100, to_date('01-12-2020'), 2000, NULL, NULL, NULL, 2500, 5000)
                                           *
ERROR at line 1:
ORA-01843: not a valid month 


SQL> insert into PAY_CHECK values (100, to_date('01-12-2020', 'dd-mm-yyyy'), 2000, NULL, NULL, NULL, 2500, 5000);

1 row created.

SQL> insert into PAY_CHECK values (101, to_date('01-12-2020', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 5000, 7000);

1 row created.

SQL> insert into PAY_CHECK values (102, to_date('01-12-2020', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 3600, 7000);

1 row created.

SQL> insert into PAY_CHECK values (100, to_date('01-01-2021', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 450, 4000);

1 row created.

SQL> insert into PAY_CHECK values (101, to_date('01-01-2021', 'dd-mm-yyyy'), 2000, NULL, NULL, NULL, 2100, 4000);

1 row created.

SQL> insert into PAY_CHECK values (102, to_date('01-01-2021', 'dd-mm-yyyy'), 5000, NULL, NULL, NULL, NULL, 9000);

1 row created.

SQL> insert into PAY_CHECK values (103, to_date('02-01-2021', 'dd-mm-yyyy'), 7000, NULL, NULL, NULL, 900, 3000);
insert into PAY_CHECK values (103, to_date('02-01-2021', 'dd-mm-yyyy'), 7000, NULL, NULL, NULL, 900, 3000)
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.SYS_C00109258) violated - parent key 
not found 


SQL> insert into PAY_CHECK values (106, to_date('02-01-2021', 'dd-mm-yyyy'), 7000, NULL, NULL, NULL, 900, 3000);

1 row created.

SQL> insert into PAY_CHECK values (105, to_date('02-02-2021', 'dd-mm-yyyy'), 5000, NULL, NULL, NULL, 3500, 7000);

1 row created.

SQL> insert into PAY_CHECK values (108, to_date('03-02-2021', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 2000, 3700);

1 row created.

SQL> commit;

Commit complete.

SQL> delete from EMP where EMPCODE=100;
delete from EMP where EMPCODE=100
*
ERROR at line 1:
ORA-02292: integrity constraint (DSE095.FK_EMPNO) violated - child record found 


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
TECHNICAL HEAD                         102                                      
                                                                                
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
DEVELOPER                              100                                      
                                                                                

   EMPCODE NAME       QUALIFI      PHONE EMAIL                                  
---------- ---------- ------- ---------- --------------------                   
DESIGNATION              SALARY REPORTS_TO                                      
-------------------- ---------- ----------                                      
       113 ABHINDRA   MSC                abhindra@digisol.com                   
PROJECT MANAGER                        100                                      
                                                                                

10 rows selected.

SQL> update EMP set EMAIL = 'rajesh@digital.com' where EMPCODE = 100;
update EMP set EMAIL = 'rajesh@digital.com' where EMPCODE = 100
*
ERROR at line 1:
ORA-02290: check constraint (DSE095.EMAIL_DOMAIN) violated 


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
TECHNICAL HEAD                         102                                      
                                                                                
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
DEVELOPER                              100                                      
                                                                                

   EMPCODE NAME       QUALIFI      PHONE EMAIL                                  
---------- ---------- ------- ---------- --------------------                   
DESIGNATION              SALARY REPORTS_TO                                      
-------------------- ---------- ----------                                      
       113 ABHINDRA   MSC                abhindra@digisol.com                   
PROJECT MANAGER                        100                                      
                                                                                

10 rows selected.

SQL> update WORK_EXP set PRJID = 'P9' where EMPCODE = 111;

0 rows updated.

SQL> select * from WORK_EXP;

   EMPCODE PRJ WORK_EXPERIENCE CLI R                                            
---------- --- --------------- --- -                                            
       100 P1               20 C1  A                                            
       100 P3               15 C3  A                                            
       101 P1               16 C1  A                                            
       102 P2               18 C2  B                                            
       102 P1               18 C1  A                                            
       108 P2               12 C2  C                                            
       106 P3               20 C3  C                                            
       106 P4               10 C4  C                                            
       105 P2               19 C2  B                                            
       110 P4               12 C4  B                                            
       110 P5               16 C8  A                                            

   EMPCODE PRJ WORK_EXPERIENCE CLI R                                            
---------- --- --------------- --- -                                            
       105 P5                5 C5  C                                            
       101 P5                5 C5  C                                            
       102 P7               20 C10 A                                            
       105 P8               15 C11 B                                            

15 rows selected.

SQL> commit;

Commit complete.

SQL> delete from CLIENT where CLIENTID = 'C1';

1 row deleted.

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

SQL> commit;

Commit complete.

SQL> delete from FAMILY_DEPENDENTS where EMPNO = 100;

2 rows deleted.

SQL> rollback;

Rollback complete.

SQL> update EMP set SALARY = SALARY * 1.01 where DESIGNATION = 'DEVELOPER';

3 rows updated.

SQL> update EMP set REPORTS_TO = 106 where EMPCODE = 108;

1 row updated.

SQL> update EMP set REPORTS_TO = 117 where EMPCODE = 108;
update EMP set REPORTS_TO = 117 where EMPCODE = 108
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.FK_REPORTS_TO_EMPCODE) violated - 
parent key not found 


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
DEVELOPER                              100                                      
                                                                                

   EMPCODE NAME       QUALIFI      PHONE EMAIL                                  
---------- ---------- ------- ---------- --------------------                   
DESIGNATION              SALARY REPORTS_TO                                      
-------------------- ---------- ----------                                      
       113 ABHINDRA   MSC                abhindra@digisol.com                   
PROJECT MANAGER                        100                                      
                                                                                

10 rows selected.

SQL> commit;

Commit complete.

SQL> spool off
