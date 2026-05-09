insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (100, 'RAJESH', 'BTECH', 'rajesh@digisol.com', 'DEVELOPER');
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (101, 'RAVI', 'MTECH', 'ravi@digisol.com', 'PROJECT LEADER');
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (102, 'VIJAY', 'BTECH', 'vijay@digisol.com', 'PROJECT MANAGER');
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (108, 'AJAY', 'BTECH', 'ajay@digisol.com', 'TECHNICAL HEAD');
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (110, 'BHASKAR', 'MTECH', 'bhaskar@digisol.com', 'PROJECT DIRECTOR');
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (106, 'RAJ', 'MSC', 'raj@digisol.com', 'PROJECT LEADER');
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (105, 'MANISH', 'MCA', 'manish@digisol.com', 'DEVELOPER');

-- Error records
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (106, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL);
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (107, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL);

insert into EMP (EMPCODE, NAME, QUALIFICATION) values (102, 'RAKESH', 'MTECH');
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated

insert into EMP (EMPCODE, NAME, QUALIFICATION, DESIGNATION) values (108, 'RAKESH', 'MTECH', 'DEVELOPER');
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated

insert into EMP (EMPCODE, QUALIFICATION) values (109, 'MBA');
ORA-02290: check constraint (DSE095.VALID_QUALIF) violated

insert into EMP (EMPCODE, DESIGNATION) values (110, 'S.ENGINEER');
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated

insert into EMP (EMPCODE, NAME, EMAIL) values (111, 'RAJ', 'raj@digisol.com');
ORA-00001: unique constraint (DSE095.UNQ_EMAIL) violated

-- 2 own records
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (112, 'PRAYAS', 'MTECH', 'prayas@digisol.com', 'DEVELOPER', 100);
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (113, 'ABHINDRA', 'MSC', 'abhindra@digisol.com', 'PROJECT MANAGER', 100);


update EMP set REPORTS_TO = 101 where EMPCODE = 100;
update EMP set REPORTS_TO = 102 where EMPCODE = 101;
update EMP set REPORTS_TO = 110 where EMPCODE = 102;
update EMP set REPORTS_TO = 102 where EMPCODE = 108;
update EMP set REPORTS_TO = 106 where EMPCODE = 110;
update EMP set REPORTS_TO = 110 where EMPCODE = 106;
update EMP set REPORTS_TO = 106 where EMPCODE = 105;

insert into SKILL values ('S01', 'Full stack');
insert into SKILL values ('S02', 'Python');
insert into SKILL values ('S03', 'Java');
insert into SKILL values ('S04', 'C++');
insert into SKILL values ('S06', 'Oracle');
insert into SKILL values ('S07', 'Android');
insert into SKILL values ('S08', 'AZURE');
insert into SKILL values ('S09', 'DOT NET');
insert into SKILL values ('S10', 'IOS');
insert into SKILL values ('S11', 'Data Analysis');
insert into SKILL values ('S12', 'Performance Analysis');

insert into CLIENT values ('C1', 'ABC', '+48-87489389', 'aaa@abc.com');
insert into CLIENT values ('C2', 'LTS', '+91-78389379', 'bbb@lts.com');
insert into CLIENT values ('C3', 'RK', '+44-67838934', 'ccc@rk.com');
insert into CLIENT values ('C4', 'MMA', '+31-77839093', 'ddd@mma.com');
insert into CLIENT values ('C5', 'AKS', '+81-66822903', 'eee@aks.com');

insert into CLIENT values ('C6', 'GKS', '+78-75628982', 'fff@gks.com'); -- Error
ORA-02290: check constraint (DSE095.PHONE_FORMAT) violated
insert into CLIENT values ('C6', 'GKS', '+48-75628982', 'fff@gks.com'); -- Correction

insert into CLIENT values ('C7', 'BB', '+91-64839839', 'ggg@bb.com');

insert into CLIENT (CLIENTID, NAME, PHONE) values ('C8', 'ABT', '+97-67554667'); -- Error
ORA-02290: check constraint (DSE095.PHONE_FORMAT) violated
insert into CLIENT (CLIENTID, NAME, PHONE) values ('C8', 'ABT', '+91-67554667'); -- Correction

insert into CLIENT (CLIENTID, NAME, EMAIL) values ('C9', 'XYZ','xyz.ab.com'); -- Error
ORA-02290: check constraint (DSE095.VALID_NAME) violated
insert into CLIENT (CLIENTID, NAME, EMAIL) values ('C9', 'XYZ','xyz@ab.com'); -- Correction

