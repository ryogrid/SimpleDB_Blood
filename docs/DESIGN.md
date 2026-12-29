# Design Doc: Porting SimpleDB from Java to Blood

| | |
|---|---|
| Source | [`ryogrid/SimpleDB_Orig_Java`](https://github.com/ryogrid/SimpleDB_Orig_Java) at `c91274f` (SimpleDB 3.4 by Edward Sciore) |
| Target | Blood `0.0.26`, Linux x86-64 |
| Status | Implemented. Reviewed by two agents before implementation (section 12), and updated afterwards where the code turned out different (section 13) |

## 1. Goals

1. Port the whole SimpleDB engine (`simpledb`) and its SimpleDB clients (`simpleclient`) to Blood.
2. Keep the original package and class structure: one Java package is one Blood namespace and folder, one Java class is one Blood file and type, and method names stay the same apart from casing. A reader of *Database Design and Implementation* should find every class where they expect it.
3. Keep the behaviour, including the on-disk format. A database directory written by the Java version must open in the Blood version and the other way round.
4. Prove it by running both versions on the same workload and comparing the output and the files.

### Non-goals

- New SQL features, better performance, or a fix for every weakness of the teaching code. Section 9 lists the weaknesses we keep on purpose.
- Java RMI wire compatibility. A Java client cannot talk to the Blood server (section 6).
- `derbyclient`. Its nine programs are clients of Apache Derby, not of SimpleDB, and use Derby's JDBC drivers. There is nothing in them to port to this engine.

## 2. What differs between the languages

| Java feature SimpleDB relies on | Blood 0.0.26 |
|---|---|
| Garbage-collected objects shared freely (`Transaction` is referenced by every scan, page and plan) | Single ownership checked at compile time, no garbage collector. Shared state needs `Shared<Mutex<T>>`, which is *linear*: it must be released exactly once on every path |
| Interfaces with dynamic dispatch (`Scan`, `Plan`, `Index`, ...) | Traits are static only, there are no trait objects. Closed `enum`s are the idiom |
| Unchecked exceptions | Typed failures in the signature: `fails { E }`, raised by `fail`, passed on by `?` |
| Mutable `static` fields | None |
| `synchronized`, `wait(ms)`, `notifyAll()` | `Mutex<T>` guarding a value, plus `WaitFlag` (one-shot) |
| Implicit I/O | I/O goes through services named in the signature: `needs { std.sys.Fs }` |
| `int` arithmetic wraps | `i32` arithmetic traps on overflow unless `wrapping_*` is used |
| `java.io.StreamTokenizer`, `java.sql`, RMI | No equivalents |

## 3. Layout

One package at the repository root. A workspace with two packages would mirror the two Java projects more literally, but Blood refuses a `main` with `needs` in a package that another one depends on, and SimpleDB has a `main` in nearly every package. `package.blood` pins the compiler and limits the host access the program may use:

```blood
Package {
    name: "simpledb"
    entry: "simpleclient.simple_ij.main"
    toolchain: "0.0.26"
    caps: [.Fs, .Stdio, .Net, .Scheduler, .Clock, .Env, .Random]
}
```

```text
package.blood
simpledb/{file,log,buffer,tx,tx/concurrency,tx/recovery,record,metadata,query,parse,plan,
          index,index/hash,index/btree,index/planner,index/query,materialize,multibuffer,opt,
          jdbc,jdbc/embedded,jdbc/network,server}/
simpleclient/{.,embedded,network}/
tests/            automated tests (`blood test`)
tools/            comparison against the Java original
```

- `simpledb/buffer/BufferMgr.java` becomes `simpledb/buffer/buffer_mgr.blood`, `namespace simpledb.buffer`, `struct BufferMgr`.
- Methods become companion functions: `BufferMgr.pin(bm, blk)`, called as `bm.pin(blk)`. A constructor becomes `T.new`. Overloaded constructors get names (`Constant.Int`, `Page.from_bytes`).
- Names change from `camelCase` to `snake_case`. `type` is spelled `field_type` in `Schema`.
- The Java `*Test` classes are small programs with a `main`, not unit tests. Each becomes a runnable program with the same name as its namespace, for example `blood run simpledb.tx.tx_test.main`. Blood treats files named `*_test.blood` as test-only, so the files are called `tx_test_main.blood`. All of them are ported: `FileTest`, `JavaFileTest`, `RandomAccessFileTest`, `LogTest`, `BufferTest`, `BufferFileTest`, `BufferMgrTest`, `TxTest`, `ConcurrencyTest`, `RecoveryTest`, `PrintLogFile`, `LayoutTest`, `RecordTest`, `TableScanTest`, `TableMgrTest`, `CatalogTest`, `MetadataMgrTest`, `ProductTest`, `ScanTest1`, `ScanTest2`, `LexerTest`, `ParserTest`, `ParserTestActions`, `PredParserTest`, `TokenizerTest`, `PlannerTest1`, `PlannerTest2`, `PlannerStudentTest`, `SingleTablePlanTest`, `MultiTablePlanTest`, `IndexRetrievalTest`, `IndexUpdateTest`, `IndexSelectTest` and `IndexJoinTest`.

### 3.1 File map

| Java package | Blood files |
|---|---|
| `file` | `block_id`, `page`, `file_mgr` |
| `log` | `log_mgr`, `log_iterator` |
| `buffer` | `buffer`, `buffer_mgr` |
| `tx` | `transaction`, `buffer_list`, `tx_statics` (new, section 4.4) |
| `tx.concurrency` | `lock_table`, `concurrency_mgr` |
| `tx.recovery` | `log_record`, `checkpoint_record`, `start_record`, `commit_record`, `rollback_record`, `set_int_record`, `set_string_record`, `recovery_mgr` |
| `record` | `schema`, `layout`, `rid`, `record_page`, `table_scan` |
| `metadata` | `table_mgr`, `view_mgr`, `stat_info`, `stat_mgr`, `index_info`, `index_mgr`, `metadata_mgr` |
| `query` | `constant`, `expression`, `term`, `predicate`, `scan`, `update_scan`, `select_scan`, `project_scan`, `product_scan` |
| `parse` | `lexer`, `parser`, `pred_parser`, `query_data`, `insert_data`, `delete_data`, `modify_data`, `create_table_data`, `create_view_data`, `create_index_data`, `stream_tokenizer` (new, section 5), `update_cmd` (new: the `Object` returned by `Parser.updateCmd`) |
| `plan` | `plan`, `table_plan`, `select_plan`, `project_plan`, `product_plan`, `optimized_product_plan`, `query_planner`, `update_planner`, `basic_query_planner`, `better_query_planner`, `basic_update_planner`, `planner` |
| `index`, `index.hash`, `index.btree` | `index`; `hash_index`; `bt_page`, `btree_dir`, `btree_leaf`, `btree_index`, `dir_entry` |
| `index.planner`, `index.query` | `index_select_plan`, `index_join_plan`, `index_update_planner`; `index_select_scan`, `index_join_scan` |
| `materialize` | `temp_table`, `materialize_plan`, `record_comparator`, `sort_plan`, `sort_scan`, `aggregation_fn`, `count_fn`, `max_fn`, `group_value`, `group_by_plan`, `group_by_scan`, `merge_join_plan`, `merge_join_scan` |
| `multibuffer` | `buffer_needs`, `chunk_scan`, `multibuffer_product_plan`, `multibuffer_product_scan` |
| `opt` | `table_planner`, `heuristic_query_planner` |
| `jdbc` | `driver`, `connection`, `statement`, `result_set`, `result_set_meta_data` (section 7) |
| `jdbc.embedded` | `embedded_driver`, `embedded_connection`, `embedded_statement`, `embedded_result_set`, `embedded_meta_data` |
| `jdbc.network` | `network_*` (client), `remote_*_impl` (server), `protocol` (new, replaces the `Remote*` interfaces) |
| `server` | `simple_db`, `start_server` |
| `simpleclient` | `simple_ij`, `student_major_no_jdbc`, and the four programs in `embedded` and `network` |

New files outside the original structure: `simpledb/error.blood` (section 4.3), `simpledb/system.blood` (the services the engine needs, and `System.out`), `simpledb/condition.blood` (section 4.5) and `simpledb/java_compat.blood` (section 4.6).

## 4. Core decisions

### 4.1 Object references: handles, owners and explicit `mut` parameters

Java SimpleDB is a graph of shared mutable objects. We sort its references into three kinds.

**a) Engine singletons become handles.** `FileMgr`, `LogMgr`, `BufferMgr`, `LockTable` and `StatMgr` are used by many threads. Each becomes a small `linear struct` holding its immutable settings and a `Shared<Mutex<State>>`. `fm.share()` is the counterpart of copying a Java reference and `fm.close()` of dropping one. Because the type is linear, a forgotten `close` is a compile error.

