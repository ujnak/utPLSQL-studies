create or replace package test_my_update as
    --%suite(Test function my_update)

    --%beforeeach
    procedure prepare_data;

    --%aftereach
    procedure cleanup_data;

    --%test(apple)
    procedure test_update_apple;

    --%test(banana)
    procedure test_update_banana;
end test_my_update;
/

create or replace package body test_my_update as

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

    procedure test_update_apple
    as
        l_id     my_test.id%type;
        l_actual my_test.value%type;
    begin
        select id into l_id from my_test where value = 'apple';
        my_update(l_id, 'banana');
        select value into l_actual from my_test where id = l_id;
        ut.expect( l_actual ).to_( equal( 'banana' ) );
    end test_update_apple;

    procedure test_update_banana
    as
        l_id     my_test.id%type;
        l_actual my_test.value%type;
    begin
        select id into l_id from my_test where value = 'banana';
        my_update(l_id, 'apple');
        select value into l_actual from my_test where id = l_id;
        ut.expect( l_actual ).to_( equal('apple') );
    end test_update_banana;

end test_my_update;
/

begin
    ut.run('test_my_update');
    -- ut.run('test_my_update', ut_documentation_reporter());
    -- ut.run( 'test_my_update', ut_junit_reporter() );
    /*
    for r in (
        select column_value from table(ut.run('test_my_update', ut_junit_reporter()))
    )
    loop
        dbms_output.put_line(r.column_value);
    end loop;
    */
end;
/