-- Own records
insert into CLIENT values ('C10', 'FSF', '+48-30248903', 'hhh@fsf.com');
insert into CLIENT values ('C11', 'OFM', '+81-23939084', 'iii@ofm.com');

insert into EMP_SKILL values (100, 'S01', 15);
insert into EMP_SKILL values (100, 'S03', 10);
insert into EMP_SKILL values (101, 'S01', 6);
insert into EMP_SKILL values (101, 'S02', 10);
insert into EMP_SKILL values (102, 'S04', 18);
insert into EMP_SKILL values (110, 'S01', 14);
insert into EMP_SKILL values (110, 'S06', 20);
insert into EMP_SKILL values (106, 'S02', 10);
insert into EMP_SKILL values (106, 'S06', 12);
insert into EMP_SKILL values (106, 'S08', 10);
insert into EMP_SKILL values (108, 'S09', 5);
insert into EMP_SKILL values (108, 'S06', 18);
insert into EMP_SKILL values (105, 'S07', 12);
insert into EMP_SKILL values (105, 'S10', 11);
insert into EMP_SKILL values (101, 'S02', 7); -- Error
ORA-00001: unique constraint (DSE095.PK_EMPNO_SKILLID) violated
insert into EMP_SKILL values (101, 'S03', 7); -- Correction

-- Own records
insert into EMP_SKILL values (102, 'S07', 11);
insert into EMP_SKILL values (102, 'S03', 9);

insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P1', 'SPYDER', TO_DATE('10-01-2020', 'dd-mm-yyyy'), TO_DATE('11-OCT-2022', 'dd-mm-yyyy'), 102, 2000000, 1990000);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P2', 'APOLLO', TO_DATE('01-01-2019', 'dd-mm-yyyy'), TO_DATE('11-JUL-2021', 'dd-mm-yyyy'), 108, 3000000, 3600000);
update PRJ_DETAILS set ACTUAL_END_DATE=TO_DATE('30-12-2021', 'dd-mm-yyyy') where PRJID='P2';
update PRJ_DETAILS set END_DATE=TO_DATE('10-JUL-2021', 'dd-mm-yyyy') where PRJID='P2';
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P3', 'UNICORN', TO_DATE('03-09-2021', 'dd-mm-yyyy'), TO_DATE('10-OCT-2023', 'dd-mm-yyyy'), 106, 7500000, 8000000);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P4', 'ZEUS', TO_DATE('28-02-2020', 'dd-mm-yyyy'), TO_DATE('09-JUN-2021', 'dd-mm-yyyy'), TO_DATE('10-01-2022', 'dd-mm-yyyy'), 110, 5500000, 5000000);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P5', 'JUPITOR', TO_DATE('07-08-2018', 'dd-mm-yyyy'), TO_DATE('04-FEB-2020', 'dd-mm-yyyy'), TO_DATE('01-NOV-2020', 'dd-mm-yyyy'), 110, 9000000, 9000000);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE) values 
('P6', 'MARS', TO_DATE('21-2-2022', 'dd-mm-yyyy'), TO_DATE('07-AUG-2020', 'dd-mm-yyyy'), 110); -- Error
ORA-02290: check constraint (DSE095.END_DATE_GREATER_START_DATE) violated
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE) values 
('P6', 'MARS', TO_DATE('21-2-2022', 'dd-mm-yyyy'), TO_DATE('07-AUG-2023', 'dd-mm-yyyy'), 110); -- Correction
insert into PRJ_DETAILS (PRJID, PRJ_NAME) values (NULL, 'XXX');
ORA-01400: cannot insert NULL into ("DSE095"."PRJ_DETAILS"."PRJID")
insert into PRJ_DETAILS (PRJID, LEAD_BY_EMPCODE) values ('P7', 123);
-- Own records
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P7', 'SATURN', TO_DATE('10-01-2019', 'dd-mm-yyyy'), TO_DATE('12-DEC-2021', 'dd-mm-yyyy'), TO_DATE('15-JAN-2022', 'dd-mm-yyyy'), 107, 15000000, 14500000);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P8', 'VENUS', TO_DATE('05-03-2020', 'dd-mm-yyyy'), TO_DATE('18-NOV-2023', 'dd-mm-yyyy'), TO_DATE('25-NOV-2023', 'dd-mm-yyyy'), 107, 12000000, 11800000);


