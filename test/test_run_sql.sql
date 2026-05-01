create or replace package test_run_sql as
    --%suite(Test function run_sql)

    --%beforeall
    procedure prepare_data;

    --%afterall
    procedure cleanup_data;

    --%test(apple)
    procedure test_select_apple;

    --%test(banana)
    procedure test_select_banana;
end test_run_sql;
/

create or replace package body test_run_sql as

    procedure prepare_data
    as
    begin
        insert into my_test(value) values('apple');
    end prepare_data;

    procedure cleanup_data
    as
    begin
        delete from my_test where value = 'apple';
    end cleanup_data;

    procedure test_select_apple
    as
        l_sql    clob;
        l_expect json_array_t;
        l_result clob;
        l_actual json_array_t;
    begin
        l_sql := q'[select value from my_test where value = 'apple']';
        l_expect := json_array_t.parse('[{"VALUE":"apple"}]');
        l_result := my_run_sql(l_sql);
        l_actual := json_array_t.parse(l_result);
        ut.expect(l_actual).to_equal(l_expect);
    end test_select_apple;

    procedure test_select_banana
    as
        l_sql    clob;
        l_expect json_array_t;
        l_result clob;
        l_actual json_array_t;
    begin
        l_sql := q'[select value from my_test where value = 'apple']';
        l_expect := json_array_t.parse('[{"VALUE":"banana"}]');
        l_result := my_run_sql(l_sql);
        l_actual := json_array_t.parse(l_result);
        -- ut.expect(l_actual).to_equal(l_expect);
        ut.expect(l_actual).to_( equal(l_expect) );
    end test_select_banana;

end test_run_sql;
/

begin
    ut.run('test_run_sql');
end;
/