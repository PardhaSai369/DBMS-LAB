-- Table altered
alter table EMP add REPORTS_TO number(3);
alter table EMP add constraint FK_REPORTS_TO_EMPCODE foreign key (REPORTS_TO) references EMPCODE;

-- Table altered
alter table SKILL add constraint STARTSWITH_S check(SKILLID like 'S%');

-- Table altered
alter table EMP_SKILL add constraint PK_EMPNO_SKILLID primary key (EMPNO, SKILLID);

-- Table altered
alter table PRJ_DETAILS add constraint UNQ_PRJ_NAME unique(PRJ_NAME);

-- Table altered
alter table CLIENT add EMAIL varchar(20);
alter table CLIENT add constraint VALID_NAME check(EMAIL like '%@%.___');

-- Table altered
alter table EMP add constraint UNQ_PHONE unique(PHONE);

-- Table altered
alter table EMP add constraint UNQ_EMAIL unique(EMAIL);

-- Table altered
alter table MEDICAL_POLICY drop constraint PK_EMP_POLICY;
alter table MEDICAL_POLICY add constraint PK_EMP_POLICY_DATE primary key(EMPNO, POLICYNO, POLICYDATE);

-- Table altered
alter table MEDICAL_POLICY drop constraint VALID_PREMIUM;
alter table MEDICAL_POLICY add constraint VALID_PREMIUM check(PREMIUM > 1000);