insert into WORK_EXP values (100, 'P1', 20, 'C1', 'A');
insert into WORK_EXP values (100, 'P3', 15, 'C3', 'A');
insert into WORK_EXP values (101, 'P1', 16, 'C1', 'A');
insert into WORK_EXP values (102, 'P2', 18, 'C2', 'B');
insert into WORK_EXP values (102, 'P1', 18, 'C1', 'A');
insert into WORK_EXP values (108, 'P2', 12, 'C2', 'C');
insert into WORK_EXP values (106, 'P3', 20, 'C3', 'C');
insert into WORK_EXP values (106, 'P4', 10, 'C4', 'C');
insert into WORK_EXP values (105, 'P2', 19, 'C2', 'B');
insert into WORK_EXP values (110, 'P4', 12, 'C4', 'B');
insert into WORK_EXP values (110, 'P5', 16, 'C8', 'A');
insert into WORK_EXP values (105, 'P5', 5, 'C5', 'D'); -- Error
ORA-02290: check constraint (DSE095.VALID_RATING) violated
insert into WORK_EXP values (105, 'P5', 5, 'C5', 'C'); -- Correction
insert into WORK_EXP values (111, 'P5', 5, 'C5', 'C'); -- Error
ORA-02291: integrity constraint (DSE095.SYS_C00109246) violated - parent key not found
insert into WORK_EXP values (101, 'P5', 5, 'C5', 'C'); -- Correction
-- Own records
insert into WORK_EXP values (102, 'P7', 20, 'C10', 'A');
insert into WORK_EXP values (105, 'P8', 15, 'C11', 'B');


insert into MEDICAL_POLICY values (100, 'MED001', 10000, to_date('10-12-2020', 'dd-mm-yyyy'));
insert into MEDICAL_POLICY values (101, 'MED003', 12000, to_date('15-12-2020', 'dd-mm-yyyy'));
insert into MEDICAL_POLICY values (100, 'MED001', 10000, to_date('10-01-2021', 'dd-mm-yyyy'));
insert into MEDICAL_POLICY values (101, 'MED003', 12000, to_date('15-01-2021', 'dd-mm-yyyy'));
insert into MEDICAL_POLICY values (103, 'MED004', 9000, to_date('21-01-2021', 'dd-mm-yyyy')); -- Error
ORA-02291: integrity constraint (DSE095.SYS_C00109255) violated - parent key not found
insert into MEDICAL_POLICY values (106, 'MED004', 9000, to_date('21-01-2021', 'dd-mm-yyyy')); -- Correction
-- Own records
insert into MEDICAL_POLICY values (102, 'MED005', 15000, to_date('03-01-2021', 'dd-mm-yyyy'));
insert into MEDICAL_POLICY values (108, 'MED001', 10000, to_date('06-12-2020', 'dd-mm-yyyy'));


insert into FAMILY_DEPENDENTS values (100, 'AJITH', 'SON', 12);
insert into FAMILY_DEPENDENTS values (100, 'PRITHVI', 'DAUGTHER', 9);
insert into FAMILY_DEPENDENTS values (101, 'AARYA', 'DAUGTHER', 17);
insert into FAMILY_DEPENDENTS values (101, 'AAKANKSH', 'SON', 11);
insert into FAMILY_DEPENDENTS values (101, 'ANITHA', 'SPOUSE', 43);
-- Own records
insert into FAMILY_DEPENDENTS values (102, 'SAI', 'SON', 15);
insert into FAMILY_DEPENDENTS values (105, 'PRIYA', 'SPOUSE', 36);


