CREATE OR REPLACE TRIGGER check_salary_increment
  BEFORE UPDATE ON emp
  FOR EACH ROW
  DECLARE
     valid_increment NUMBER;
     valid_range_start NUMBER;
     valid_range_end NUMBER;
  BEGIN
      IF :NEW.designation = 'DEVELOPER' THEN
          valid_increment := 1000;
          valid_range_start := 97000;
          valid_range_end := 120000;
      ELSIF :NEW.designation = 'PROJECT LEADER' THEN
          valid_increment := 2000;
          valid_range_start := 110000;
          valid_range_end := 140000;
      ELSIF :NEW.designation = 'PROJECT MANAGER' THEN
          IF :OLD.salary < 180000 THEN
              valid_increment := 3000;
              valid_range_start := 120000;
              valid_range_end := 160000;
          ELSE
              valid_increment := 5000;
              valid_range_start := 180000;
              valid_range_end := 250000;
          END IF;
      ELSIF :NEW.designation = 'TECHNICAL HEAD' THEN
          valid_increment := 3000;
          valid_range_start := 140000;
          valid_range_end := 200000;
      ELSIF :NEW.designation = 'PROJECT DIRECTOR' THEN
          valid_increment := 10000;
          valid_range_start := 210000;
          valid_range_end := 270000;
      ELSIF :NEW.designation = 'CEO' THEN
          valid_increment := 20000;
          valid_range_start := 220000;
          valid_range_end := 300000;
      ELSE
          RAISE_APPLICATION_ERROR(-20001, 'Invalid designation');
      END IF;

      IF (:NEW.salary - :OLD.salary) != valid_increment THEN
          RAISE_APPLICATION_ERROR(-20002, 'Invalid salary increment');
      END IF;

      IF :NEW.salary < valid_range_start OR :NEW.salary > valid_range_end THEN
          RAISE_APPLICATION_ERROR(-20003, 'New basic salary out of range');
      END IF;
  END;
/



CREATE OR REPLACE TRIGGER valid_lead
BEFORE UPDATE ON emp
FOR EACH ROW
DECLARE
	v_total_exp NUMBER;
BEGIN
	SELECT SUM(skill_experience) INTO v_total_exp FROM emp_skill WHERE empno = :NEW.empcode;
	IF NOT (:NEW.designation in ('Project Leader', 'Project Manager') AND v_total_exp >= 18) THEN
		RAISE_APPLICATION_ERROR(-20001, 'Cannot assign the project leader');
	END IF;
END;
/


CREATE OR REPLACE TRIGGER valid_end_date
BEFORE UPDATE ON prj_details
FOR EACH ROW
DECLARE
	v_budget NUMBER;
BEGIN
	proc_additional_budget(:NEW.prjid, v_budget);
	IF (:NEW.actual_end_date - :OLD.actual_end_date) > 90 AND
		(v_budget > :OLD.actual_budget * 0.15) THEN
		RAISE_APPLICATION_ERROR(-20001, 'Need to take Approval through proper channel');
	END IF;
END;
/


CREATE OR REPLACE TRIGGER delete_skill
AFTER DELETE ON SKILL
FOR EACH ROW
DECLARE
    v_employee_count NUMBER;
    v_highest_exp NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_employee_count
    FROM EMP_SKILL
    WHERE skillid = :OLD.skillid;
    IF v_employee_count > 1 THEN
        SELECT empno INTO v_highest_exp FROM EMP_SKILL WHERE skillid = :OLD.skillid
          ORDER BY skill_experience DESC FETCH FIRST 1 ROWS ONLY;
		DELETE FROM EMP_SKILL WHERE skillid = :OLD.skillid AND empno != v_highest_exp;
    ELSE
        NULL;
    END IF;
END;
/

DECLARE
    v_skill_id VARCHAR2(2);
BEGIN
    v_skill_id := '&skill_id';
    DELETE FROM SKILL WHERE skillid = v_skill_id;
    DBMS_OUTPUT.PUT_LINE('Skill ID ' || v_skill_id || ' deleted.');
END;
/
