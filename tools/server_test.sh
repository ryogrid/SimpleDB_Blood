#!/usr/bin/env bash
# Tests the server with concurrent clients, with clients that vanish, and with a crash.
# Usage: tools/server_test.sh [CLIENTS]    (needs port 1099, and the programs built by tools/build.sh)
set -u
bin=$(cd "$(dirname "$0")/../build" && pwd)
clients=${1:-8}
work=$(mktemp -d "${TMPDIR:-/tmp}/simpledb-server.XXXXXX")
cd "$work" || exit 1
failed=0
server=

start() {
    "$bin/simpledb.server.start_server" testdb >>server.out 2>>server.err &
    server=$!
    for _ in $(seq 50); do
        if (exec 3<>/dev/tcp/127.0.0.1/1099) 2>/dev/null; then return; fi
        sleep 0.1
    done
    echo "the server did not start"; cat server.err; exit 1
}
trap '[ -n "$server" ] && kill $server 2>/dev/null' EXIT

# sql: runs the statements from standard input in one connection.
sql() { { echo jdbc:simpledb://localhost; cat; } | timeout 60 "$bin/simpleclient.simple_ij" 2>&1; }

expect() { # expect WHAT ACTUAL EXPECTED
    if [ "$2" = "$3" ]; then echo "ok      $1: $2"; else echo "FAILED  $1: $2 instead of $3"; failed=1; fi
}
rows() { echo "select n from $1" | sql | grep -cE '^(SQL> )? *[0-9]+$'; }

start
for i in $(seq "$clients"); do echo "create table t$i(n int, s varchar(20))"; done | sql >/dev/null

# Every client writes to a table of its own, and all read the catalog.
for i in $(seq "$clients"); do
    for n in $(seq 25); do echo "insert into t$i(n, s) values($n, 'client $i')"; done | sql >"client$i" &
    pids[i]=$!
done
wait "${pids[@]}"
for i in $(seq "$clients"); do
    expect "rows of client $i" "$(rows "t$i")" "$(grep -c '1 records processed' "client$i")"
done
expect "failed statements" "$(cat client* | grep -c 'SQL Exception')" 0

# A client with an open query holds a shared lock on t1. This one speaks the protocol by hand.
exec 4<>/dev/tcp/127.0.0.1/1099
query='select n from t1'
printf '\0\0\0\x18\0\0\0\x01\0\0\0\x10SimpleDB/Blood 1\0\0\0\x18\0\0\0\x03\0\0\0\x10%s' "$query" >&4
printf '\0\0\0\x08\0\0\0\x05\0\0\0\x01' >&4
sleep 0.5
echo "delete from t1 where n = 1" | sql >blocked
expect "delete while a query holds the lock" "$(grep -c LockAbortException blocked)" 1
# When the client vanishes, the server releases its locks.
exec 4>&-
expect "delete after the client vanished" "$(echo "delete from t1 where n = 1" | sql | grep -c '1 records')" 1

# There is room for 200 connections.
for fd in $(seq 10 209); do eval "exec $fd<>/dev/tcp/127.0.0.1/1099"; done
expect "refused connections" "$(echo "select n from t1" | sql | grep -c 'too many connections')" 1
for fd in $(seq 10 209); do eval "exec $fd>&-"; done
sleep 0.5

# Nonsense closes the connection, and nothing else.
printf 'GET / HTTP/1.1\r\n\r\n' >/dev/tcp/127.0.0.1/1099
expect "insert after a malformed request" "$(echo "insert into t1(n, s) values(27, 'x')" | sql | grep -c '1 records')" 1

# Kill the server while clients write. Every acknowledged row must be there after the restart, and at
# most the one statement of each client that was not acknowledged.
for i in $(seq "$clients"); do
    for n in $(seq 100 1000); do echo "insert into t$i(n, s) values($n, 'crash')"; done | sql >"crash$i" &
    pids[i]=$!
done
sleep 1
kill -9 $server
wait "${pids[@]}" 2>/dev/null
start
expect "recovery message" "$(grep -c 'recovering existing database' server.out)" 1
for i in $(seq "$clients"); do
    acknowledged=$(grep -c '1 records processed' "crash$i")
    found=$(echo "select n from t$i where s = 'crash'" | sql | grep -cE '^(SQL> )? *[0-9]+$')
    if [ "$found" -ge "$acknowledged" ] && [ "$found" -le $((acknowledged + 1)) ]; then
        echo "ok      rows of client $i after the crash: $found of $acknowledged acknowledged"
    else
        echo "FAILED  rows of client $i after the crash: $found, but $acknowledged were acknowledged"; failed=1
    fi
done

echo
[ $failed -eq 0 ] && echo "all tests passed" || echo "some tests failed, see $work"
exit $failed