insert into PAY_CHECK values (100, to_date('01-12-2020', 'dd-mm-yyyy'), 2000, NULL, NULL, NULL, 2500, 5000);
insert into PAY_CHECK values (101, to_date('01-12-2020', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 5000, 7000);
insert into PAY_CHECK values (102, to_date('01-12-2020', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 3600, 7000);
insert into PAY_CHECK values (100, to_date('01-01-2021', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 450, 4000);
insert into PAY_CHECK values (101, to_date('01-01-2021', 'dd-mm-yyyy'), 2000, NULL, NULL, NULL, 2100, 4000);
insert into PAY_CHECK values (102, to_date('01-01-2021', 'dd-mm-yyyy'), 5000, NULL, NULL, NULL, NULL, 9000);
insert into PAY_CHECK values (103, to_date('02-01-2021', 'dd-mm-yyyy'), 7000, NULL, NULL, NULL, 900, 3000); -- Error
ORA-02291: integrity constraint (DSE095.SYS_C00109258) violated - parent key not found
insert into PAY_CHECK values (106, to_date('02-01-2021', 'dd-mm-yyyy'), 7000, NULL, NULL, NULL, 900, 3000); -- Correction
-- Own records
insert into PAY_CHECK values (105, to_date('02-02-2021', 'dd-mm-yyyy'), 5000, NULL, NULL, NULL, 3500, 7000); 
insert into PAY_CHECK values (108, to_date('03-02-2021', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 2000, 3700); 

delete from EMP where EMPCODE=100;
ORA-02292: integrity constraint (DSE095.FK_EMPNO) violated - child record found
select * from EMP;

update EMP set EMAIL = 'rajesh@digital.com' where EMPCODE = 100;
ORA-02290: check constraint (DSE095.EMAIL_DOMAIN) violated
select * from EMP;

update WORK_EXP set PRJID = 'P9' where EMPCODE = 111;
0 rows updated.
select * from WORK_EXP;

delete from CLIENT where CLIENTID = 'C1';
1 row deleted.
select * from CLIENT;

delete from FAMILY_DEPENDENTS where EMPNO = 100;
2 rows deleted.
rollback;

update EMP set SALARY = SALARY * 1.01 where DESIGNATION = 'DEVELOPER';
3 rows updated.

update EMP set REPORTS_TO = 106 where EMPCODE = 108;
1 row updated.

update EMP set REPORTS_TO = 117 where EMPCODE = 108;
ORA-02291: integrity constraint (DSE095.FK_REPORTS_TO_EMPCODE) violated - parent key not found
select * from EMP;

-- TO WRITE

-- Question 1
-- Error records
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (106, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL);
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (107, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL);

insert into EMP (EMPCODE, NAME, QUALIFICATION) values (102, 'RAKESH', 'MTECH');
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated

insert into EMP (EMPCODE, NAME, QUALIFICATION, DESIGNATION) values (108, 'RAKESH', 'MTECH', 'DEVELOPER');
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated

insert into EMP (EMPCODE, QUALIFICATION) values (109, 'MBA');
ORA-02290: check constraint (DSE095.VALID_QUALIF) violated

insert into EMP (EMPCODE, DESIGNATION) values (110, 'S.ENGINEER');
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated

insert into EMP (EMPCODE, NAME, EMAIL) values (111, 'RAJ', 'raj@digisol.com');
ORA-00001: unique constraint (DSE095.UNQ_EMAIL) violated

-- 2 own records
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (112, 'PRAYAS', 'MTECH', 'prayas@digisol.com', 'DEVELOPER', 100);
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (113, 'ABHINDRA', 'MSC', 'abhindra@digisol.com', 'PROJECT MANAGER', 100);
update EMP set REPORTS_TO = 110 where EMPCODE = 106;
update EMP set REPORTS_TO = 106 where EMPCODE = 105;

-- Question 2
insert into SKILL values ('S11', 'Data Analysis');
insert into SKILL values ('S12', 'Performance Analysis');

-- Question 3
-- Error records
insert into CLIENT values ('C6', 'GKS', '+78-75628982', 'fff@gks.com'); -- Error
ORA-02290: check constraint (DSE095.PHONE_FORMAT) violated
insert into CLIENT values ('C6', 'GKS', '+48-75628982', 'fff@gks.com'); -- Correction

insert into CLIENT values ('C7', 'BB', '+91-64839839', 'ggg@bb.com');

insert into CLIENT (CLIENTID, NAME, PHONE) values ('C8', 'ABT', '+97-67554667'); -- Error
ORA-02290: check constraint (DSE095.PHONE_FORMAT) violated
insert into CLIENT (CLIENTID, NAME, PHONE) values ('C8', 'ABT', '+91-67554667'); -- Correction

insert into CLIENT (CLIENTID, NAME, EMAIL) values ('C9', 'XYZ','xyz.ab.com'); -- Error
ORA-02290: check constraint (DSE095.VALID_NAME) violated
insert into CLIENT (CLIENTID, NAME, EMAIL) values ('C9', 'XYZ','xyz@ab.com'); -- Correction

-- Own records
insert into CLIENT values ('C10', 'FSF', '+48-30248903', 'hhh@fsf.com');
insert into CLIENT values ('C11', 'OFM', '+81-23939084', 'iii@ofm.com');

-- Question 4
insert into EMP_SKILL values (101, 'S02', 7); -- Error
ORA-00001: unique constraint (DSE095.PK_EMPNO_SKILLID) violated
insert into EMP_SKILL values (101, 'S03', 7); -- Correction

-- Own records
insert into EMP_SKILL values (102, 'S07', 11);
insert into EMP_SKILL values (102, 'S03', 9);

-- Question 5
('P6', 'MARS', TO_DATE('21-2-2022', 'dd-mm-yyyy'), TO_DATE('07-AUG-2020', 'dd-mm-yyyy'), 110); -- Error
ORA-02290: check constraint (DSE095.END_DATE_GREATER_START_DATE) violated
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, LEAD_BY_EMPCODE) values 
('P6', 'MARS', TO_DATE('21-2-2022', 'dd-mm-yyyy'), TO_DATE('07-AUG-2023', 'dd-mm-yyyy'), 110); -- Correction
insert into PRJ_DETAILS (PRJID, PRJ_NAME) values (NULL, 'XXX');
ORA-01400: cannot insert NULL into ("DSE095"."PRJ_DETAILS"."PRJID")

-- Own records
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P7', 'SATURN', TO_DATE('10-01-2019', 'dd-mm-yyyy'), TO_DATE('12-DEC-2021', 'dd-mm-yyyy'), TO_DATE('15-JAN-2022', 'dd-mm-yyyy'), 107, 15000000, 14500000);
insert into PRJ_DETAILS (PRJID, PRJ_NAME, START_DATE, END_DATE, ACTUAL_END_DATE, LEAD_BY_EMPCODE, BUDGET_ALLOCATED, ACTUAL_BUDGET) values 
('P8', 'VENUS', TO_DATE('05-03-2020', 'dd-mm-yyyy'), TO_DATE('18-NOV-2023', 'dd-mm-yyyy'), TO_DATE('25-NOV-2023', 'dd-mm-yyyy'), 107, 12000000, 11800000);

-- Question 6
insert into MEDICAL_POLICY values (103, 'MED004', 9000, to_date('21-01-2021', 'dd-mm-yyyy')); -- Error
ORA-02291: integrity constraint (DSE095.SYS_C00109255) violated - parent key not found
insert into MEDICAL_POLICY values (106, 'MED004', 9000, to_date('21-01-2021', 'dd-mm-yyyy')); -- Correction
-- Own records
insert into MEDICAL_POLICY values (102, 'MED005', 15000, to_date('03-01-2021', 'dd-mm-yyyy'));
insert into MEDICAL_POLICY values (108, 'MED001', 10000, to_date('06-12-2020', 'dd-mm-yyyy'));

-- Question 7
-- Own records
insert into FAMILY_DEPENDENTS values (102, 'SAI', 'SON', 15);
insert into FAMILY_DEPENDENTS values (105, 'PRIYA', 'SPOUSE', 36);

-- Question 8
insert into PAY_CHECK values (103, to_date('02-01-2021', 'dd-mm-yyyy'), 7000, NULL, NULL, NULL, 900, 3000); -- Error
ORA-02291: integrity constraint (DSE095.SYS_C00109258) violated - parent key not found
insert into PAY_CHECK values (106, to_date('02-01-2021', 'dd-mm-yyyy'), 7000, NULL, NULL, NULL, 900, 3000); -- Correction
-- Own records
insert into PAY_CHECK values (105, to_date('02-02-2021', 'dd-mm-yyyy'), 5000, NULL, NULL, NULL, 3500, 7000); 
insert into PAY_CHECK values (108, to_date('03-02-2021', 'dd-mm-yyyy'), 3000, NULL, NULL, NULL, 2000, 3700); 

-- Question 9
delete from EMP where EMPCODE=100;
ORA-02292: integrity constraint (DSE095.FK_EMPNO) violated - child record found -- Cannot delete because there are references to this record
select * from EMP;

-- Question 10
update EMP set EMAIL = 'rajesh@digital.com' where EMPCODE = 100;
ORA-02290: check constraint (DSE095.EMAIL_DOMAIN) violated -- Constraint violated
select * from EMP;

-- Question 11
update WORK_EXP set PRJID = 'P9' where EMPCODE = 111;
0 rows updated. -- There is no record with EMPCODE 111
select * from WORK_EXP;

-- Question 12
delete from CLIENT where CLIENTID = 'C1';
1 row deleted. -- Deleted C1 record successfully
select * from CLIENT;

-- Question 13
delete from FAMILY_DEPENDENTS where EMPNO = 100;
2 rows deleted.
select * from FAMILY_DEPENDENTS;
rollback;

-- Question 14
update EMP set SALARY = SALARY * 1.01 where DESIGNATION = 'DEVELOPER';
3 rows updated.

-- Question 15
update EMP set REPORTS_TO = 106 where EMPCODE = 108;
1 row updated.

-- Question 16
update EMP set REPORTS_TO = 117 where EMPCODE = 108;
ORA-02291: integrity constraint (DSE095.FK_REPORTS_TO_EMPCODE) violated - parent key not found
select * from EMP;