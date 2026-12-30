#!/usr/bin/env bash
# Runs the same programs in the Java original and in this port, each in a directory of its own, and
# compares their output and every file they leave behind, byte by byte.
#
# Usage: tools/compare_java.sh CLASSES
# CLASSES is a directory with the compiled classes of original SimpleDB codes:
#   javac -d CLASSES $(find simpledb/src simpleclient/src -name '*.java' ! -name module-info.java)
# Build the port first, with tools/build.sh.
set -u
classes=$(cd "$1" && pwd)
root=$(cd "$(dirname "$0")/.." && pwd)
export LC_ALL=C.UTF-8
work=$(mktemp -d "${TMPDIR:-/tmp}/simpledb-compare.XXXXXX")
mkdir "$work/java" "$work/blood"
failed=0

# check NAME JAVA_CLASS BLOOD_PROGRAM [FILTER]
# Standard input goes to both programs. FILTER is a sed script for the parts of the output that depend
# on random numbers, or that belong to the JVM.
check() {
    local name=$1 class=$2 program=$3 filter=${4:-}
    cat >"$work/in"
    (cd "$work/java" && timeout 100 java -Dstdout.encoding=UTF-8 -cp "$classes" "$class" <"$work/in" 2>"$work/$name.java.err" | sed -E "$filter" >"$work/$name.java.out")
    (cd "$work/blood" && timeout 100 "$root/build/$program" <"$work/in" 2>"$work/$name.blood.err" | sed -E "$filter" >"$work/$name.blood.out")
    if diff "$work/$name.java.out" "$work/$name.blood.out" >"$work/$name.diff"; then
        echo "same output  $name ($(wc -l <"$work/$name.java.out") lines)"
    else
        echo "DIFFERENT    $name, see $work/$name.diff"
        failed=1
    fi
}

# same_files DIRECTORY: compares all files of a database.
same_files() {
    if diff -r "$work/java/$1" "$work/blood/$1" >"$work/files.diff"; then
        echo "same files   $1 ($(ls "$work/java/$1" | wc -l) files)"
    else
        echo "DIFFERENT    files of $1:"
        cat "$work/files.diff"
        failed=1
    fi
}

# The JVM's explanation of a null pointer is its own.
jvm='s/(NullPointerException|IndexOutOfBoundsException).*/\1/'

check file_test simpledb.file.FileTest simpledb.file.file_test </dev/null
check java_file_test simpledb.file.JavaFileTest simpledb.file.java_file_test </dev/null
check random_access_file_test simpledb.file.RandomAccessFileTest simpledb.file.random_access_file_test </dev/null
check log_test simpledb.log.LogTest simpledb.log.log_test </dev/null
check buffer_file_test simpledb.buffer.BufferFileTest simpledb.buffer.buffer_file_test </dev/null
check buffer_test simpledb.buffer.BufferTest simpledb.buffer.buffer_test </dev/null
check buffer_mgr_test simpledb.buffer.BufferMgrTest simpledb.buffer.buffer_mgr_test </dev/null
check tx_test simpledb.tx.TxTest simpledb.tx.tx_test </dev/null
check recovery_test_1 simpledb.tx.recovery.RecoveryTest simpledb.tx.recovery.recovery_test </dev/null
check recovery_test_2 simpledb.tx.recovery.RecoveryTest simpledb.tx.recovery.recovery_test </dev/null
for d in filetest logtest bufferfiletest buffertest buffermgrtest txtest recoverytest; do same_files $d; done

check layout_test simpledb.record.LayoutTest simpledb.record.layout_test </dev/null
# Random records: compares which slots get filled, and the order of the steps.
random='s/\{.*\}/{...}/; /^slot/d; s/^[0-9]+ values/N values/'
check record_test simpledb.record.RecordTest simpledb.record.record_test "$random" </dev/null
check table_scan_test simpledb.record.TableScanTest simpledb.record.table_scan_test "$random" </dev/null
check table_mgr_test simpledb.metadata.TableMgrTest simpledb.metadata.table_mgr_test </dev/null
check metadata_mgr_test simpledb.metadata.MetadataMgrTest simpledb.metadata.metadata_mgr_test </dev/null
same_files tblmgrtest

check tokenizer_test simpledb.parse.TokenizerTest simpledb.parse.tokenizer_test <<<"select a-b, 1.9 -5 - -.5 'It'  \"q\\tx\" x.y a=1 // no"
check lexer_test simpledb.parse.LexerTest simpledb.parse.lexer_test <<<$'a = 3\n-7 = Bcd\n99999999999 = x'
statements=$(cat <<'SQL'
select a, b from t, u where a = 3 and b = 'x' and c = d
select a from
select a from t where a
SELECT a FROM t
insert into t(a, b) values (1, 'it''s')
insert into t(a) values (-1.9)
delete from t where a = 1 or b = 2
update t set a = b where a-b = 1
update t set a = 'open
create table t(a int, b varchar(10))
create table t(a int, b varchar)
create index i on t(a)
create view v as select a from t where b = 'x'
drop table t
select table from t
select été from täble
SQL
)
check parser_test simpledb.parse.ParserTest simpledb.parse.parser_test <<<"$statements"
check parser_test_actions simpledb.parse.ParserTestActions simpledb.parse.parser_test_actions <<<"$statements"
check pred_parser_test simpledb.parse.PredParserTest simpledb.parse.pred_parser_test <<<$'a = 1\na = b and c = \'x\'\na = 1 and\n= 3'

