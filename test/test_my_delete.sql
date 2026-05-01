create or replace package test_my_delete as
    --%suite(Test function my_delete)

    --%beforeeach
    procedure prepare_data;

    --%aftereach
    procedure cleanup_data;

    --%test(apple)
    procedure test_delete_apple;

    --%test(banana)
    procedure test_delete_banana;
end test_my_delete;
/

create or replace package body test_my_delete as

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

    procedure test_delete_apple
    as
        l_actual number;
        l_expect number;
    begin
        select count(*) into l_actual from my_test where value = 'apple';
        my_delete('apple');
        select count(*) into l_expect from my_test where value = 'apple';
        ut.expect( l_actual ).to_( be_greater_than( l_expect ) );
    end test_delete_apple;

    procedure test_delete_banana
    as
        l_actual number;
        l_expect number;
    begin
        select count(*) into l_actual from my_test where value = 'banana';
        my_delete('banana');
        select count(*) into l_expect from my_test where value = 'banana';
        ut.expect( l_actual ).to_( be_greater_than( l_expect ) );
    end test_delete_banana;

end test_my_delete;
/

begin
    ut.run('test_my_delete');
end;
/