```blood
pub linear struct FileMgr {
    priv db_directory: str
    priv blocksize: BlockSize
    priv is_new: bool
    priv open_files: Shared<Mutex<Vec<OpenFile>>>
}
```

The mutex takes the place of `synchronized`. Lock order is `BufferMgr`, then `LogMgr`, then `FileMgr`, as in Java. `LockTable` never calls out while locked. `StatMgr` differs from Java here: Java scans tables while holding the `StatMgr` monitor, so one lock wait stalls every planner. The port decides under the mutex, scans without it, and stores the result under it again. Two threads may then compute the same statistics twice. The call counter and the refresh after 100 calls stay exact, because they decide which plan is chosen.

A Java `Buffer` reference is a pointer into the pool. In Blood the pool lives inside the `BufferMgr` mutex and a buffer is identified by its index. `pin` returns the index, `BufferList` stores it, and `BufferMgr` has one function per access (`get_int`, `set_int`, `block`, ...) that takes the mutex for that access. `Transaction.set_int` keeps the Java order: X lock, log the old value, change the page, mark it modified with the log sequence number.

A linear value cannot be captured by a `fork`. A handle that goes to another task travels through a `Channel`, or is shared from a `Mutex` inside the task.

**b) The transaction is passed, not stored.** In Java every scan, record page, index and plan stores `tx`. In Blood these types do not store it. Every operation that touches pages takes `mut tx: Transaction`:

