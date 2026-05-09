SQL> set serveroutput on;
SQL> declare
  2      num number;
  3      digit integer;
  4      rev number;
  5  begin
  6      num:= &num;
  7      rev := 0;
  8      while num >= 1 loop
  9          digit := num mod 10;
 10          rev := rev * 10 + digit;
 11          num := num / 10;
 12      end loop;
 13      dbms_output.put_line(rev);
 14  end;
 15  /
Enter value for num: 
old   6:     num:= &num;
new   6:     num:= ;
    num:= ;
          *
ERROR at line 6:
ORA-06550: line 6, column 11: 
PLS-00103: Encountered the symbol ";" when expecting one of the following: 
( - + case mod new not null <an identifier> 
<a double-quoted delimited-identifier> <a bind variable> 
continue avg count current exists max min prior sql stddev 
sum variance execute forall merge time timestamp interval 
date <a string literal with character set specification> 
<a number> <a single-quoted SQL string> pipe 
<an alternatively-quoted string literal with character set specification> 
<an alternatively 


SQL> declare
  2      num number;
  3      digit integer;
  4      rev number;
  5  begin
  6      num:= &num;
  7      rev := 0;
  8      while num >= 1 loop
  9          digit := num mod 10;
 10          rev := rev * 10 + digit;
 11          num := num / 10;
 12      end loop;
 13      dbms_output.put_line(rev);
 14  end;
 15  /
Enter value for num: 1234
old   6:     num:= &num;
new   6:     num:= 1234;
4321                                                                            

PL/SQL procedure successfully completed.

SQL> declare
  2      word varchar2(20);
  3      rev_word varchar2(20);
  4  begin
  5      word := '&word';
  6      rev_word := '';
  7      for i in 1..length(word) loop
  8          rev_word := rev_word || substr(word, length(word) - i + 1, 1);
  9      end loop;
 10      if word = rev_word then
 11          dbms_output.put_line('Palindrome');
 12      else
 13          dbms_output.put_line('Not a Palindrome');
 14      end if;
 15  end;
 16  /
Enter value for word: hello
old   5:     word := '&word';
new   5:     word := 'hello';
Not a Palindrome                                                                

PL/SQL procedure successfully completed.

SQL> declare
  2      word varchar2(20);
  3      rev_word varchar2(20);
  4  begin
  5      word := '&word';
  6      rev_word := '';
  7      for i in 1..length(word) loop
  8          rev_word := rev_word || substr(word, length(word) - i + 1, 1);
  9      end loop;
 10      if word = rev_word then
 11          dbms_output.put_line('Palindrome');
 12      else
 13          dbms_output.put_line('Not a Palindrome');
 14      end if;
 15  end;
 16  /
Enter value for word: racecar
old   5:     word := '&word';
new   5:     word := 'racecar';
Palindrome                                                                      

PL/SQL procedure successfully completed.

SQL> declare
  2      v_empcode emp.empcode%type;
  3      v_name emp.name%type;
  4  begin
  5      v_empcode := &v_empcode;
  6      select e.name into v_name from emp e where e.empcode = v_empcode ;
  7      dbms_output.put_line(v_name);
  8  end;
  9  /
Enter value for v_empcode: 101
old   5:     v_empcode := &v_empcode;
new   5:     v_empcode := 101;
RAVI                                                                            

PL/SQL procedure successfully completed.

SQL> declare
  2      sentence varchar2(100);
  3      vowels integer := 0;
  4      consonants integer := 0;
  5      numbers integer := 0;
  6      special_chars integer := 0;
  7      charc char(1);
  8  begin
  9      sentence := '&sentence';
 10      for i in 1..length(sentence) loop
 11          charc := lower(substr(sentence, i, 1));
 12          if charc between 'a' and 'z' then
 13              if charc in ('a', 'e', 'i', 'o', 'u') then
 14                  vowels := vowels + 1;
 15              else
 16                  consonants := consonants + 1;
 17              end if;
 18          end if;
 19          if charc between '0' and '9' then
 20              numbers := numbers + 1;
 21          end if;
 22          if not ((charc between 'a' and 'z') or (charc between '0' and '9')) then
 23              special_chars := special_chars + 1;
 24          end if;
 25      end loop;
 26      dbms_output.put_line('Vowels: ' || vowels);
 27      dbms_output.put_line('Consonants: ' || consonants);
 28      dbms_output.put_line('Numbers: ' || numbers);
 29      dbms_output.put_line('Special characters: ' || special_chars);
 30  end;
 31  /
Enter value for sentence: hello123$%
old   9:     sentence := '&sentence';
new   9:     sentence := 'hello123$%';
Vowels: 2                                                                       
Consonants: 3                                                                   
Numbers: 3                                                                      
Special characters: 2                                                           

PL/SQL procedure successfully completed.

SQL> alter table pay_check modify other_incentives number(5);

Table altered.

SQL> declare
  2      v_empcode emp.empcode%type;
  3      v_prjid prj_details.prjid%type;
  4      v_rating work_exp.rating%type;
  5      v_name emp.name%type;
  6      v_salary emp.salary%type;
  7      v_prj_name prj_details.prj_name%type;
  8      v_incentive number;
  9      total_sal number;
 10  begin
 11      v_empcode := &v_empcode;
 12      v_prjid := '&v_prjid';
 13      select name, salary into v_name, v_salary from emp where empcode = v_empcode;
 14      select prj_name into v_prj_name from prj_details where prjid = v_prjid;
 15      select rating into v_rating from work_exp where empcode = v_empcode and prjid = v_prjid;
 16      case
 17          when v_rating = 'A' then v_incentive := 10000;
 18          when v_rating = 'B' then v_incentive := 5000;
 19          else v_incentive := 3000;
 20      end case;
 21      total_sal := v_salary + v_incentive;
 22      update pay_check set other_incentives  = v_incentive;
 23      dbms_output.put_line('Employee Number: ' || v_empcode);
 24      dbms_output.put_line('Employee Name: ' || v_name);
 25      dbms_output.put_line('Salary: ' || v_salary);
 26      dbms_output.put_line('Project Name: ' || v_prj_name);
 27      dbms_output.put_line('Rating: ' || v_rating);
 28      dbms_output.put_line('Incentive: ' || v_incentive);
 29      dbms_output.put_line('Total Salary: ' || total_sal);
 30  end;
 31  /
Enter value for v_empcode: 101
old  11:     v_empcode := &v_empcode;
new  11:     v_empcode := 101;
Enter value for v_prjid: P1
old  12:     v_prjid := '&v_prjid';
new  12:     v_prjid := 'P1';
Employee Number: 101                                                            
Employee Name: RAVI                                                             
Salary: 130000                                                                  
Project Name: SPYDER                                                            
Rating: A                                                                       
Incentive: 10000                                                                
Total Salary: 140000                                                            

PL/SQL procedure successfully completed.

SQL> declare
  2      v_empcode emp.empcode%type;
  3      v_name emp.name%type;
  4      v_basic_sal emp.salary%type;
  5      v_reg_inc pay_check.regular_increment%type;
  6      v_perf_incentive pay_check.performance_incentive%type;
  7      v_other_incentives pay_check.other_incentives%type;
  8      v_advance_tax pay_check.advance_tax%type;
  9      v_inc_basic_sal number;
 10      v_da number;
 11      v_pf number;
 12      v_gross number;
 13      v_take_home number;
 14  begin
 15      v_empcode := &v_empcode;
 16      select E.name, E.salary, P.regular_increment, P.performance_incentive, P.other_incentives, P.advance_tax
 17        into v_name, v_basic_sal, v_reg_inc, v_perf_incentive, v_other_incentives, v_advance_tax from emp E
 18        join pay_check P on E.empcode = P.empcode where E.empcode = v_empcode and P.pay_date
 19        between to_date('01-01-2021','dd-mm-yyyy') and to_date('31-01-2021','dd-mm-yyyy');
 20  
 21      v_inc_basic_sal := v_basic_sal + v_reg_inc;
 22      v_da := 0.5 * v_inc_basic_sal;
 23      v_pf := 0.12 * v_inc_basic_sal;
 24      v_gross := v_basic_sal + v_reg_inc + v_perf_incentive + v_da + v_pf + v_other_incentives;
 25      v_take_home := v_gross - v_pf - v_advance_tax;
 26  
 27      dbms_output.put_line('Name: ' || v_name);
 28      dbms_output.put_line('Basic_Salary: ' || v_basic_sal);
 29      dbms_output.put_line('Regular Increment: ' || v_reg_inc);
 30      dbms_output.put_line('Increased Basic Salary: ' || v_inc_basic_sal);
 31      dbms_output.put_line('Performance incentive: ' || v_perf_incentive);
 32      dbms_output.put_line('DA: ' || v_da);
 33      dbms_output.put_line('PF: ' || v_pf);
 34      dbms_output.put_line('Other Incentive: ' || v_other_incentives);
 35      dbms_output.put_line('Advance tax paid: ' || v_advance_tax);
 36      dbms_output.put_line('Monthly Gross Salary: ' || v_gross);
 37      dbms_output.put_line('Monthly Take home salary: ' || v_take_home);
 38  end;
 39  /
Enter value for v_empcode: 101
old  15:     v_empcode := &v_empcode;
new  15:     v_empcode := 101;
Name: RAVI                                                                      
Basic_Salary: 130000                                                            
Regular Increment: 2000                                                         
Increased Basic Salary: 132000                                                  
Performance incentive:                                                          
DA: 66000                                                                       
PF: 15840                                                                       
Other Incentive: 10000                                                          
Advance tax paid: 4000                                                          
Monthly Gross Salary:                                                           
Monthly Take home salary:                                                       

PL/SQL procedure successfully completed.

SQL> declare
  2      v_inc_basic_sal number;
  3      v_da number;
  4      v_pf number;
  5      v_gross number;
  6      v_take_home number;
  7  
  8      cursor cur_emp is
  9          select e.empcode, e.name, e.salary, p.regular_increment, p.performance_incentive, p.other_incentives, p.advance_tax
 10            from emp e join pay_check p on e.empcode = p.empcode where p.pay_date between
 11            to_date('01-01-2021','dd-mm-yyyy') and to_date('31-01-2021','dd-mm-yyyy');
 12  begin
 13      for rec in cur_emp loop
 14          v_inc_basic_sal := rec.salary + rec.regular_increment;
 15          v_da := 0.5 * v_inc_basic_sal;
 16          v_pf := 0.12 * v_inc_basic_sal;
 17          v_gross := rec.salary + rec.regular_increment + rec.performance_incentive + v_da + v_pf + rec.other_incentives;
 18          v_take_home := v_gross - v_pf - rec.advance_tax;
 19          dbms_output.put_line('----');
 20          dbms_output.put_line('Employee Number: ' || rec.empcode);
 21          dbms_output.put_line('Name: ' || rec.name);
 22          dbms_output.put_line('Basic_Salary: ' || rec.salary);
 23          dbms_output.put_line('Regular Increment: ' || rec.regular_increment);
 24          dbms_output.put_line('Increased Basic Salary: ' || v_inc_basic_sal);
 25          dbms_output.put_line('Performance incentive: ' || rec.performance_incentive);
 26          dbms_output.put_line('DA: ' || v_da);
 27          dbms_output.put_line('PF: ' || v_pf);
 28          dbms_output.put_line('Other Incentive: ' || rec.other_incentives);
 29          dbms_output.put_line('Advance tax paid: ' || rec.advance_tax);
 30          dbms_output.put_line('Monthly Gross Salary: ' || v_gross);
 31          dbms_output.put_line('Monthly Take home salary: ' || v_take_home);
 32      end loop;
 33  end;
 34  /
----                                                                            
Employee Number: 100                                                            
Name: RAJESH                                                                    
Basic_Salary: 150000                                                            
Regular Increment: 3000                                                         
Increased Basic Salary: 153000                                                  
Performance incentive:                                                          
DA: 76500                                                                       
PF: 18360                                                                       
Other Incentive: 10000                                                          
Advance tax paid: 4000                                                          
Monthly Gross Salary:                                                           
Monthly Take home salary:                                                       
----                                                                            
Employee Number: 101                                                            
Name: RAVI                                                                      
Basic_Salary: 130000                                                            
Regular Increment: 2000                                                         
Increased Basic Salary: 132000                                                  
Performance incentive:                                                          
DA: 66000                                                                       
PF: 15840                                                                       
Other Incentive: 10000                                                          
Advance tax paid: 4000                                                          
Monthly Gross Salary:                                                           
Monthly Take home salary:                                                       
----                                                                            
Employee Number: 102                                                            
Name: VIJAY                                                                     
Basic_Salary: 210000                                                            
Regular Increment: 5000                                                         
Increased Basic Salary: 215000                                                  
Performance incentive:                                                          
DA: 107500                                                                      
PF: 25800                                                                       
Other Incentive: 10000                                                          
Advance tax paid: 9000                                                          
Monthly Gross Salary:                                                           
Monthly Take home salary:                                                       
----                                                                            
Employee Number: 106                                                            
Name: RAJ                                                                       
Basic_Salary: 300000                                                            
Regular Increment: 7000                                                         
Increased Basic Salary: 307000                                                  
Performance incentive:                                                          
DA: 153500                                                                      
PF: 36840                                                                       
Other Incentive: 10000                                                          
Advance tax paid: 3000                                                          
Monthly Gross Salary:                                                           
Monthly Take home salary:                                                       

PL/SQL procedure successfully completed.

SQL> create table account (
  2      account_number number primary key,
  3      balance number check (balance > 1000)
  4  );

Table created.

SQL> 
SQL> insert into account values (1, 5000);

1 row created.

SQL> insert into account values (2, 2000);

1 row created.

SQL> insert into account values (3, 1500);

1 row created.

SQL> insert into account values (4, 10000);

1 row created.

SQL> commit;

Commit complete.

SQL> 
SQL> declare
  2      v_account_number account.account_number%type;
  3      v_withdrawal number;
  4      v_current_balance number;
  5      v_new_balance number;
  6  begin
  7      v_account_number := &account_number;
  8      v_withdrawal := &withdrawal_amount;
  9      select balance into v_current_balance from account where account_number = v_account_number;
 10      v_new_balance := v_current_balance - v_withdrawal;
 11      if v_new_balance > 1000 then
 12          update account set balance = v_new_balance where account_number = v_account_number;
 13          dbms_output.put_line('Current balance: ' || v_current_balance);
 14          dbms_output.put_line('Withdrawal of ' || v_withdrawal || ' is successful.');
 15          dbms_output.put_line('Updated current balance: ' || v_new_balance);
 16      else
 17          dbms_output.put_line('Current balance: ' || v_current_balance);
 18          dbms_output.put_line('Insufficient fund to withdraw, try with lesser withdrawal amount');
 19      end if;
 20  end;
 21  /
Enter value for account_number: 1
old   7:     v_account_number := &account_number;
new   7:     v_account_number := 1;
Enter value for withdrawal_amount: 2000
old   8:     v_withdrawal := &withdrawal_amount;
new   8:     v_withdrawal := 2000;
Current balance: 5000                                                           
Withdrawal of 2000 is successful.                                               
Updated current balance: 3000                                                   

PL/SQL procedure successfully completed.

SQL> declare
  2      v_account_number account.account_number%type;
  3      v_withdrawal number;
  4      v_current_balance number;
  5      v_new_balance number;
  6  begin
  7      v_account_number := &account_number;
  8      v_withdrawal := &withdrawal_amount;
  9      select balance into v_current_balance from account where account_number = v_account_number;
 10      v_new_balance := v_current_balance - v_withdrawal;
 11      if v_new_balance > 1000 then
 12          update account set balance = v_new_balance where account_number = v_account_number;
 13          dbms_output.put_line('Current balance: ' || v_current_balance);
 14          dbms_output.put_line('Withdrawal of ' || v_withdrawal || ' is successful.');
 15          dbms_output.put_line('Updated current balance: ' || v_new_balance);
 16      else
 17          dbms_output.put_line('Current balance: ' || v_current_balance);
 18          dbms_output.put_line('Insufficient fund to withdraw, try with lesser withdrawal amount');
 19      end if;
 20  end;
 21  /
Enter value for account_number: 3
old   7:     v_account_number := &account_number;
new   7:     v_account_number := 3;
Enter value for withdrawal_amount: 2000
old   8:     v_withdrawal := &withdrawal_amount;
new   8:     v_withdrawal := 2000;
Current balance: 1500                                                           
Insufficient fund to withdraw, try with lesser withdrawal amount                

PL/SQL procedure successfully completed.

SQL> declare
  2      cursor cur_projs is
  3          select e.name as project_leader, p.prj_name from prj_details p join emp e on p.lead_by_empcode = e.empcode
  4           where p.actual_budget < p.budget_allocated;
  5  begin
  6      for rec in cur_projs loop
  7          dbms_output.put_line('----');
  8          dbms_output.put_line('Project leader: ' || rec.project_leader);
  9          dbms_output.put_line('Project name: ' || rec.prj_name);
 10      end loop;
 11  end;
 12  /
----                                                                            
Project leader: RAVI                                                            
Project name: Alpha                                                             
----                                                                            
Project leader: VIJAY                                                           
Project name: SPYDER                                                            
----                                                                            
Project leader: RAJ                                                             
Project name: Beta                                                              
----                                                                            
Project leader: PRASAD                                                          
Project name: VENUS                                                             
----                                                                            
Project leader: PRASAD                                                          
Project name: SATURN                                                            
----                                                                            
Project leader: BHASKAR                                                         
Project name: ZEUS                                                              

PL/SQL procedure successfully completed.

SQL> declare
  2      cursor cur_emp is
  3          select name, designation from emp;
  4  begin
  5      for rec in cur_emp loop
  6          dbms_output.put_line('----');
  7          dbms_output.put_line('Name: ' || rec.name);
  8          dbms_output.put_line('Designation: ' || rec.designation);
  9          dbms_output.put_line('Email Generated: ' || lower(rec.name) || '.' ||
 10           lower(replace(rec.designation, ' ', '_')) || '@digisol.com');
 11      end loop;
 12  end;
 13  /
----                                                                            
Name: RAJESH                                                                    
Designation: DEVELOPER                                                          
Email Generated: rajesh.developer@digisol.com                                   
----                                                                            
Name: RAVI                                                                      
Designation: PROJECT LEADER                                                     
Email Generated: ravi.project_leader@digisol.com                                
----                                                                            
Name: VIJAY                                                                     
Designation: PROJECT MANAGER                                                    
Email Generated: vijay.project_manager@digisol.com                              
----                                                                            
Name: AJAY                                                                      
Designation: TECHNICAL HEAD                                                     
Email Generated: ajay.technical_head@digisol.com                                
----                                                                            
Name: BHASKAR                                                                   
Designation: PROJECT DIRECTOR                                                   
Email Generated: bhaskar.project_director@digisol.com                           
----                                                                            
Name: RAJ                                                                       
Designation: PROJECT LEADER                                                     
Email Generated: raj.project_leader@digisol.com                                 
----                                                                            
Name: MANISH                                                                    
Designation: DEVELOPER                                                          
Email Generated: manish.developer@digisol.com                                   
----                                                                            
Name: PRASAD                                                                    
Designation: CEO                                                                
Email Generated: prasad.ceo@digisol.com                                         
----                                                                            
Name: PRAYAS                                                                    
Designation: DEVELOPER                                                          
Email Generated: prayas.developer@digisol.com                                   
----                                                                            
Name: ABHINDRA                                                                  
Designation: PROJECT MANAGER                                                    
Email Generated: abhindra.project_manager@digisol.com                           

PL/SQL procedure successfully completed.

SQL> declare
  2      v_account_number account.account_number%type;
  3      v_balance number;
  4     v_min_balance number := 2000;
  5     min_balance_violated exception;
  6  begin
  7      v_account_number := &account_number;
  8      select balance into v_balance from account where account_number = v_account_number;
  9     if v_balance < v_min_balance then
 10             raise min_balance_violated;
 11     end if;
 12     dbms_output.put_line('Balance: ' || v_balance);
 13  exception
 14     when no_data_found then
 15             dbms_output.put_line('No account exists with account number ' || v_account_number);
 16     when min_balance_violated then
 17             dbms_output.put_line('Balance is less than minimum balance!');
 18  end;
 19  /
Enter value for account_number: 3
old   7:     v_account_number := &account_number;
new   7:     v_account_number := 3;
Balance is less than minimum balance!

PL/SQL procedure successfully completed.

SQL> declare
  2      v_account_number account.account_number%type;
  3      v_balance number;
  4     v_min_balance number := 2000;
  5     min_balance_violated exception;
  6  begin
  7      v_account_number := &account_number;
  8      select balance into v_balance from account where account_number = v_account_number;
  9     if v_balance < v_min_balance then
 10             raise min_balance_violated;
 11     end if;
 12     dbms_output.put_line('Balance: ' || v_balance);
 13  exception
 14     when no_data_found then
 15             dbms_output.put_line('No account exists with account number ' || v_account_number);
 16     when min_balance_violated then
 17             dbms_output.put_line('Balance is less than minimum balance!');
 18  end;
 19  /
Enter value for account_number: 5
old   7:     v_account_number := &account_number;
new   7:     v_account_number := 5;
No account exists with account number 5

PL/SQL procedure successfully completed.

SQL> declare
  2      p_skill_experience number := &skill_experience;
  3  begin
  4      for rec in (
  5          select e.empcode, e.name, s.skillname, es.skill_experience from emp e join emp_skill es on e.empcode = es.empno
  6           join skill s on es.skillid = s.skillid where s.skillname in ('Full stack', 'Oracle', 'AZURE')
  7           and es.skill_experience >= p_skill_experience order by s.skillname, e.name
  8      ) loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Skill name: ' || rec.skillname);
 13          dbms_output.put_line('Skill experience: ' || rec.skill_experience);
 14      end loop;
 15  end;
 16  /
Enter value for skill_experience: 12
old   2:     p_skill_experience number := &skill_experience;
new   2:     p_skill_experience number := 12;
----                                                                            
Employee code: 110                                                              
Employee name: BHASKAR                                                          
Skill name: Full stack                                                          
Skill experience: 14                                                            
----                                                                            
Employee code: 100                                                              
Employee name: RAJESH                                                           
Skill name: Full stack                                                          
Skill experience: 15                                                            
----                                                                            
Employee code: 108                                                              
Employee name: AJAY                                                             
Skill name: Oracle                                                              
Skill experience: 18                                                            
----                                                                            
Employee code: 110                                                              
Employee name: BHASKAR                                                          
Skill name: Oracle                                                              
Skill experience: 20                                                            
----                                                                            
Employee code: 106                                                              
Employee name: RAJ                                                              
Skill name: Oracle                                                              
Skill experience: 12                                                            

PL/SQL procedure successfully completed.

SQL> declare
  2      p_client char(2) := '&client';
  3      p_rating char(1) := '&rating';
  4      cursor emp_info is
  5          select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
  6           where w.clientid = p_client and w.rating = p_rating;
  7  begin
  8      for rec in emp_info loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Designation: ' || rec.designation);
 13      end loop;
 14  end;
 15  /
Enter value for client: 
old   2:     p_client char(2) := '&client';
new   2:     p_client char(2) := '';
Enter value for rating: 
old   3:     p_rating char(1) := '&rating';
new   3:     p_rating char(1) := '';

PL/SQL procedure successfully completed.

SQL> declare
  2      p_client char(2) := '&client';
  3      p_rating char(1) := '&rating';
  4      cursor emp_info is
  5          select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
  6           where w.clientid = p_client and w.rating = p_rating;
  7  begin
  8      for rec in emp_info loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Designation: ' || rec.designation);
 13      end loop;
 14  end;
 15  /
Enter value for client: C1
old   2:     p_client char(2) := '&client';
new   2:     p_client char(2) := 'C1';
Enter value for rating: A
old   3:     p_rating char(1) := '&rating';
new   3:     p_rating char(1) := 'A';

PL/SQL procedure successfully completed.

SQL> declare
  2      p_client char(2) := '&client';
  3      p_rating char(1) := '&rating';
  4      cursor emp_info is
  5          select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
  6           where w.clientid = p_client and w.rating = p_rating;
  7  begin
  8      for rec in emp_info loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Designation: ' || rec.designation);
 13      end loop;
 14  end;
 15  /
Enter value for client: C1
old   2:     p_client char(2) := '&client';
new   2:     p_client char(2) := 'C1';
Enter value for rating: B
old   3:     p_rating char(1) := '&rating';
new   3:     p_rating char(1) := 'B';

PL/SQL procedure successfully completed.

SQL> declare
  2      p_client char(2) := '&client';
  3      p_rating char(1) := '&rating';
  4      cursor emp_info is
  5          select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
  6           where w.clientid = p_client and w.rating = p_rating;
  7  begin
  8      for rec in emp_info loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Designation: ' || rec.designation);
 13      end loop;
 14  end;
 15  /
Enter value for client: C1
old   2:     p_client char(2) := '&client';
new   2:     p_client char(2) := 'C1';
Enter value for rating: A
old   3:     p_rating char(1) := '&rating';
new   3:     p_rating char(1) := 'A';

PL/SQL procedure successfully completed.

SQL> declare
  2      p_client char(2) := '&client';
  3      p_rating char(1) := '&rating';
  4      cursor emp_info is
  5          select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
  6           where w.clientid = p_client; -- and w.rating = p_rating;
  7  begin
  8      for rec in emp_info loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Designation: ' || rec.designation);
 13      end loop;
 14  end;
 15  /
Enter value for client: C1
old   2:     p_client char(2) := '&client';
new   2:     p_client char(2) := 'C1';
Enter value for rating: A
old   3:     p_rating char(1) := '&rating';
new   3:     p_rating char(1) := 'A';

PL/SQL procedure successfully completed.

SQL> declare
  2      p_client char(2) := '&client';
  3      p_rating char(1) := '&rating';
  4      cursor emp_info is
  5          select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
  6           where w.rating = p_rating;
  7  begin
  8      for rec in emp_info loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Designation: ' || rec.designation);
 13      end loop;
 14  end;
 15  /
Enter value for client: C1
old   2:     p_client char(2) := '&client';
new   2:     p_client char(2) := 'C1';
Enter value for rating: A
old   3:     p_rating char(1) := '&rating';
new   3:     p_rating char(1) := 'A';
----                                                                            
Employee code: 100                                                              
Employee name: RAJESH                                                           
Designation: DEVELOPER                                                          
----                                                                            
Employee code: 100                                                              
Employee name: RAJESH                                                           
Designation: DEVELOPER                                                          
----                                                                            
Employee code: 101                                                              
Employee name: RAVI                                                             
Designation: PROJECT LEADER                                                     
----                                                                            
Employee code: 102                                                              
Employee name: VIJAY                                                            
Designation: PROJECT MANAGER                                                    
----                                                                            
Employee code: 102                                                              
Employee name: VIJAY                                                            
Designation: PROJECT MANAGER                                                    
----                                                                            
Employee code: 110                                                              
Employee name: BHASKAR                                                          
Designation: PROJECT DIRECTOR                                                   

PL/SQL procedure successfully completed.

SQL> select clientid from work_exp;

CLI                                                                             
---                                                                             
                                                                                
C3                                                                              
                                                                                
C2                                                                              
                                                                                
C2                                                                              
C3                                                                              
C4                                                                              
C2                                                                              
C4                                                                              
C8                                                                              

CLI                                                                             
---                                                                             
C5                                                                              
C5                                                                              
C10                                                                             
C11                                                                             

15 rows selected.

SQL> select * from work_exp;

   EMPCODE PRJ WORK_EXPERIENCE CLI R                                            
---------- --- --------------- --- -                                            
       100 P1               20     A                                            
       100 P3               15 C3  A                                            
       101 P1               16     A                                            
       102 P2               18 C2  B                                            
       102 P1               18     A                                            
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

SQL> update work_exp set clientid='C1' where empcode=100 and prjid='P1';
update work_exp set clientid='C1' where empcode=100 and prjid='P1'
*
ERROR at line 1:
ORA-02291: integrity constraint (DSE095.SYS_C00109248) violated - parent key 
not found 


SQL> select * from client;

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

SQL> insert into client values ('C1', 'ABC', '+48-87489389', 'aaa@abc.com');

1 row created.

SQL> update work_exp set clientid='C1' where empcode=100 and prjid='P1';

1 row updated.

SQL> update work_exp set clientid='C1' where empcode=101 and prjid='P1';

1 row updated.

SQL> update work_exp set clientid='C1' where empcode=102 and prjid='P1';

1 row updated.

SQL> declare
  2      p_client char(2) := '&client';
  3      p_rating char(1) := '&rating';
  4      cursor emp_info is
  5          select e.empcode, e.name, e.designation from emp e join work_exp w on e.empcode = w.empcode
  6           where w.clientid = p_client and w.rating = p_rating;
  7  begin
  8      for rec in emp_info loop
  9          dbms_output.put_line('----');
 10          dbms_output.put_line('Employee code: ' || rec.empcode);
 11          dbms_output.put_line('Employee name: ' || rec.name);
 12          dbms_output.put_line('Designation: ' || rec.designation);
 13      end loop;
 14  end;
 15  /
Enter value for client: C1
old   2:     p_client char(2) := '&client';
new   2:     p_client char(2) := 'C1';
Enter value for rating: A
old   3:     p_rating char(1) := '&rating';
new   3:     p_rating char(1) := 'A';
----                                                                            
Employee code: 100                                                              
Employee name: RAJESH                                                           
Designation: DEVELOPER                                                          
----                                                                            
Employee code: 101                                                              
Employee name: RAVI                                                             
Designation: PROJECT LEADER                                                     
----                                                                            
Employee code: 102                                                              
Employee name: VIJAY                                                            
Designation: PROJECT MANAGER                                                    

PL/SQL procedure successfully completed.

SQL> commit;

Commit complete.

SQL> declare
  2      cursor highest_exp is
  3          select e.name, w.work_experience from emp e join work_exp w on e.empcode = w.empcode
  4           order by w.work_experience desc;
  5      counter number := 0;
  6  begin
  7      for rec in highest_exp loop
  8          dbms_output.put_line('----');
  9          dbms_output.put_line('Employee name: ' || rec.name);
 10          dbms_output.put_line('Work experience: ' || rec.work_experience);
 11          counter := counter + 1;
 12          exit when counter = 5;
 13      end loop;
 14  end;
 15  /
----                                                                            
Employee name: RAJ                                                              
Work experience: 20                                                             
----                                                                            
Employee name: RAJESH                                                           
Work experience: 20                                                             
----                                                                            
Employee name: VIJAY                                                            
Work experience: 20                                                             
----                                                                            
Employee name: MANISH                                                           
Work experience: 19                                                             
----                                                                            
Employee name: VIJAY                                                            
Work experience: 18                                                             

PL/SQL procedure successfully completed.

SQL> spool off;
