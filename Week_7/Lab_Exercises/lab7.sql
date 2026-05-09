set serveroutput on;
declare
    num number;
    digit integer;
    rev number;
begin
    num:= &num;
    rev := 0;
    while num >= 1 loop
        digit := num mod 10;
        rev := rev * 10 + digit;
        num := num / 10;
    end loop;
    dbms_output.put_line(rev);
end;
/

declare
    word varchar2(20);
    rev_word varchar2(20);
begin
    word := '&word';
    rev_word := '';
    for i in 1..length(word) loop
        rev_word := rev_word || substr(word, length(word) - i + 1, 1);
    end loop;
    if word = rev_word then
        dbms_output.put_line('Palindrome');
    else
        dbms_output.put_line('Not a Palindrome');
    end if;
end;
/

declare 
    v_empcode emp.empcode%type;
    v_name emp.name%type;
begin
    v_empcode := &v_empcode;
    select e.name into v_name from emp e where e.empcode = v_empcode ;
    dbms_output.put_line(v_name);
end;
/

declare 
    sentence varchar2(100);
    vowels integer := 0;
    consonants integer := 0;
    numbers integer := 0;
    special_chars integer := 0;
    charc char(1);
begin
    sentence := '&sentence';
    for i in 1..length(sentence) loop
        charc := lower(substr(sentence, i, 1));
        if charc between 'a' and 'z' then
            if charc in ('a', 'e', 'i', 'o', 'u') then 
                vowels := vowels + 1;
            else 
                consonants := consonants + 1;
            end if;
        end if;
        if charc between '0' and '9' then
            numbers := numbers + 1;
        end if;
        if not ((charc between 'a' and 'z') or (charc between '0' and '9')) then 
            special_chars := special_chars + 1;
        end if;
    end loop;
    dbms_output.put_line('Vowels: ' || vowels);
    dbms_output.put_line('Consonants: ' || consonants);
    dbms_output.put_line('Numbers: ' || numbers);
    dbms_output.put_line('Special characters: ' || special_chars);
end;
/

alter table pay_check modify other_incentives number(5);
declare 
    v_empcode emp.empcode%type;
    v_prjid prj_details.prjid%type;
    v_rating work_exp.rating%type;
    v_name emp.name%type;
    v_salary emp.salary%type;
    v_prj_name prj_details.prj_name%type;
    v_incentive number;
    total_sal number;
begin
    v_empcode := &v_empcode;
    v_prjid := '&v_prjid';
    select name, salary into v_name, v_salary from emp where empcode = v_empcode;
    select prj_name into v_prj_name from prj_details where prjid = v_prjid;
    select rating into v_rating from work_exp where empcode = v_empcode and prjid = v_prjid;
    case
        when v_rating = 'A' then v_incentive := 10000;
        when v_rating = 'B' then v_incentive := 5000;
        else v_incentive := 3000;
    end case;
    total_sal := v_salary + v_incentive;
    update pay_check set other_incentives  = v_incentive;
    dbms_output.put_line('Employee Number: ' || v_empcode);
    dbms_output.put_line('Employee Name: ' || v_name);
    dbms_output.put_line('Salary: ' || v_salary);
    dbms_output.put_line('Project Name: ' || v_prj_name);
    dbms_output.put_line('Rating: ' || v_rating);
    dbms_output.put_line('Incentive: ' || v_incentive);
    dbms_output.put_line('Total Salary: ' || total_sal);
end;
/

declare
    v_empcode emp.empcode%type;
    v_name emp.name%type;
    v_basic_sal emp.salary%type;
    v_reg_inc pay_check.regular_increment%type;
    v_perf_incentive pay_check.performance_incentive%type;
    v_other_incentives pay_check.other_incentives%type;
    v_advance_tax pay_check.advance_tax%type;
    v_inc_basic_sal number;
    v_da number;
    v_pf number;
    v_gross number;
    v_take_home number;