```blood
while s.next(mut tx)? { ... s.get_string(mut tx, "sname")? ... }
s.close(mut tx)?
```

This is the largest visible change, and it is mechanical: the parameter appears wherever Java dereferences `this.tx`. The alternative, `Shared<Mutex<Transaction>>` inside each scan, would make every scan, plan and page linear, and a `Mutex` traps on re-entry, which nested scans do constantly.

The same rule applies to other back-references to a mutable owner: `EmbeddedStatement` and `EmbeddedResultSet` take `mut conn`, `BufferList` and `RecoveryMgr` take the transaction's own handles, and `Planner`, `IndexMgr` and `ViewMgr` take the metadata objects they need.

**c) Everything else is a plain value.** `Layout`, `Schema`, `Predicate`, `Plan` and similar types are immutable after construction. They are owned, and cloned where Java shares a reference.

### 4.2 Interfaces become enums

`Scan`/`UpdateScan`, `Plan`, `Index`, `LogRecord`, `AggregationFn`, `QueryPlanner` and `UpdatePlanner` become closed enums whose variants box the implementing types:

```blood
pub enum Scan { Table(Box<TableScan>), Select(Box<SelectScan>), Project(Box<ProjectScan>), ... }
```

The enum's functions only dispatch. Each implementation stays in its own file, as in Java. `UpdateScan` is a subset of `Scan` in Java and callers downcast to it. Here its operations are functions on `Scan` that fail for a scan that is not updatable, which is where Java throws `ClassCastException`.

Blood cannot mutate an enum payload in place through `match`, so dispatch for the few operations that change the scan (`before_first`, `next`, `insert`, `move_to_rid`) moves the box out and puts it back in a `defer`. The compiler refuses a path that forgets to put it back.

Scans are not linear, so the compiler does not notice a forgotten `close`. As in Java, the end of the transaction releases whatever is still pinned.

### 4.3 Exceptions

One failure type, `simpledb.DbError`, with a variant for each exception class SimpleDB declares and one for the rest:

| Java | Blood |
|---|---|
| `BufferAbortException` | `.BufferAbort` |
| `LockAbortException` | `.LockAbort` |
| `BadSyntaxException` | `.BadSyntax` |
| `RuntimeException(msg)`, `NullPointerException`, `ArithmeticException`, `ClassCastException`, `IndexOutOfBoundsException`, ... | `.Runtime(message)`, where the message starts with the Java class name |
| `SQLException` | `.Sql(message)` |

`SimpleIJ` prints `cause.toString()`, for example `SQL Exception: simpledb.parse.BadSyntaxException`, so `DbError.to_text` reproduces the class names. Only the JVM's own detail text for null pointers is not reproduced.

A trap in Blood ends the process, and with it the server and every other client, while a Java `RuntimeException` is caught by the JDBC layer, which rolls back. So every condition that user input can reach (unknown field, value list too short, string where an integer is expected, value beyond the page) must be a `fail`, never an unchecked index or conversion.

### 4.4 Static state

`Transaction.nextTxNum`, `ConcurrencyMgr.locktbl` and `TempTable.nextTableNum` are JVM-wide statics. They move into `TxStatics`, a handle that `SimpleDB` owns and passes to each new `Transaction`. With one database per process the behaviour is identical. The four static fields of `MetadataMgr` become ordinary fields.

