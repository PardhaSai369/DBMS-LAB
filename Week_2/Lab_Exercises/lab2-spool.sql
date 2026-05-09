SQL> alter table EMP add REPORTS_TO number(3);

Table altered.

SQL> alter table EMP add constraint FK_REPORTS_TO_EMPCODE foreign key (REPORTS_TO) references EMP(EMPCODE);

Table altered.

SQL> alter table SKILL add constraint STARTSWITH_S check(SKILLID like 'S%');

Table altered.

SQL> alter table EMP_SKILL add constraint PK_EMPNO_SKILLID primary key (EMPNO, SKILLID);

Table altered.

SQL> alter table PRJ_DETAILS add constraint UNQ_PRJ_NAME unique(PRJ_NAME);

Table altered.

SQL> alter table CLIENT add EMAIL varchar(20);

Table altered.

SQL> alter table CLIENT add constraint VALID_NAME check(EMAIL like '%@%.___');

Table altered.

SQL> alter table EMP add constraint UNQ_PHONE unique(PHONE);

Table altered.

SQL> alter table EMP add constraint UNQ_EMAIL unique(EMAIL);

Table altered.

SQL> alter table MEDICAL_POLICY drop constraint PK_EMP_POLICY;

Table altered.

SQL> alter table MEDICAL_POLICY add constraint PK_EMP_POLICY_DATE primary key(EMPNO, POLICYNO, POLICYDATE);

Table altered.

SQL> alter table MEDICAL_POLICY drop constraint VALID_PREMIUM;

Table altered.

SQL> alter table MEDICAL_POLICY add constraint VALID_PREMIUM check(PREMIUM > 1000);

Table altered.

SQL> spool off;
