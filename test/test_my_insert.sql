create or replace package test_my_insert as
    --%suite(Test function my_insert)

    --%beforeeach
    procedure prepare_data;

    --%aftereach
    procedure cleanup_data;

    --%test(apple)
    --%throws(-00001)
    procedure test_insert_apple;

    --%test(banana)
    procedure test_insert_banana;
end test_my_insert;
/

create or replace package body test_my_insert as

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

    procedure test_insert_apple
    as
        l_id my_test.id%type;
        l_actual my_test.value%type;
    begin
        l_id := my_insert('apple');
        select value into l_actual from my_test where id = l_id;
        ut.expect(l_actual).to_equal('apple');
    end test_insert_apple;

    procedure test_insert_banana
    as
        l_id my_test.id%type;
        l_actual my_test.value%type;
    begin
        l_id := my_insert('banana');
        select value into l_actual from my_test where id = l_id;
        ut.expect(l_actual).to_equal('banana');
    end test_insert_banana;

end test_my_insert;
/

begin
    ut.run('test_my_insert');
end;
/