One difference remains: `EmbeddedDriver.connect` creates a new `SimpleDB` each time, and in Java two of them on the same directory in one JVM still share the static lock table. Without it they would corrupt each other, as two JVMs do in the original. So `SimpleDB` takes an advisory exclusive lock on `simpledb.log` while it is open, and a second open of the same directory fails with a clear message, whether it comes from this process or another.

### 4.5 `wait` / `notifyAll`

`BufferMgr.pin` and `LockTable` wait up to 10 seconds for a change. Blood's `WaitFlag` can be set only once, so `simpledb/condition.blood` provides a `Condition` that lives inside the mutex-guarded state: a waiter takes a share of the current flag while holding the mutex, releases the mutex and waits; `notify_all` swaps in a fresh flag and sets the old one. A notification between the release and the wait is not lost, because the flag stays set. The waiter then re-checks its condition, and checks once more after a time-out before it gives up.

Two differences from Java. The limit is a real 10-second deadline: Java restarts `wait(10000)` after every wake-up and tests `> 10000`, so it gives up after 10 to 20 seconds. And `unlock` notifies whenever a lock count drops: Java notifies only when it reaches zero, so a transaction waiting to upgrade its shared lock sleeps the full 10 seconds after the last other reader has left.

Time comes from `std.sys.Clock`, so time-outs can be tested in virtual time.

### 4.6 Java arithmetic, hashing and map order

`java_compat.blood` holds what the engine silently takes from the Java platform.

- SimpleDB's `int` is `i32` everywhere, because it is also the on-disk type. Page offsets are checked before they are converted to `u64`, because a negative value would trap.
- Cost estimates and layout arithmetic use wrapping operations. Both are reachable from user input: `varchar(2147483647)` overflows a slot size.
- Integer division by zero becomes `.Runtime`. `Integer.MIN_VALUE / -1` wraps. Costs computed in `double` (`MaterializePlan`, `BTreeIndex.searchCost`) never fail: the conversion back saturates and maps NaN to 0, as in Java.
- `String.hashCode` and `String.compareTo` work on UTF-16 units.
- `HashMap` iteration order is visible: `TablePlanner` uses the first applicable index from `indexes.keySet()`. `IndexMgr.get_index_info` therefore returns its entries in the order a Java `HashMap` would.

### 4.7 Services

Functions that reach the disk need `std.sys.Fs`. `commit` and `rollback` also need `std.sys.Stdio`, because SimpleDB prints `transaction N committed`, and so do the planners (`index on X used`). Waiting needs `std.sys.Clock`. The cost functions of `Plan` take the transaction as well, because some of them read the block size or the number of free buffers. Using services makes the whole engine testable on `std.sys.MemFs`.

### 4.8 Transaction lifetime

`commit(mut tx)` and `rollback(mut tx)` do what they do in Java and leave the object usable for the final step. Two functions end its life:

- `Transaction.close(move tx)` releases the handles, and rolls back first if the transaction is still active. With `defer`, a program that fails half-way rolls back instead of leaking its locks.
- `Transaction.abandon(move tx)` releases the handles and nothing else. `RecoveryTest` needs this: it leaves a transaction unfinished on purpose to simulate a crash. `CatalogTest`, `SingleTablePlanTest` and `MultiTablePlanTest` never finish theirs either.

Undo has to pin blocks. In Java it does so while the failed transaction still holds all its pins, so a transaction that failed for lack of buffers cannot be rolled back, and keeps its locks for ever. The port releases the pins first and keeps the locks until the undo is complete. If undo still fails, no rollback record is written, so that the next recovery finishes the job, and the pins, locks and handles are released.

## 5. Lexer

`Lexer` depends on `java.io.StreamTokenizer`, whose rules leak into SimpleDB's SQL: `-` starts a number and may occur inside a word (`a-b` is one identifier), `1.9` is read as the integer 1, `/` starts a comment, `"` also quotes, and backslash escapes work in strings. `stream_tokenizer.blood` ports the state machine for the configuration SimpleDB uses, so both versions accept the same statements. It also covers unterminated strings (accepted), saturating number constants, octal escapes, and letters above U+00A0 as word characters.

The parser's list and predicate rules are loops instead of recursion, and views may nest at most 50 deep, because a stack overflow would end the server. In Java, a view that selects from itself does exactly that to its client.

## 6. Network layer

RMI has no counterpart, so `jdbc.network` keeps its classes but replaces the transport. The client opens one TCP connection to port 1099. Requests and replies are frames: a 4-byte big-endian length and a body holding an operation code and its arguments. Integers are encoded as in `Page`. Strings are UTF-8, because RMI carries full Unicode; the reduction to ASCII happens only when a page is written.

