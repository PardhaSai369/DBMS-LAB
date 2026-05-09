create or replace procedure proc_withdraw(p_acc number, p_amt number) is
    v_bal number;
begin
    select balance into v_bal from account where account_number = p_acc;
    if v_bal - p_amt > 1000 then
        update account set balance = v_bal - p_amt where account_number = p_acc;
        commit;
        dbms_output.put_line('New balance: ' || to_char(v_bal - p_amt));
    else
        dbms_output.put_line('Insufficient funds.');
    end if;
exception
    when no_data_found then dbms_output.put_line('Account not found.');
end;
/

begin
    proc_withdraw(1,2000);
end;
/

create or replace procedure proc_list_hr(p_skill varchar2, p_skill_experience number) is
begin
    for r in (
        select e.empcode, e.name, s.skillname, es.skill_experience
            from emp e
            join emp_skill es on e.empcode = es.empno
            join skill s on es.skillid = s.skillid
         where lower(s.skillname) = lower(p_skill)
             and es.skill_experience >= p_skill_experience
         order by s.skillname, e.name
    ) loop
        dbms_output.put_line(r.empcode || ', ' || r.name || ', ' || r.skillname || ', ' || r.skill_experience);
    end loop;
exception
    when no_data_found then dbms_output.put_line('No resource found.');
end;
/

declare
    p_skill varchar2(50) := '&skill';
    p_skill_experience number := &skill_experience;
begin
    proc_list_hr(p_skill, p_skill_experience);
end;
/

create or replace procedure proc_additional_budget(p_prjid varchar2, p_add_budget out number) is
    v_start_date      date;
    v_end_date        date;
    v_actual_end_date date;
    v_budget_alloc    number;
    v_lead_emp        number;
    v_duration        number;
    v_add_days        number;
    v_per_day_cost    number;
    v_leader_name     varchar2(100);
    v_leader_email    varchar2(100);
    v_super_emp       number;
    v_super_name      varchar2(100);
    v_super_email     varchar2(100);
begin
    select start_date, end_date, actual_end_date, budget_allocated, lead_by_empcode
        into v_start_date, v_end_date, v_actual_end_date, v_budget_alloc, v_lead_emp
        from prj_details
     where prjid = p_prjid;   
    v_duration     := v_end_date - v_start_date;
    v_add_days     := case when v_actual_end_date > v_end_date then v_actual_end_date - v_end_date else 0 end;
    v_per_day_cost := v_budget_alloc / v_duration;
    p_add_budget   := v_add_days * v_per_day_cost; 
    select name, email, reports_to
        into v_leader_name, v_leader_email, v_super_emp
        from emp where empcode = v_lead_emp;
    select name, email
        into v_super_name, v_super_email
        from emp where empcode = v_super_emp;
    dbms_output.put_line('Name of project leader: ' || v_leader_name);
    dbms_output.put_line('Name & email of employee to whom project leader reports to: ' ||
                                                 v_super_name || ' (' || v_super_email || ')');
    dbms_output.put_line('Additional budget needed: ' || to_char(p_add_budget));
end;
/

declare
    v_budget_needed number;
begin
    proc_additional_budget('P7', v_budget_needed);
end;
/

CREATE OR REPLACE FUNCTION get_incentive(p_prjid VARCHAR2) 
  RETURN NUMBER 
IS
  v_rating work_exp.rating%TYPE;
  v_incentive NUMBER;
BEGIN
  SELECT rating 
    INTO v_rating 
    FROM work_exp 
   WHERE prjid = p_prjid AND ROWNUM = 1;
    
  v_incentive := CASE v_rating
                   WHEN 'A' THEN 30000
                   WHEN 'B' THEN 20000
                   WHEN 'C' THEN 10000
                   ELSE 0
                 END;
  RETURN v_incentive;
END;
/

DECLARE
  p_id VARCHAR2(10) := '&project_id';
  v_incentive NUMBER;
BEGIN
  v_incentive := get_incentive(p_id);
  dbms_output.put_line('Incentive for project ' || p_id || ' is: ' || v_incentive);
END;
/


CREATE OR REPLACE FUNCTION get_clients_by_country(p_country_code VARCHAR2)
  RETURN VARCHAR2
IS
  v_clients VARCHAR2(200);
BEGIN
  SELECT LISTAGG(name, ', ') WITHIN GROUP (ORDER BY name)
    INTO v_clients
    FROM client
   WHERE phone LIKE p_country_code || '-%';
    
  RETURN v_clients;
END;
/

DECLARE
  v_result VARCHAR2(200);
BEGIN
  v_result := get_clients_by_country('&country_code');
  dbms_output.put_line('Clients from ' || '&country_code' || ': ' || v_result);
END;
/


CREATE OR REPLACE FUNCTION generate_email(p_empno NUMBER)
RETURN VARCHAR2
IS
  v_name varchar2(20);
BEGIN
  select name into v_name from emp where empcode = p_empno;
  RETURN LOWER(v_name) || '_' || TO_CHAR(p_empno) || '@digisol.com';
END;
/

DECLARE
  v_email VARCHAR2(50);
  v_empcode number := &empcode;
BEGIN
  v_email := generate_email(v_empcode);
  dbms_output.put_line('Generated Email: ' || v_email);
END;
/