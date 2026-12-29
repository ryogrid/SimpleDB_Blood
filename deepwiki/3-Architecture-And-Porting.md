# アーキテクチャと移植設計

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/condition.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/condition.blood)
- [`simpledb/error.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/error.blood)
- [`simpledb/java_compat.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/java_compat.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`simpledb/system.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/system.blood)
- [`simpledb/server/start_server.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/start_server.blood)
- [`simpledb/jdbc/embedded/embedded_driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_driver.blood)
- [`simpledb/jdbc/embedded/embedded_connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_connection.blood)
- [`simpledb/jdbc/embedded/embedded_statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_statement.blood)
- [`simpledb/plan/planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/planner.blood)
- [`simpledb/plan/basic_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/basic_update_planner.blood)
- [`simpledb/query/scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/scan.blood)
- [`simpledb/tx/transaction.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/transaction.blood)
- [`simpledb/tx/tx_statics.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/tx_statics.blood)
- [`simpledb/tx/concurrency/lock_table.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/concurrency/lock_table.blood)
- [`simpledb/buffer/buffer_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/buffer/buffer_mgr.blood)
- [`simpledb/file/file_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/file_mgr.blood)

</details>

このリポジトリは、Edward Sciore の SimpleDB 3.4(Java)を Blood 0.0.26 に移植したものです。パッケージとクラスの構成、挙動、ディスク上の形式は原典に合わせていますが、Blood にはガベージコレクタ、動的ディスパッチ、非検査例外、可変の `static` フィールド、`wait` / `notifyAll` がありません(`docs/DESIGN.md` の 2 節)。このセクションでは、その差を埋めるためにエンジン全体で使われている約束事と、それを支えるファイルを扱います。中心になるのは、原典の構成に無かった 4 つのファイル、`simpledb/error.blood`、`simpledb/system.blood`、`simpledb/condition.blood`、`simpledb/java_compat.blood` と、全部品を組み立てる `simpledb/server/simple_db.blood` です。

制御は、データベースのディレクトリ名と `Options` を受け取る `SimpleDB.new` / `SimpleDB.with_options` から入ります。組み立てられた `SimpleDB` は、トランザクション(`SimpleDB.new_tx`)、メタデータ(`SimpleDB.md_mgr`)、プランナー(`SimpleDB.planner`)を JDBC 層に渡します。SQL 文はプランナーからスキャン、トランザクション、バッファを経てファイルに届き、結果は値として、失敗は `DbError` として戻ります。

## コンポーネント

- [3.1 エンジンの起動と構成オプション](3-Architecture-And-Porting/3.1-Engine-Startup-And-Options.md) — `simpledb/server/simple_db.blood` が部品を組み立てる順序、起動時のリカバリ、`Options` の 5 項目が届く先。
- [3.2 所有権モデルと enum による多態](3-Architecture-And-Porting/3.2-Ownership-And-Enum-Dispatch.md) — 共有部品は linear なハンドル、トランザクションは引数 `mut tx`、残りは値という分類と、インタフェースを閉じた enum に置き換える方式。
- [3.3 エラー処理とサービス宣言](3-Architecture-And-Porting/3.3-Error-Handling-And-Services.md) — `fails { simpledb.DbError }` と `needs { ... }`。失敗が JDBC 層でロールバックと `.Sql` への変換を経てクライアントに届くまで。
- [3.4 並行性モデルと条件待ち](3-Architecture-And-Porting/3.4-Concurrency-Model.md) — 6 つのミューテックスとその取得順序、`Condition` による 10 秒の期限付き待機、接続ごとのタスク。
- [3.5 Java 互換性と挙動の差異](3-Architecture-And-Porting/3.5-Java-Compatibility.md) — `simpledb/java_compat.blood` が再現するハッシュや順序、意図して残した弱点、直した故障。
- [3.6 篩型と契約による検査](3-Architecture-And-Porting/3.6-Refinement-Types-And-Contracts.md) — `BlockSize` や `LockValue` などの篩型と、`requires` / `ensures` の使い分け。

## サブシステム図

実線は呼び出しや生成の向き、点線は全層から使われる補助ファイルへの依存です。補助ファイルへの依存は、代表的なものだけを描いています。

```mermaid
flowchart TD
    CL["simpleclient/"] -->|"SQL"| JE["simpledb/jdbc/embedded/"]
    CL -->|"SQL"| JN["simpledb/jdbc/network/"]
    JN -->|"TCP"| SS["simpledb/server/start_server.blood"]
    SS -->|"RemoteConnectionImpl が内包"| JE
    SS -->|"SimpleDB.new / share"| DB["simpledb/server/simple_db.blood"]
    JE -->|"SimpleDB.new / new_tx"| DB
    JE -->|"Planner"| PL["simpledb/plan/"]
    DB -->|"生成"| MD["simpledb/metadata/"]
    DB -->|"生成"| TX["simpledb/tx/"]
    PL --> MD
    PL -->|"open"| QR["simpledb/query/, simpledb/record/"]
    MD --> QR
    QR -->|"mut tx"| TX
    TX -->|"pin, get, set"| BM["simpledb/buffer/"]
    BM -->|"flush"| LM["simpledb/log/"]
    BM --> FM["simpledb/file/"]
    LM --> FM
    TX -.->|"ロック待ち"| CO["simpledb/condition.blood"]
    BM -.->|"バッファ待ち"| CO
    MD -.->|"hash_map_order"| JC["simpledb/java_compat.blood"]
    QR -.->|"hash_code, compare"| JC
    TX -.->|"println"| SY["simpledb/system.blood"]
    JE -.->|"to_text"| ER["simpledb/error.blood"]
```

ストレージの内側は [4 ストレージ層](4-Storage-Layer.md)、トランザクションとロックは [5 トランザクション](5-Transactions.md)、プランナーは [8 クエリ処理とプランニング](8-Query-Processing-And-Planning.md)、クライアント側は [11 クライアントインタフェースとサーバー](11-Client-Interface-And-Server.md) で扱います。

## データフロー

組み込み接続で更新文を 1 つ実行する経路です。

```mermaid
sequenceDiagram
    participant C as "クライアント"
    participant ST as "EmbeddedStatement"
    participant CN as "EmbeddedConnection"
    participant PL as "Planner / BasicUpdatePlanner"
    participant SC as "Scan"
    participant TX as "Transaction"
    participant LT as "LockTable"
    participant BM as "BufferMgr"
    C->>ST: execute_update(mut conn, cmd)
    ST->>CN: execute_update(planner, cmd)
    CN->>PL: execute_update(cmd, mdm, mut tx)
    PL->>SC: next / set_val(mut tx, ...)
    SC->>TX: set_int(blk, offset, val, true)
    TX->>LT: 共有ロック、続いて排他ロック
    Note over LT: 競合すれば Ticket を取り、要求ごとに最大 10 秒待つ
    TX->>BM: 旧値のログ書き込み後に set_int, set_modified
    alt 成功
        PL-->>ST: 件数
        ST->>CN: commit()
        ST-->>C: 件数
    else 失敗(DbError)
        ST->>CN: fail_with(e)
        CN->>TX: rollback()
        ST-->>C: fail .Sql(原因の文字列)
    end
```

1. **起動。** `simpledb/server/simple_db.blood:SimpleDB.with_options` が `open` で `FileMgr`、`LogMgr`、`BufferMgr`、`TxStatics`、`Planner` を作ります。続く `simpledb/server/simple_db.blood:initialize` は、既存のデータベースならリカバリを行い、カタログが無ければ作成し、最後に `with_metadata` が `MetadataMgr` を組み込みます。
2. **ハンドルの受け渡し。** 組み込み接続では、`simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.new` が `SimpleDB` を所有権ごと受け取ります。サーバーでは、`simpledb/server/start_server.blood:accept_clients` が接続ごとに `db.share()` を作り、チャネルで担当タスクに渡します。
3. **計画と実行。** `simpledb/jdbc/embedded/embedded_statement.blood:update_and_commit` から `simpledb/plan/planner.blood:Planner.execute_update` に入ります。`Planner` は状態を持たないので、メタデータとトランザクションは引数で渡ります。`mut tx` はそのまま `simpledb/query/scan.blood:Scan.next` などへ下りていきます。
4. **ページの変更。** `simpledb/tx/transaction.blood:Transaction.set_int` は、排他ロックを取り、旧値をログに書き、バッファを変更し、LSN とともに変更済みの印を付けます。バッファは参照ではなく、`simpledb/buffer/buffer_mgr.blood:BufferMgr.pin` が返した添字で指します。
5. **待機。** ロックやバッファが空いていなければ、`simpledb/tx/concurrency/lock_table.blood:LockTable.x_lock` や `BufferMgr.pin` がミューテックスの中で `simpledb/condition.blood:Condition.ticket` を呼び、外に出てから `simpledb/condition.blood:Ticket.wait` で待ちます。期限を過ぎると `.LockAbort` または `.BufferAbort` で失敗します。
6. **失敗。** `DbError` は各関数の `?` で上へ伝わり、`simpledb/jdbc/embedded/embedded_statement.blood:EmbeddedStatement.execute_update` が `try` で受け止めます。`simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.fail_with` がロールバックして新しいトランザクションを始め、原因の文字列を `.Sql` に包みます。
7. **終了。** `EmbeddedConnection.close` はコミットしてからトランザクションとデータベースのハンドルを手放します。ファイルが閉じるのは、最後のハンドルが返されたときです。`Transaction` のハンドルもそれぞれ独立しているため、`simpledb/server/simple_db.blood:SimpleDB.close` の時点でトランザクションが残っていれば、ファイルはまだ開いています。

## 共有データ型

### `SimpleDB` と `Options`

`simpledb/server/simple_db.blood:SimpleDB`

```blood
pub linear struct SimpleDB {
    priv fm: simpledb.file.FileMgr
    priv lm: simpledb.log.LogMgr
    priv bm: simpledb.buffer.BufferMgr
    priv statics: simpledb.tx.TxStatics
    /// `None` for a database opened with `new_basic`.
    priv mdm: Option<simpledb.metadata.MetadataMgr>
    priv planner: simpledb.plan.Planner
}
```

エンジンの共有部品へのハンドル一式です。`share` が同じデータベースを指す別の一式を作り、`close` が一式を手放します。`mdm` が `.None` になるのは `new_basic` で開いた場合で、このとき `md_mgr` は失敗します。

`simpledb/server/simple_db.blood:Options`

```blood
@derive(Copy)
pub struct Options {
    query_planner: simpledb.plan.QueryPlanner = .Basic
    update_planner: simpledb.plan.UpdatePlanner = .Basic
    index_kind: simpledb.index.IndexKind = .Hash
    block_size: i32 = 400
    buffer_size: i32 = 8
}
```

既定値は原典と同じです。原典ではコメントアウトされた行だった代替のプランナーとインデックスを、値で選べるようにしています。`index_kind` は、データベースの寿命を通じて変えてはいけません。

### `Transaction`

`simpledb/tx/transaction.blood:Transaction`

```blood
pub linear struct Transaction {
    priv recovery_mgr: simpledb.tx.recovery.RecoveryMgr
    priv concur_mgr: simpledb.tx.concurrency.ConcurrencyMgr
    priv bm: simpledb.buffer.BufferMgr
    priv fm: simpledb.file.FileMgr
    priv lm: simpledb.log.LogMgr
    priv statics: TxStatics
    priv txnum: i32
    priv mybuffers: BufferList
    priv finished: bool
}
```

ページに触れるほぼすべての関数が受け取る `mut tx` の実体です。`bm`、`fm`、`lm`、`statics` は `share` で得た自分専用のハンドルです。`concur_mgr` と `mybuffers` は、このトランザクションが持つロックとピンを記録します。`finished` が偽のまま `close` すると、先にロールバックが走ります。

### `TxStatics`

`simpledb/tx/tx_statics.blood:TxStatics`、`simpledb/tx/tx_statics.blood:Counters`

```blood
pub linear struct TxStatics {
    priv locktbl: simpledb.tx.concurrency.LockTable
    priv counters: std.sync.Shared<std.sync.Mutex<Counters>>
}

priv struct Counters {
    next_tx_num: i32 = 0
    next_table_num: i32 = 0
}
```

Java が `static` フィールドに置いていたロック表、トランザクション番号、一時テーブル番号をまとめたハンドルです。`SimpleDB` が所有し、トランザクションごとに `share` を渡すので、同じデータベースの全トランザクションが 1 つのロック表を使います。

### `DbError`

`simpledb/error.blood:DbError`

```blood
@derive(Eq, Show)
pub enum DbError {
    /// `simpledb.buffer.BufferAbortException`: no buffer became free in time.
    BufferAbort
    /// `simpledb.tx.concurrency.LockAbortException`: a lock was not granted in time.
    LockAbort
    /// `simpledb.parse.BadSyntaxException`
    BadSyntax
    /// Any other `RuntimeException`. The message starts with the Java class name.
    Runtime { message: str }
    /// `java.sql.SQLException`, raised by the JDBC layer.
    Sql { message: str }
}
```

エンジンの公開関数が `fails` に宣言する失敗の型です。`simpledb/error.blood:DbError.to_text` が Java の `Throwable.toString` と同じ文字列を返します。`Runtime` の `message` はクラス名を含む完成した文字列ですが、`Sql` の `message` は本文だけで、`to_text` が `java.sql.SQLException: ` を前に付けます。

### `System`

`simpledb/system.blood:System`

```blood
/// The host services the engine uses: files, `System.out`, and time for lock and buffer waits.
pub bundle System = { std.sys.Fs, std.sys.Stdio, std.sys.Clock }
```

エンジンの関数が `needs { simpledb.System }` と書くときのサービスの束です。1 つか 2 つで足りる関数は、`needs { std.sys.Clock }` のように個別に宣言します。

### `Condition` と `Ticket`

`simpledb/condition.blood:Condition`、`simpledb/condition.blood:Ticket`

```blood
pub linear struct Condition {
    priv flag: std.sync.Shared<std.sync.WaitFlag>
    priv waiters: u64
}

pub linear struct Ticket {
    priv flag: std.sync.Shared<std.sync.WaitFlag>
}
```

`Condition` は、ミューテックスで守られた状態の中に置きます。`flag` は次の通知で使われるフラグ、`waiters` は前回の通知以降に発行したチケットの数です。`Ticket` は発行時点の `flag` を共有します。`notify_all` はフラグを新しいものに差し替えてから古い方を立てるので、チケットを取った後、待ち始める前に届いた通知も失われません。

## 主要な設計判断

- **トランザクションは保存せず、引数で渡す。** Java ではスキャンやプランが `tx` をフィールドに持ちますが、移植版ではページに触れる関数が `mut tx` を受け取ります。`Shared<Mutex<Transaction>>` を持たせる案は、スキャンやプランまで linear になることと、`Mutex` が再入でトラップすることから採られませんでした(`docs/DESIGN.md` の 4.1 節)。
- **閉じ忘れをコンパイラが見つけるのは linear な型だけ。** `FileMgr` や `Transaction`、`SimpleDB` は対象ですが、`Scan` は linear ではありません。閉じ忘れたスキャンのピンは、トランザクションの終わりにまとめて外れます(4.2 節)。
- **利用者の入力で起こりうる条件は、トラップではなく `fail` にする。** トラップはプロセスを終わらせ、サーバーならほかのクライアントも巻き込みます(4.3 節)。契約違反もプロセス全体を止めるので、契約にはプログラム自身が保証できる条件しか書きません(14 節)。
- **ミューテックスの取得順序は `BufferMgr`、`LogMgr`、`FileMgr`。** `LockTable` はロック中にほかの部品を呼びません(4.1 節)。
- **待ちの期限は要求ごとに 10 秒の絶対時刻。** `simpledb/condition.blood:wait_deadline` をループの前で 1 回だけ呼ぶため、途中で起こされても期限は延びません。Java 版は起こされるたびに待ち直すので、諦めるまでに 10〜20 秒かかります(4.5 節)。
- **1 つのディレクトリを開けるのは一度に 1 つの `SimpleDB` だけ。** ロック表が `static` ではなく `SimpleDB` ごとの値になったため、二重に開くと互いのロックが見えません。そこで `simpledb.log` にアドバイザリロックをかけ、2 回目のオープンを失敗させます(4.4 節)。同じプロセス内で複数のハンドルが必要なら `SimpleDB.share` を使います。
- **互換性の規則は「Java が結果を返すなら同じ結果を返し、Java が壊れるなら、きれいに失敗するか正しく動く」。** `simpledb/java_compat.blood:hash_map_order` が `HashMap` の反復順まで再現するのは、どのインデックスが選ばれるかがその順序で決まるためです(4.6 節、9 節)。
- **`docs/DESIGN.md` とコードが食い違う細部がある。** たとえば 4.1 節の `FileMgr` の抜粋は `open_files` を `Shared<Mutex<Vec<OpenFile>>>` としていますが、`simpledb/file/file_mgr.blood:FileMgr` が包んでいるのは `OpenFiles` です。型の正確な形はコードで確かめてください。

Sources:

- `docs/DESIGN.md`
- `simpledb/condition.blood`
- `simpledb/error.blood`
- `simpledb/java_compat.blood`
- `simpledb/server/simple_db.blood`
- `simpledb/system.blood`
- `simpledb/server/start_server.blood`
- `simpledb/jdbc/embedded/embedded_driver.blood`
- `simpledb/jdbc/embedded/embedded_connection.blood`
- `simpledb/jdbc/embedded/embedded_statement.blood`
- `simpledb/plan/planner.blood`
- `simpledb/plan/basic_update_planner.blood`
- `simpledb/query/scan.blood`
- `simpledb/file/file_mgr.blood`
- `simpledb/tx/transaction.blood`
- `simpledb/tx/tx_statics.blood`
- `simpledb/tx/concurrency/lock_table.blood`
- `simpledb/buffer/buffer_mgr.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
