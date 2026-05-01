create or replace function my_run_sql(
    p_statement in varchar2
)
return clob
as
    l_sql    varchar2(400 char);
    l_result clob;
begin
    l_sql := apex_string.format('select json_arrayagg(json_object(*)) from (%s)', p_statement);
    execute immediate l_sql into l_result;
    return l_result;
end my_run_sql;
/

create or replace function my_insert(
    p_value in varchar2
)
return number
as
    l_id number;
begin
    insert into my_test(value) values(p_value) returning id into l_id;
    return l_id;
end my_insert;
/

create or replace procedure my_delete(
    p_value in varchar2
)
as
begin
    delete from my_test where value = p_value;
end my_delete;
/

create or replace procedure my_update(
    p_id in number,
    p_value in varchar2
)
as
begin
    update my_test set value = p_value where id = p_id;
end;
/