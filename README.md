# SimpleDB in Blood

A port of [SimpleDB](https://github.com/ryogrid/SimpleDB_Orig_Java) 3.4, the teaching RDBMS by Edward Sciore from *Database Design and Implementation*, from Java to [Blood](https://blood-lang.org/).

It is the whole engine: files, log, buffer pool, transactions with locking and recovery, records, catalog, SQL parser, planners, hash and B-tree indexes, sorting, grouping and joins, the embedded and the network client interface, a server, and the client programs. Packages and classes are where they are in Java, so `simpledb/buffer/BufferMgr.java` is `simpledb/buffer/buffer_mgr.blood`.

Databases are compatible in both directions: Java can open a database that this version wrote, and the other way round.

[docs/DESIGN.md](docs/DESIGN.md) explains how the Java constructs were mapped, and every difference in behaviour.

## Requirements

- Linux on x86-64 with glibc 2.27 or later, and a CPU with AVX2 (Intel Haswell, AMD Zen, or newer). This is the only platform the port was tested on. Blood also supports Linux on arm64 and macOS on Apple Silicon.
- Clang 16 or later, which Blood uses to generate code. On Ubuntu 24.04: `sudo apt install clang`.
- Blood **0.0.26**. The language is young and changes between releases, so `package.blood` pins this version.

## Install Blood

With the official installer, which checks the SHA-256 of what it downloads and installs into `~/.blood`:

```sh
curl -fsSL https://blood-lang.org/install.sh | sh -s -- --version 0.0.26
export PATH="$HOME/.blood/bin:$PATH"
blood --version    # blood 0.0.26 (...)
```

Or by hand, from the release on GitHub:

```sh
base=https://github.com/anomalyco/blood/releases/download/v0.0.26
curl -fsSLO $base/blood-0.0.26-linux-x86_64.tar.gz
curl -fsSLO $base/SHA256SUMS.txt
sha256sum --check --ignore-missing SHA256SUMS.txt
mkdir -p ~/.local/blood
tar xzf blood-0.0.26-linux-x86_64.tar.gz -C ~/.local/blood
export PATH="$HOME/.local/blood:$PATH"
```

## Build

```sh
git clone https://github.com/ryogrid/SimpleDB_Blood.git
cd SimpleDB_Blood
blood check                                                # type and ownership check only
tools/build.sh simpleclient.simple_ij simpledb.server.start_server
```

`tools/build.sh` puts executables into `build/`, named after their namespace. Without arguments it builds all 46 programs, which takes one to two minutes. It is a thin wrapper around the compiler, which you can also call yourself:

```sh
blood build simpleclient.simple_ij.main -o build/simpleclient.simple_ij
```

## Run

A database is a directory below the current one. It is created when it does not exist.

### The SQL interpreter

```console
$ build/simpleclient.simple_ij
Connect> 
jdbc:simpledb:studentdb
creating new database
transaction 1 committed

SQL> create table student(sid int, sname varchar(10), majorid int)
transaction 2 committed
0 records processed

SQL> insert into student(sid, sname, majorid) values(1, 'joe', 10)
transaction 3 committed
1 records processed

SQL> select sid, sname from student where majorid = 10
    sid      sname
------------------
      1        joe
transaction 4 committed

SQL> exit
transaction 5 committed
```

`blood run` does the same without a separate build step, because the interpreter is the entry point of the package. Every statement goes on one line. The URL decides how to connect:

| URL | Connects to |
|---|---|
| `jdbc:simpledb:studentdb` | the database `studentdb` in this process |
| `jdbc:simpledb://localhost` | a server |

SimpleDB understands this subset of SQL:

```sql
create table T(A int, B varchar(9))
create view V as select B from T where A = 1
create index I on T(A)
insert into T(A, B) values(1, 'one')
update T set B = 'uno' where A = 1
delete from T where A = 1
select B, D from T, U where A = C and D = 'x'
```

### Server and clients

```sh
build/simpledb.server.start_server studentdb          # terminal 1; prints "database server ready"

tools/build.sh simpleclient.network.create_student_db simpleclient.network.student_major
build/simpleclient.network.create_student_db          # terminal 2
build/simpleclient.network.student_major
```

The server listens on port 1099 of 127.0.0.1. A second argument selects another address, for example `0.0.0.0`. There is no authentication and no encryption, so do this only in a network you trust. Stop it with Ctrl+C: like the original it has no shutdown command, and the next start recovers the database.

Java clients cannot connect to this server, and these clients cannot connect to a Java server, because Blood has no Java RMI. The port has its own small protocol, described in `simpledb/jdbc/network/protocol.blood`.

The client programs are `create_student_db`, `student_major`, `find_majors` and `change_major`, each in `simpleclient.embedded` and `simpleclient.network`, and `simpleclient.student_major_no_jdbc`.

### Other planners and indexes

The original selects its planners and the kind of index by commented-out lines. Here they are options, with the same defaults:

```blood
let options = simpledb.server.Options { query_planner: .Heuristic, update_planner: .Index, index_kind: .BTree, buffer_size: 20 }
let db = simpledb.server.SimpleDB.with_options("studentdb", options)?
```

As in the original, the default update planner does not maintain indexes, and an index contains only rows that were changed after its creation. The programs above use the defaults.

## Test

```sh
blood test                   # all tests below tests/, about a minute
tools/build.sh && tools/server_test.sh      # concurrent clients, vanished clients, kill -9 and recovery
```

`blood test` needs no real disk and no real time. The first run downloads `verify`, Blood's model checker, from GitHub, in the version that `package.lock` records. The programs themselves have no dependencies.

| Tests | What they check | Run only these |
|---|---|---|
| `tests/model/` | Model checking: serializable and strict transactions, no lost wake-ups, write-ahead logging, and recovery after a crash at any moment. Each model also has to catch planted mistakes | `blood test -k tests.model` |
| `tests/crash_test.blood` | The real engine, stopped at every single write to a simulated disk and started again | `blood test -k tests.crash` |
| `tests/index_test.blood` | Both kinds of index, for every short sequence of operations | `blood test -k tests.index` |
| the others | Unit tests | |

[Section 15 of the design document](docs/DESIGN.md#15-model-checking-and-exhaustive-tests) says what exactly is proved, and within which limits.

The code states its assumptions as refinement types and contracts, which the compiler uses to leave out run-time checks. To see which checks of a function are proved, and to measure:

```sh
blood profile simpledb.file.load_int --prove
blood bench                  # the functions in tests/speed_bench.blood
```

### On GitHub

The workflow [CI](.github/workflows/ci.yml) runs all of this and the comparison with the original below. It starts only by hand: on the **Actions** tab, choose **CI**, then **Run workflow**. With the GitHub CLI: `gh workflow run ci.yml`.

### The programs of the original

The `*Test` classes of the original are small programs. They are all here and run like any other, for example `blood run simpledb.tx.tx_test.main` for `TxTest`. Their files are called `*_test_main.blood`, because Blood reserves the ending `_test.blood` for unit tests.

### Comparison with the original

To compare the port with the original (needs a JDK; tested with version 21):

```sh
git clone https://github.com/ryogrid/SimpleDB_Orig_Java.git ../SimpleDB_Orig_Java
javac -d /tmp/simpledb-classes $(find ../SimpleDB_Orig_Java/simpledb/src ../SimpleDB_Orig_Java/simpleclient/src -name '*.java' ! -name module-info.java)
tools/build.sh
tools/compare_java.sh /tmp/simpledb-classes
```

This runs 42 programs and SQL scripts in both versions, and compares the output and every database file byte by byte.

## Layout

| Path | Contents |
|---|---|
| `simpledb/` | the engine, one folder for each Java package |
| `simpleclient/` | the SQL interpreter and the client programs |
| `tests/` | unit tests, crash tests and benchmarks |
| `tests/model/` | the models for the model checker |
| `tools/` | build script, server test, and the comparison with Java |
| `docs/DESIGN.md` | the porting plan, its review, the differences from Java, and what is verified |
| `.github/workflows/` | the CI workflow |

The nine programs in the original's `derbyclient` are clients of Apache Derby, not of SimpleDB. They are not ported.

## Limits

The port keeps the limits of the original, which is a teaching system. The ones you will meet first:

- Names of tables and fields may have 16 characters, and view definitions 100. Longer ones damage the catalog.
- A string that is longer than its `varchar(n)` overwrites the next field.
- Strings are stored in ASCII. Other characters become `?`.
- A record must fit into a 400-byte block. The port rejects a table for which this is impossible; the original hangs.
- There are 8 buffers, and a lock or buffer request gives up after 10 seconds.
- A string of more than about 360 characters can be inserted but not updated, because the old value has to fit in a block of the log.
- Only one process can have a database open. A second one gets an error message.

## License

The original source files name Edward Sciore as their author, and their repository contains no licence. This port adds none either.