- The methods of the five `Remote*` interfaces become the operation codes in `protocol.blood`. Creating and closing a statement needs no operation, because statements have no state on the server, and the metadata of a result set travels in one piece.
- `NetworkConnection`, `NetworkStatement`, `NetworkResultSet` and `NetworkMetaData` are the client stubs. `Remote*Impl` are the server objects. The server keeps result sets in a table per connection and identifies them by number, as RMI does with object identifiers. In Java the `Remote*Impl` classes repeat the `Embedded*` classes; here they use them.
- `StartServer` accepts connections and serves each in its own task, so clients run concurrently, as under RMI. The accepted socket and a `SimpleDB` handle go to the task through a channel. Blood's thread pool has a limit (254 on the development machine) beyond which new tasks would wait silently, so the server refuses connections above 200.
- If a client disappears, the server rolls back its transaction. Under RMI its locks would stay held.
- A frame has a maximum size, and a malformed one closes the connection.
- The server listens on `localhost` by default, and on another address when given one. SimpleDB has no authentication, so exposing it should be a choice.

## 7. JDBC layer

There is no `java.sql` to implement. `simpledb.jdbc` defines the five types the clients use (`Driver`, `Connection`, `Statement`, `ResultSet`, `ResultSetMetaData`) as enums over the embedded and network implementations. They replace the `*Adapter` classes, whose only job is to throw "operation not implemented" for the rest of the JDBC interface. Java's try-with-resources becomes `Connection.close_after`, which closes the connection and then reports the first failure.

`Connection` is linear, because the embedded variant owns a transaction and a database handle. `Statement` and `ResultSet` are plain values, and their functions take `mut conn`.

As in Java, `executeUpdate`, `ResultSet.close` and `Connection.close` commit, and a failure in `executeQuery`, `executeUpdate`, `next`, `getInt` or `getString` rolls back. `ResultSetMetaData` failures do not.

A `ResultSet` remembers the number of the transaction it was opened in. If that transaction has ended, using the result set fails and closing it does nothing. In Java the first use takes a lock that nobody releases, throws a `NullPointerException`, and rolls back the connection's current, unrelated transaction.

## 8. On-disk format

Unchanged: 400-byte blocks, big-endian 32-bit integers, strings as a length and US-ASCII bytes (non-ASCII characters become `?`), log records growing from the end of the block, `java.sql.Types` codes in `fldcat`, the same file names. The static hash index names its bucket files from `hashCode() % 100`, so `Constant.hash_code` reproduces Java's `String.hashCode` and `Integer.hashCode`, including negative buckets such as `idx-5`.

Java opens files in `rws` mode, which forces data and metadata to disk on every write. The port calls `Fs.sync(fd, .Stable)` after each write.

## 9. Behaviour kept, and behaviour changed

The rule: where Java returns a result, the port returns the same one, even if it is questionable. Where Java crashes, hangs, or can never work, the port fails cleanly or works.

### 9.1 Kept

- Reading a block past the end of a file leaves the page as it was, so it shows the buffer's previous contents. For the same reason the buffer replacement policy (first unpinned buffer) and the stale bytes in new log blocks are unchanged.
- A string longer than its `varchar(n)` is not rejected and overwrites the fields after it.
- `insert` leaves fields that are not listed at whatever the slot held before, and ignores surplus values. Text after a complete statement is ignored, so `where a=1 or a=2` means `where a=1`.
- Comparing an integer with a string is false, not an error. Duplicate table names are accepted.
- A view definition loses the quotes around string constants, so a view with one does not work.
- A product whose left input is empty returns the rows of the right input. Sorting or grouping an empty input fails.
- Using an unknown table fails, but leaves an empty file with its name behind.
- Tables whose name starts with `temp` are deleted at the next start.
- `BTreeIndex` and `BTPage.split` leave pages pinned until the transaction ends. With 8 buffers, a transaction can insert only a limited number of B-tree entries.
- `BasicUpdatePlanner` does not maintain indexes. `IndexUpdatePlanner` does, but only for rows changed after the index was created, and only for fields listed in the `insert`.
- `HeuristicQueryPlanner` does not expand views.
- Statistics are refreshed every 100 calls, so a new table counts as empty for a while. Chunk sizes depend on the number of free buffers at open, which decides the row order of multibuffer products.
- Sorting takes the second run on ties, so it is not stable.

### 9.2 Changed

