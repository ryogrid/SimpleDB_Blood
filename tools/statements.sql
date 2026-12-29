jdbc:simpledb:ijdb
create table T1(A int, B varchar(9))
insert into T1(A,B) values(1,'one')
insert into T1(A,B) values(2,'two')
insert into T1(A,B) values(3,'Three')
insert into T1(A) values(-4)
insert into T1(B,A) values('five', 5, 6)
insert into T1(A,B) values(99999999999,'big')
select a, b from t1
SELECT a from t1
select b from t1 where a=2
select B, A from T1 where 2=a and b='two'
select a from t1 where a=b
select a from t1 where a='1'
select a from t1 where 1=1
select a from t1 where 1=2
update t1 set b='zwei' where a=2
update t1 set a=a where b='one'
update t1 set b='a string that is longer than nine' where a=1
select a,b from t1
create table T2(C int, D varchar(5))
insert into t2(c,d) values(3,'ccc')
insert into t2(c,d) values(2,'bbb')
insert into t2(c,d) values(2,'BBB')
delete from t1 where a=1
select a,b from t1
select x from t1
select a, a from t1
select a from t1, t1
select a from nosuch
select a from nosuch
insert into nosuch(a) values(1)
insert into t1(a,b) values(7)
insert into t1(a,b) values('x','y')
insert into t1(z) values(1)
update t1 set z=1
delete from t1 where z=1
bogus

select
select a from t1 where a=2 or a=3
select a from t1 where b='zw
create view v as select b from t1 where a=3
select b from v
create view w as select a from t1 where b='two'
select a from w
create view x(a) as select a from t1
create view long as select a, b from t1, t2 where a=c and b=d and a=1 and c=2 and a=3 and c=4 and a=5 and c=66
select a from long
select a,b,c,d from t1,t2 where a=c
select a,b,c,d from t1,t2
select a,b,c,d from t2,t1 where d='bbb'
create table empty(e int)
select e, a from empty, t1
select a, e from t1, empty
create table un(s varchar(6))
insert into un(s) values('héé')
insert into un(s) values('日本')
insert into un(s) values('')
select s from un
create index ia on t1(a)
insert into t1(a,b) values(8,'acht')
select a from t1 where a=8
select indexname, tablename, fieldname from idxcat
select viewname, viewdef from viewcat
select tblname, slotsize from tblcat
select tblname, fldname, type, length, offset from fldcat
delete from t2
select c from t2
create view vv as select a from t1, v where a=2
select a from vv
create table three(k int)
insert into three(k) values(1)
insert into three(k) values(2)
select a, c, k from t1, t2, three where a=k and c=k
exit
