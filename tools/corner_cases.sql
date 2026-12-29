jdbc:simpledb:cornerdb
create table T1(A int, B varchar(9))
insert into T1(A,B) values(3,'Three')
update t1 set b=a where a=3
insert into T1(A,B) values(1,'a string that is longer than nine')
insert into T1(A,B) values(2,'two')
select a,b from t1
create table T1(X int)
select a from t1
select x from t1
create table a_very_long_table_name(a_very_long_field_name int)
insert into a_very_long_table_name(a_very_long_field_name) values(1)
select a_very_long_field_name from a_very_long_table_name
create table un(s varchar(6))
select tblname, slotsize from tblcat
create index a_very_long_index_name on t1(a)
select indexname, tablename, fieldname from idxcat
exit