| Java | Port |
|---|---|
| `MergeJoinScan` throws a `NullPointerException` on its first row, and `SortScan.restorePosition` forgets which run was current | Both corrected, checked against a nested-loop join |
| A record longer than a block makes `insert` append blocks for ever. A slot size of 0 loops for ever. An overflowing `varchar` length makes the database impossible to open again | `create table` rejects a slot size that is not between 1 and the block size, and formatting a page checks it again |
| `HeuristicQueryPlanner` keeps its table list in a field shared by all connections, and a failed query leaves entries for the next one | The list is local to `create_plan` |
| Recovery can recreate `tempN.tbl` files that a later sort then reuses with their old rows | `TempTable` skips a name whose file is not empty |
| `LogMgr.flush`, `FileMgr.length` and the position of a shared page buffer are used by several threads without synchronization | Covered by the mutexes |
| Assigning an integer to a string field writes a log record and then throws a `NullPointerException` | Fails before the log record, with the same exception name |
| Faults in crash recovery and in the B-tree that the checks of section 15 found | Corrected, see section 9.3 |
| Lock and buffer waits, rollback without free buffers, stale result sets, vanished network clients, self-referential views, two opens of one directory | Sections 4.4, 4.5, 4.8, 5, 6 and 7 |

The original selects planners and the index type by commented-out lines. The port has an `Options` value for `SimpleDB.with_options` with the same defaults (`Basic` planners, hash index), so the heuristic planner, the index planner and the B-tree can be used and tested without editing source. The three-argument constructor `SimpleDB(dirname, blocksize, buffsize)` creates no metadata manager or planner; it becomes `SimpleDB.new_basic`, and asking for them fails.

A cost estimate or a page access is never bounds-checked more strictly than in Java.

### 9.3 Faults of the original that verification found

The port had inherited all of these. Each was reproduced with the original Java classes, then corrected in the port, and each has a test that fails without the correction. The format of the files is unchanged.

| Fault in Java | Correction |
|---|---|
| `LogMgr`: a crash after a block was added to the log and before its boundary was written. The next start reads an empty record and fails with an `IndexOutOfBoundsException`, so the database cannot be opened | A last block that is all zeros is started when the log is opened |
| `LogMgr.append`: a record that needs the whole block overwrites its own length with the boundary, and the database cannot be opened after a crash. A larger one fails, but only after adding a block, and two such failures in one transaction make the rollback fail and the database impossible to open. Plain SQL is enough: in a table `t`, an `update` of a `varchar` value with 367 or more characters | A record that does not fit in an empty block fails before anything changes. The limit is exact, so a record whose length happens to survive the overlap, one with 392 bytes for example, also fails |
| `SimpleDB`: a crash during the very first start. The directory exists, so the next start expects a catalog that is not there, and fails for ever | The catalog is created again if recovery has left none |
| `BTreeIndex`: the transaction that created the index files did not commit. The files stay, but their first blocks may never have been formatted, and a search then never ends | Opening an index whose root has no entry formats the root and an empty first leaf. A leaf with records keeps them |
| `BTreeDir.findChildBlock`: compares the key with the slot after the last record, which holds the remains of older ones. The search can go to the wrong child, or in a circle. Seen with very small blocks only | The slot is compared only if it holds a record |
| `BTreeLeaf.tryOverflow`: an overflow block without records returns a record that was deleted | An empty overflow block is skipped |
| `BTreeLeaf.delete`: when the leaf's last record of a key with overflow blocks is deleted, those blocks no longer belong to the leaf's first key, and all their records are lost for the index. 40 equal keys and some deletions are enough with the default block size | One record moves from the overflow blocks into the leaf |

## 10. Testing

1. **Unit tests** (`blood test`) for each layer on an in-memory file system.
2. **The original `*Test` programs**, run in Java and Blood from the same starting state with the outputs compared. Programs that use `Math.random()` are compared by structure.
3. **SQL comparison.** The same script through `SimpleIJ` in both versions, including statements that fail.
4. **File compatibility.** A database created by Java, read and changed by Blood, then read by Java again, and the reverse. After the same workload the table files are compared byte by byte.
5. **Planner and operator tests** with the heuristic and index planners, B-tree, sort, group-by and multibuffer product, checked against the Java classes. Merge join is checked against a nested-loop join, because the Java class cannot run.
6. **Concurrency**: `ConcurrencyTest`, lock and buffer time-outs, several network clients at once, and recovery after `kill -9`.
7. **Model checking, crash tests and exhaustive index tests**, see section 15.

## 11. Risks