check scan_test1 simpledb.query.ScanTest1 simpledb.query.scan_test1 '/^rec/d' </dev/null
check scan_test2 simpledb.query.ScanTest2 simpledb.query.scan_test2 </dev/null
check product_test simpledb.query.ProductTest simpledb.query.product_test </dev/null
check planner_test1 simpledb.plan.PlannerTest1 simpledb.plan.planner_test1 '/^rec/d' </dev/null
check planner_test2 simpledb.plan.PlannerTest2 simpledb.plan.planner_test2 </dev/null
for d in scantest2 producttest plannertest2; do same_files $d; done

check create_student_db simpleclient.embedded.CreateStudentDB simpleclient.embedded.create_student_db </dev/null
check student_major simpleclient.embedded.StudentMajor simpleclient.embedded.student_major </dev/null
check find_majors simpleclient.embedded.FindMajors simpleclient.embedded.find_majors <<<'math'
check student_major_no_jdbc StudentMajorNoJDBC simpleclient.student_major_no_jdbc </dev/null
check single_table_plan_test simpledb.plan.SingleTablePlanTest simpledb.plan.single_table_plan_test </dev/null
check multi_table_plan_test simpledb.plan.MultiTablePlanTest simpledb.plan.multi_table_plan_test </dev/null
check change_major simpleclient.embedded.ChangeMajor simpleclient.embedded.change_major </dev/null
check create_indexes SimpleIJ simpleclient.simple_ij <<'SQL'
jdbc:simpledb:studentdb
create index idxmajor on student(majorid)
create index idxsid on enroll(studentid)
exit
SQL
check index_update_test simpledb.index.IndexUpdateTest simpledb.index.index_update_test </dev/null
check index_retrieval_test simpledb.index.IndexRetrievalTest simpledb.index.index_retrieval_test </dev/null
check index_select_test simpledb.index.query.IndexSelectTest simpledb.index.query.index_select_test </dev/null
check index_join_test simpledb.index.query.IndexJoinTest simpledb.index.query.index_join_test </dev/null
check planner_student_test simpledb.plan.PlannerStudentTest simpledb.plan.planner_student_test </dev/null
check print_log_file simpledb.tx.recovery.PrintLogFile simpledb.tx.recovery.print_log_file </dev/null
same_files studentdb

check sql SimpleIJ simpleclient.simple_ij "$jvm" <"$root/tools/statements.sql"
same_files ijdb
check corner_cases SimpleIJ simpleclient.simple_ij "$jvm" <"$root/tools/corner_cases.sql"
# When a statement assigns an integer to a string field, Java writes a log record before it fails.
rm "$work"/{java,blood}/cornerdb/simpledb.log
same_files cornerdb

# The planners, the index and the operators that the default configuration does not use.
mkdir "$work/classes"
javac -cp "$classes" -d "$work/classes" "$root/tools/java/Operators.java"
only=$classes
classes=$classes:$work/classes
check operators Operators tools.operators </dev/null
same_files opsdb
classes=$only

# Both versions take turns on one database. In the end it must be the same as the one that only Java
# has worked on.
mkdir "$work/mixed" "$work/pure"
turn() { # turn DIRECTORY VERSION JAVA_CLASS BLOOD_PROGRAM
    if [ "$2" = java ]; then
        (cd "$work/$1" && java -cp "$classes" "$3" >>"$work/$1.out" 2>>"$work/$1.err")
    else
        (cd "$work/$1" && "$root/build/$4" >>"$work/$1.out" 2>>"$work/$1.err")
    fi
}
other=java
for step in \
    "simpleclient.embedded.CreateStudentDB simpleclient.embedded.create_student_db" \
    "simpleclient.embedded.ChangeMajor simpleclient.embedded.change_major" \
    "simpleclient.embedded.StudentMajor simpleclient.embedded.student_major" \
    "simpledb.plan.PlannerStudentTest simpledb.plan.planner_student_test" \
    "simpleclient.embedded.StudentMajor simpleclient.embedded.student_major" \
    "simpledb.plan.MultiTablePlanTest simpledb.plan.multi_table_plan_test"; do
    turn pure java $step
    turn mixed $other $step
    if [ $other = java ]; then other=blood; else other=java; fi
done
if diff "$work/pure.out" "$work/mixed.out" >/dev/null && diff -r "$work/pure/studentdb" "$work/mixed/studentdb" >/dev/null; then
    echo "same result  when Java and Blood take turns on one database"
else
    echo "DIFFERENT    result when Java and Blood take turns on one database"
    failed=1
fi

echo
if [ $failed -eq 0 ]; then echo "no differences"; else echo "there are differences"; fi
echo "the files are in $work"
exit $failed