begin
    v_empcode := &v_empcode;
    select E.name, E.salary, P.regular_increment, P.performance_incentive, P.other_incentives, P.advance_tax
      into v_name, v_basic_sal, v_reg_inc, v_perf_incentive, v_other_incentives, v_advance_tax from emp E 
      join pay_check P on E.empcode = P.empcode where E.empcode = v_empcode and P.pay_date 
      between to_date('01-01-2021','dd-mm-yyyy') and to_date('31-01-2021','dd-mm-yyyy');
    
    v_inc_basic_sal := v_basic_sal + v_reg_inc;
    v_da := 0.5 * v_inc_basic_sal;
    v_pf := 0.12 * v_inc_basic_sal;
    v_gross := v_basic_sal + v_reg_inc + v_perf_incentive + v_da + v_pf + v_other_incentives;
    v_take_home := v_gross - v_pf - v_advance_tax;

    dbms_output.put_line('Name: ' || v_name);
    dbms_output.put_line('Basic_Salary: ' || v_basic_sal);
    dbms_output.put_line('Regular Increment: ' || v_reg_inc);
    dbms_output.put_line('Increased Basic Salary: ' || v_inc_basic_sal);
    dbms_output.put_line('Performance incentive: ' || v_perf_incentive);
    dbms_output.put_line('DA: ' || v_da);
    dbms_output.put_line('PF: ' || v_pf);
    dbms_output.put_line('Other Incentive: ' || v_other_incentives);
    dbms_output.put_line('Advance tax paid: ' || v_advance_tax);
    dbms_output.put_line('Monthly Gross Salary: ' || v_gross);
    dbms_output.put_line('Monthly Take home salary: ' || v_take_home);
end;
/

declare
    v_inc_basic_sal number;
    v_da number;
    v_pf number;
    v_gross number;
    v_take_home number;
    
    cursor cur_emp is
        select e.empcode, e.name, e.salary, p.regular_increment, p.performance_incentive, p.other_incentives, p.advance_tax
          from emp e join pay_check p on e.empcode = p.empcode where p.pay_date between 
          to_date('01-01-2021','dd-mm-yyyy') and to_date('31-01-2021','dd-mm-yyyy');
begin
    for rec in cur_emp loop
        v_inc_basic_sal := rec.salary + rec.regular_increment;
        v_da := 0.5 * v_inc_basic_sal;
        v_pf := 0.12 * v_inc_basic_sal;
        v_gross := rec.salary + rec.regular_increment + rec.performance_incentive + v_da + v_pf + rec.other_incentives;
        v_take_home := v_gross - v_pf - rec.advance_tax;
        dbms_output.put_line('----');
        dbms_output.put_line('Employee Number: ' || rec.empcode);
        dbms_output.put_line('Name: ' || rec.name);
        dbms_output.put_line('Basic_Salary: ' || rec.salary);
        dbms_output.put_line('Regular Increment: ' || rec.regular_increment);
        dbms_output.put_line('Increased Basic Salary: ' || v_inc_basic_sal);
        dbms_output.put_line('Performance incentive: ' || rec.performance_incentive);
        dbms_output.put_line('DA: ' || v_da);
        dbms_output.put_line('PF: ' || v_pf);
        dbms_output.put_line('Other Incentive: ' || rec.other_incentives);
        dbms_output.put_line('Advance tax paid: ' || rec.advance_tax);
        dbms_output.put_line('Monthly Gross Salary: ' || v_gross);
        dbms_output.put_line('Monthly Take home salary: ' || v_take_home);
    end loop;
end;
/

create table account (
    account_number number primary key,
    balance number check (balance > 1000)
);

insert into account values (1, 5000);
insert into account values (2, 2000);
insert into account values (3, 1500);
insert into account values (4, 10000);
commit;

declare
    v_account_number account.account_number%type;
    v_withdrawal number;
    v_current_balance number;
    v_new_balance number;