- Blood is pre-alpha. We pin `0.0.26` in `package.blood`. If the compiler blocks a construct, we choose another shape and record it here.
- Explicit `mut tx` is noisy. We accept it, because it shows which calls touch pages.
- Unnoticed differences from Java. The comparison tests in section 10 are the control.

## 12. Review record

Two agents reviewed the draft before any engine code was written. One compared it with the Java source and ran the Java classes. The other tested its language claims with small Blood programs. They returned 28 and 19 numbered items. The changes that came out of it:

| Finding | Result |
|---|---|
| The draft did not say what a `Buffer` reference becomes | 4.1: pool index, one `BufferMgr` function per access |
| Linear handles and sockets cannot be captured by `fork`; clients beyond the thread limit hang silently | 4.1, 6: hand-off through a channel, limit of 200 connections |
| The wait loop could time out although its condition had become true; Java's limit is not 10 seconds | 4.5: last check, real deadline, notify on every unlock |
| `MergeJoinScan` cannot run in Java | 9.2, 10: corrected, tested against a nested-loop join |
| `HashMap` order decides which index is used | 4.6: order reproduced |
| Overflow and endless loops are reachable through `varchar(n)` | 4.6, 9.2 |
| Floating-point costs never fail in Java | 4.6 |
| Rollback itself can fail for lack of buffers | 4.8 |
| Self-referential views and long lists overflow the stack | 5 |
| Failure texts are visible in `SimpleIJ` | 4.3 |
| `HeuristicQueryPlanner` is shared mutable state | 9.2 |
| Two databases on one directory lose mutual locking without the static lock table | 4.4: advisory file lock |
| ASCII strings on the wire would lose data that RMI carries | 6: UTF-8 |
| `StatMgr` does call out while locked in Java | 4.1 |
| The stale result set was described wrongly | 7 |
| Section 9 was incomplete, and did not separate kept from changed behaviour | 9.1, 9.2 |
| `Connection` has to be linear; time must come from `Clock`; missing programs in the file map | 7, 4.5, 3 |

## 13. After the implementation

What the implementation changed in this document, and what the tests found.

- `BasicQueryPlanner` and `BetterQueryPlanner` share the code for their common steps, which Java repeats. It is in `query_planner.blood`, together with the limit on nested views.
- Planners have no fields. `create_plan` and the `execute_*` functions take the `MetadataMgr`, so `QueryPlanner` and `UpdatePlanner` are plain enums and serve as options.
- `SortScan` keeps its one or two runs in a list, because an optional scan cannot be changed in place.
- Statements between `connect` and `close` in the client programs are in a function of their own, `run`, so that the connection is closed when one of them fails.
- `tools/compare_java.sh` runs 42 programs and SQL scripts in both versions. The outputs are the same, and so are all files of the 15 databases that hold no random data. The one difference it found is the log record in section 9.2.
- `tools/java/Operators.java` is new code against the original classes. It runs the planners, the B-tree and the operators that no program of the original uses.
- A name longer than 16 characters damages Java's catalog for good, because it overwrites the next field and the log cannot restore that. The port keeps this, byte for byte.

## 14. Refinement types and contracts

Blood checks every array access, every integer operation that could overflow, and every division, unless the compiler can prove that the check is not needed. Refinement types (`type T = u32 where ...`) and contracts (`requires`, `ensures`) state what the code already relies on, so that the compiler can prove more.

What we learned about Blood 0.0.26, because it decides which of the two to use:

- **Contracts reach the prover.** In the body of a function, its `requires` counts as a fact, and one test on entry replaces several inside. A caller does not learn from an `ensures`.
- **Refinement types do not.** The predicate is tested where a value gets the type, or is proved there for constants and guarded values, but it does not remove any later bounds or overflow check. They still pay off in two ways: a `match` on such a value needs no branch for impossible cases, and a function that takes the type need not look again.
- A broken contract stops the whole process. So a contract may state only what the program itself guarantees. Everything that comes from SQL text, the network or a file is tested first, and fails with the exception that Java throws.

| Where | What is stated |
|---|---|
| `file` | `BlockSize` is at least 1. `load_int` requires four bytes at its position, and turns four bounds checks into one test |
| `buffer` | `unpin` requires a pin. The functions that change the pool require a valid buffer index |
| `tx.concurrency` | `LockValue` is -1 or more. `with_shared`, `with_exclusive` and `without_one` are the rules of the lock table, with their preconditions |
| `tx.recovery` | `RecordType` is at most 5, so `match` covers every log record. `recovery_step` is the decision that recovery takes for a record |
| `record` | `slot_count` promises the number of slots that fit in a block. A page computes it once |
| `multibuffer` | `chunk_end` stays within the file. The buffer estimates always return at least one buffer |
| `parse` | The scanning functions require that they start inside the text |
| `jdbc.network` | `FrameLength` limits a message to one megabyte |

