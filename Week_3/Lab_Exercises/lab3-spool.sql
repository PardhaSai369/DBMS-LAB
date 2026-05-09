SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION');
Enter value for empcode: 100
Enter value for name: RAJESH
Enter value for qualification: BTECH
Enter value for email: rajesh@digisol.com
Enter value for designation: DEVELOPER
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION')
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (100, 'RAJESH', 'BTECH', 'rajesh@digisol.com', 'DEVELOPER')

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION');
Enter value for empcode: 101
Enter value for name: RAVI
Enter value for qualification: MTECH
Enter value for email: ravi@digisol.com
Enter value for designation: PROJECT LEADER
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION')
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (101, 'RAVI', 'MTECH', 'ravi@digisol.com', 'PROJECT LEADER')

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION');
Enter value for empcode: 102
Enter value for name: VIJAY
Enter value for qualification: BTECH
Enter value for email: vijay@digisol.com
Enter value for designation: PROJECT MANAGER
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION')
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (102, 'VIJAY', 'BTECH', 'vijay@digisol.com', 'PROJECT MANAGER')

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION');
Enter value for empcode: 108
Enter value for name: AJAY
Enter value for qualification: BTECH
Enter value for email: ajay@digisol.com
Enter value for designation: TECHNICAL HEAD
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION')
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (108, 'AJAY', 'BTECH', 'ajay@digisol.com', 'TECHNICAL HEAD')

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION');
Enter value for empcode: 110
Enter value for name: BHASKAR
Enter value for qualification: MTECH
Enter value for email: bhaskar@digisol.com
Enter value for designation: PROJECT DIRECTOR
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION')
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (110, 'BHASKAR', 'MTECH', 'bhaskar@digisol.com', 'PROJECT DIRECTOR')

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION');
Enter value for empcode: 106
Enter value for name: RAJ
Enter value for qualification: MSC
Enter value for email: raj@digisol.com
Enter value for designation: PROJECT LEADER
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION')
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (106, 'RAJ', 'MSC', 'raj@digisol.com', 'PROJECT LEADER')

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION');
Enter value for empcode: 105
Enter value for name: MANISH
Enter value for qualification: MCA
Enter value for email: manish@digisol.com
Enter value for designation: DEVELOPER
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION')
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION) values (105, 'MANISH', 'MCA', 'manish@digisol.com', 'DEVELOPER')

1 row created.

-- Error record
SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION', &REPORTS_TO);
Enter value for empcode: 106
Enter value for name: PRASAD
Enter value for qualification: PHD
Enter value for email: prasad@digisol.com
Enter value for designation: CEO
Enter value for reports_to: NULL
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION', &REPORTS_TO)
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (106, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL)
insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (106, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL)
*
ERROR at line 1:
ORA-00001: unique constraint (DSE095.PK_EMPNO) violated 


SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION', &REPORTS_TO);
Enter value for empcode: 107
Enter value for name: PRASAD
Enter value for qualification: PHD
Enter value for email: prasad@digisol.com
Enter value for designation: CEO
Enter value for reports_to: NULL
old   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (&EMPCODE, '&NAME', '&QUALIFICATION', '&EMAIL', '&DESIGNATION', &REPORTS_TO)
new   1: insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (107, 'PRASAD', 'PHD', 'prasad@digisol.com', 'CEO', NULL)

1 row created.

SQL> update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE;
Enter value for reports_to: 101
Enter value for code: 100
old   1: update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE
new   1: update EMP set REPORTS_TO = '101' where EMPCODE = 100

1 row updated.

SQL> update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE;
Enter value for reports_to: 102
Enter value for code: 101
old   1: update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE
new   1: update EMP set REPORTS_TO = '102' where EMPCODE = 101

1 row updated.

SQL> update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE;
Enter value for reports_to: 110
Enter value for code: 102
old   1: update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE
new   1: update EMP set REPORTS_TO = '110' where EMPCODE = 102

1 row updated.

SQL> update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE;
Enter value for reports_to: 102
Enter value for code: 108
old   1: update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE
new   1: update EMP set REPORTS_TO = '102' where EMPCODE = 108

1 row updated.

SQL> update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE;
Enter value for reports_to: 106
Enter value for code: 110
old   1: update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE
new   1: update EMP set REPORTS_TO = '106' where EMPCODE = 110

1 row updated.

SQL> update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE;
Enter value for reports_to: 110
Enter value for code: 106
old   1: update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE
new   1: update EMP set REPORTS_TO = '110' where EMPCODE = 106

1 row updated.

SQL> update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE;
Enter value for reports_to: 106
Enter value for code: 105
old   1: update EMP set REPORTS_TO = '&REPORTS_TO' where EMPCODE = &CODE
new   1: update EMP set REPORTS_TO = '106' where EMPCODE = 105

1 row updated.

-- Own records
SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (112, 'PRAYAS', 'MTECH', 'prayas@digisol.com', 'DEVELOPER', 100);

1 row created.

SQL> insert into EMP (EMPCODE, NAME, QUALIFICATION, EMAIL, DESIGNATION, REPORTS_TO) values (113, 'ABHINDRA', 'MSC', 'abhindra@digisol.com', 'PROJECT MANAGER', 100);

1 row created.

SQL> commit;

Commit complete.

-- Error records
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

SQL> commit;

Commit complete.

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

SQL> commit;

Commit complete.

SQL> spool off