begin
    v_account_number := &account_number;
    v_withdrawal := &withdrawal_amount;
    select balance into v_current_balance from account where account_number = v_account_number;
    v_new_balance := v_current_balance - v_withdrawal;
    if v_new_balance > 1000 then
        update account set balance = v_new_balance where account_number = v_account_number;
        dbms_output.put_line('Current balance: ' || v_current_balance);
        dbms_output.put_line('Withdrawal of ' || v_withdrawal || ' is successful.');
        dbms_output.put_line('Updated current balance: ' || v_new_balance);
    else
        dbms_output.put_line('Current balance: ' || v_current_balance);
        dbms_output.put_line('Insufficient fund to withdraw, try with lesser withdrawal amount');
    end if;
end;
/

declare
    cursor cur_projs is
        select e.name as project_leader, p.prj_name from prj_details p join emp e on p.lead_by_empcode = e.empcode
         where p.actual_budget < p.budget_allocated;
begin
    for rec in cur_projs loop
        dbms_output.put_line('----');
        dbms_output.put_line('Project leader: ' || rec.project_leader);
        dbms_output.put_line('Project name: ' || rec.prj_name);
    end loop;
end;
/

declare
    cursor cur_emp is
        select name, designation from emp;
begin
    for rec in cur_emp loop
        dbms_output.put_line('----');
        dbms_output.put_line('Name: ' || rec.name);
        dbms_output.put_line('Designation: ' || rec.designation);
        dbms_output.put_line('Email Generated: ' || lower(rec.name) || '.' || 
         lower(replace(rec.designation, ' ', '_')) || '@digisol.com');
    end loop;
end;
/

declare
    v_account_number account.account_number%type;
    v_balance number;
	v_min_balance number := 2000;
	min_balance_violated exception;
begin
    v_account_number := &account_number;
    select balance into v_balance from account where account_number = v_account_number;		
	if v_balance < v_min_balance then
		raise min_balance_violated;
	end if;
	dbms_output.put_line('Balance: ' || v_balance);
exception
	when no_data_found then
		dbms_output.put_line('No account exists with account number ' || v_account_number);
	when min_balance_violated then
		dbms_output.put_line('Balance is less than minimum balance!');
end;
/

declare
    p_skill_experience number := &skill_experience;
begin
    for rec in (
        select e.empcode, e.name, s.skillname, es.skill_experience from emp e join emp_skill es on e.empcode = es.empno
         join skill s on es.skillid = s.skillid where s.skillname in ('Full stack', 'Oracle', 'AZURE')
           and es.skill_experience >= p_skill_experience
         order by s.skillname, e.name
    ) loop
        dbms_output.put_line('----');
        dbms_output.put_line('Employee code: ' || rec.empcode);
        dbms_output.put_line('Employee name: ' || rec.name);
        dbms_output.put_line('Skill name: ' || rec.skillname);
        dbms_output.put_line('Skill experience: ' || rec.skill_experience);
    end loop;
end;
/

declare
    p_client char(2) := '&client';
    p_rating char(1) := '&rating';
    cursor emp_info is 
        select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
         where w.clientid = p_client and w.rating = p_rating;
begin
    for rec in emp_info loop
        dbms_output.put_line('----');
        dbms_output.put_line('Employee code: ' || rec.empcode);
        dbms_output.put_line('Employee name: ' || rec.name);
        dbms_output.put_line('Designation: ' || rec.designation);
    end loop;
end;
/

declare
    cursor highest_exp is 
        select e.name, w.work_experience from emp e join work_exp w on e.empcode = w.empcode 
         order by w.work_experience desc;
    counter number := 0;
begin
    for rec in highest_exp loop
        dbms_output.put_line('----');
        dbms_output.put_line('Employee name: ' || rec.name);
        dbms_output.put_line('Work experience: ' || rec.work_experience);
        counter := counter + 1;
        exit when counter = 5;
    end loop;
end;
/