The effect, before and after. The first two rows come from the compiler, the others are counts of executed instructions (`valgrind --tool=callgrind`), which do not vary between runs as times do.

| | Before | After |
|---|---|---|
| Checks in the engine that are proved away / that remain (`blood profile SYMBOL --prove`) | 130 / 78 | 177 / 39 |
| Calls that stop the process, in the machine code of `tools.operators` | 246 | 216 |
| Tokenizing one query | 17,651 | 12,993 |
| Storing 100 integers in a page | 486 | 98 |
| Reading 100 integers from a page | 1,856 | 1,856 |
| Storing a string in a page | 666 | 288 |
| Reading a string from a page | 4,642 | 256 |
| Encoding one network message | 699 | 660 |
| All of `tools.operators` | 1,816 million | 1,732 million |

Not all of this is due to contracts. Reading and storing strings became faster mainly because ASCII text is now copied in one piece. Reading integers did not change, since LLVM had already removed those checks. Over a whole workload the gain is about 5 %, because most of the time goes into cloning values, locking and file access. Most checks that remain are counters that are incremented under a mutex, where a proof would need a limit that Java does not have either.

## 15. Model checking and exhaustive tests

`tests/model/` uses `verify`, the model checker of the Blood project. It visits every reachable state of a small model, so within the limits given here a passed test is a proof and not a sample.

| Model | Proved | Limits | States |
|---|---|---|---|
| `lock_model` | A lock's value always says who holds it. Every history is conflict serializable and strict. A wait without a deadlock always ends by itself. With time-outs every transaction ends | 2 transactions with 3 accesses, 3 transactions with 2, on 2 blocks | 296,327 and 953,312 |
| `wait_model` | No wake-up is lost: a writer and its readers all get the lock without a time-out | 1 writer, up to 3 readers | 334 |
| `buffer_model` | No block is in two buffers. The count of free buffers is right. A pinned buffer keeps its block. No change is lost. The log record is on disk before the page (write-ahead logging) | 2 buffers, 3 blocks, 2 transactions, 4 changes | 103,600 |
| `recovery_model` | After a crash at any moment, also during recovery, every block has the value of the last committed transaction. A commit is reported only when it is on disk. Rollback restores the old values | 2 transactions, 2 blocks; 2 writes each with 1 crash, 1 write each with 2 crashes | 413,724 and 67,367 |

A model can be wrong, or prove something empty. Three things guard against that:

- **The models call the real code** for the decisions that matter: `LockValue.with_shared`, `with_exclusive`, `without_one`, and `recovery_step`.
- **Planted faults.** Each model has variants with a deliberate mistake, 24 in all, such as writing a page before its log record or releasing locks early. The checker has to find every one. One of the variants is Java's `LockTable.unlock`, which wakes waiting threads only when the last lock on a block goes: a transaction that waits to upgrade its own shared lock then sleeps until its time-out.
- **Comparison with the implementation.** The real `LockTable` is taken through every state of its model (121 states, 660 refused requests), and the real `BufferMgr` and `LogMgr` through every transition of theirs (30,683, and 2,376 refusals). Both have to do the same.

Two more tests look at the real engine instead of a model:

- `tests/crash_test.blood` runs on Blood's simulated disk. It stops the engine at every single write and sync of a workload, as a killed process and as a power loss, opens the database again and compares: 432 single crashes and 3,080 with a second crash during recovery, both at the level of transactions, then SQL statements with a hash index (144 points), with a B-tree index (143), with a B-tree whose leaves split and overflow (349), and the first start of a database (117).
- `tests/index_test.blood` compares both kinds of index with plain lists, for every sequence of up to 7 operations, with blocks that hold only a few records.

What they do not show:

- SimpleDB relies on a disk that writes a block completely or not at all. A test keeps this visible: with torn blocks, recovery goes wrong.
- SimpleDB, in Java and here, never syncs the directory. After a power loss, a file that was just created can be missing.
- If the disk fails during a rollback, the locks are released without a rollback record, as in Java. The model assumes that a rollback succeeds.
- The models are small. Faults that need more transactions, blocks or steps than the table says are out of their reach.

An independent review of the contracts, models and corrections had 11 findings. Two were faults in the corrections themselves: the first version of the log correction could hide a damaged record, and the first version of the B-tree correction could drop records from a leaf. Both have a test now.
