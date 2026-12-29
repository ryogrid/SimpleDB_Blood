# クライアントインタフェースとサーバー

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`README.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/README.md)
- [`simpleclient/simple_ij.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpleclient/simple_ij.blood)
- [`simpleclient/student_major_no_jdbc.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpleclient/student_major_no_jdbc.blood)
- [`simpleclient/embedded/student_major.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpleclient/embedded/student_major.blood)
- [`simpledb/jdbc/connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/connection.blood)
- [`simpledb/jdbc/driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/driver.blood)
- [`simpledb/jdbc/statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/statement.blood)
- [`simpledb/jdbc/result_set.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/result_set.blood)
- [`simpledb/jdbc/result_set_meta_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/result_set_meta_data.blood)
- [`simpledb/jdbc/embedded/embedded_driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_driver.blood)
- [`simpledb/jdbc/embedded/embedded_connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_connection.blood)
- [`simpledb/jdbc/embedded/embedded_statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_statement.blood)
- [`simpledb/jdbc/embedded/embedded_result_set.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_result_set.blood)
- [`simpledb/jdbc/embedded/embedded_meta_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_meta_data.blood)
- [`simpledb/jdbc/network/protocol.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/protocol.blood)
- [`simpledb/jdbc/network/network_driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/network_driver.blood)
- [`simpledb/jdbc/network/network_connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/network_connection.blood)
- [`simpledb/jdbc/network/network_statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/network_statement.blood)
- [`simpledb/jdbc/network/network_result_set.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/network_result_set.blood)
- [`simpledb/jdbc/network/network_meta_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/network_meta_data.blood)
- [`simpledb/jdbc/network/remote_driver_impl.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/remote_driver_impl.blood)
- [`simpledb/jdbc/network/remote_connection_impl.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/remote_connection_impl.blood)
- [`simpledb/jdbc/network/remote_statement_impl.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/remote_statement_impl.blood)
- [`simpledb/jdbc/network/remote_result_set_impl.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/remote_result_set_impl.blood)
- [`simpledb/jdbc/network/remote_meta_data_impl.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/remote_meta_data_impl.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`simpledb/server/start_server.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/start_server.blood)
- [`simpledb/error.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/error.blood)
- [`simpledb/system.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/system.blood)
- [`simpledb/file/file_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/file_mgr.blood)
- [`simpledb/tx/transaction.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/transaction.blood)

</details>

`simpledb.jdbc` は、アプリケーションが SQL 文字列をデータベースに渡し、結果を 1 行ずつ受け取るための窓口です。入口は `Driver.connect` に渡す URL です。`.Embedded` ドライバならプログラム自身がデータベースのディレクトリを開き、`.Network` ドライバなら TCP ポート 1099 のサーバーに接続します。どちらを選んでも、その後に呼ぶ関数は同じです。この窓口を使う側として、対話型の SQL インタプリタ `simple_ij` と、学生データベースを題材にしたクライアントプログラムがあります。

2 つの経路は最後に合流します。サーバー `start_server` は受け取った要求を、組み込みドライバと同じ `Embedded*` の型で実行するからです。そこから先は `Planner` が SQL を解析して計画を立て、`Transaction` を通してデータを読み書きします。これらのエンジン内部は [7 SQL 構文解析](7-SQL-Parsing.md)、[8 クエリ処理とプランニング](8-Query-Processing-And-Planning.md)、[5 トランザクション](5-Transactions.md) で扱います。戻り道では、値、更新件数、または `DbError` がクライアントに届きます。

## コンポーネント

- [11.1 JDBC 風 API](11-Client-Interface-And-Server/11.1-JDBC-Style-API.md) — クライアントが使う 5 つの型 `Driver`、`Connection`、`Statement`、`ResultSet`、`ResultSetMetaData`。呼び出しを組み込み版かネットワーク版の実装に振り分けます。
- [11.2 組み込みドライバ](11-Client-Interface-And-Server/11.2-Embedded-Driver.md) — `simpledb/jdbc/embedded/`。プログラムの中でデータベースを開き、SQL を実行します。コミットとロールバックの規則はここで決まります。
- [11.3 ネットワークプロトコル](11-Client-Interface-And-Server/11.3-Network-Protocol.md) — `protocol.blood` が定めるフレームの書式、9 個の操作コード、2 個の返信コード。
- [11.4 ネットワークドライバとリモート実装](11-Client-Interface-And-Server/11.4-Network-Client-And-Remote-Implementation.md) — 呼び出しを要求に変えるクライアント側の `Network*` と、要求を `Embedded*` の呼び出しに戻すサーバー側の `Remote*Impl`。
- [11.5 データベースサーバー](11-Client-Interface-And-Server/11.5-Database-Server.md) — データベース 1 つを開く構造体 `SimpleDB` と、接続ごとにタスクを割り当てる実行プログラム `start_server`。
- [11.6 SQL インタプリタとクライアントプログラム](11-Client-Interface-And-Server/11.6-SQL-Interpreter-And-Clients.md) — `simple_ij` と、`simpleclient/` にある学生データベース用のプログラム。
- [11.7 Java 版から移植したサンプルプログラム](11-Client-Interface-And-Server/11.7-Ported-Sample-Programs.md) — Java 版の `*Test` クラスなどに対応する 34 本の実行プログラム。JDBC 風 API を通さず、エンジンの各層を直接呼びます。

## サブシステム図

```mermaid
flowchart TD
    IJ["simpleclient/simple_ij.blood"]
    CE["simpleclient/embedded/"]
    CN["simpleclient/network/"]
    NJ["simpleclient/student_major_no_jdbc.blood"]
    API["simpledb/jdbc/ (5 つの enum)"]
    EMB["simpledb/jdbc/embedded/"]
    subgraph NET["simpledb/jdbc/network/"]
        NC["network_*.blood (クライアント側)"]
        PR["protocol.blood"]
        RI["remote_*_impl.blood (サーバー側)"]
    end
    SRV["simpledb/server/start_server.blood"]
    SDB["simpledb/server/simple_db.blood"]
    PLAN["simpledb/plan/"]
    TX["simpledb/tx/"]
    META["simpledb/metadata/"]
    IJ --> API
    CE --> API
    CN --> API
    API -->|"Embedded"| EMB
    API -->|"Network"| NC
    NC <-->|"要求と返信のフレーム"| PR
    PR <-->|"TCP ポート 1099"| RI
    SRV -->|"ソケットと SimpleDB を渡す"| RI
    SRV -->|"起動時に開き、接続ごとに share"| SDB
    RI -->|"Embedded* を呼ぶ"| EMB
    EMB -->|"new_tx, md_mgr, planner"| SDB
    EMB -->|"SQL 文字列"| PLAN
    EMB -->|"commit, rollback"| TX
    SDB -->|"起動時のリカバリ"| TX
    SDB -->|"カタログを開く"| META
    NJ --> SDB
    NJ --> PLAN
```

`simple_ij` だけは、入力された URL を見て実行時に経路を選びます。`simpleclient/embedded/` と `simpleclient/network/` のプログラムは、使うドライバと URL をコードに直接書いています。11.7 のサンプルプログラムは API を経由しないため、図では省きました。

## データフロー

`simple_ij` で `select` を 1 文実行する場合を例に、両方の経路をたどります。

1. **ドライバを選ぶ。** `simpleclient/simple_ij.blood:main` は、URL に `//` が含まれていれば `.Network`、なければ `.Embedded` を選びます。`Driver.connect` 自身は URL からドライバを判別しません。
2. **接続する。** `simpledb/jdbc/driver.blood:Driver.connect` が実装に振り分けます。
   - 組み込みでは、`simpledb/jdbc/embedded/embedded_driver.blood:EmbeddedDriver.connect` が `simpledb/server/simple_db.blood:SimpleDB.new` でディレクトリを開きます。既存のデータベースなら、ここでリカバリも済みます。続く `EmbeddedConnection.new` が最初のトランザクションを始めます。
   - ネットワークでは、`simpledb/jdbc/network/network_driver.blood:NetworkDriver.connect` がホスト名を解決してソケットを開き、`NetworkConnection.new` が挨拶 `GREETING` を送ります。サーバー側では `simpledb/jdbc/network/remote_driver_impl.blood:RemoteDriverImpl.connect` が挨拶を確かめ、`RemoteConnectionImpl` を作ります。データベースはサーバーの起動時に開いてあるので、接続ごとには `SimpleDB.share` でハンドルを増やすだけです。
3. **問い合わせを実行する。** `simpledb/jdbc/statement.blood:Statement.execute_query` は、組み込みなら `EmbeddedStatement.execute_query` を直接呼びます。ネットワークなら `NetworkStatement.execute_query` が `OP_EXECUTE_QUERY` を送り、サーバーの `simpledb/jdbc/network/remote_connection_impl.blood:execute` が、`RemoteStatementImpl` を挟んで同じ関数を呼びます。
4. **計画を開く。** `simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.create_query_plan` が `Planner` に SQL を渡し、`EmbeddedResultSet.new` が計画を開いてスキャンを得ます。ネットワークでは、この結果セットはサーバーの表に残り、クライアントは番号だけを受け取ります。
5. **行と値を読む。** `ResultSet.next` でスキャンを進め、`get_int` か `get_string` で値を取り出します。ネットワークでは 1 回の呼び出しが 1 往復になります。列名、型、表示幅は、最初の `get_meta_data` で全列分がまとめて届きます。
6. **閉じてコミットする。** `simpledb/jdbc/embedded/embedded_result_set.blood:EmbeddedResultSet.close` がスキャンを閉じてコミットし、次のトランザクションを始めます。更新文では結果セットがなく、`simpledb/jdbc/embedded/embedded_statement.blood:update_and_commit` が実行とコミットを続けて行います。
7. **切断する。** `simpledb/jdbc/connection.blood:Connection.close` が現在のトランザクションをコミットし、接続を手放します。ネットワークでは `OP_CLOSE` がこれに当たります。

ネットワーク経由の流れを、メッセージの単位で示します。

```mermaid
sequenceDiagram
    participant IJ as "simple_ij"
    participant NC as "NetworkConnection"
    participant SV as "start_server"
    participant RC as "RemoteConnectionImpl"
    participant EC as "Embedded*"
    IJ->>NC: Driver.connect(url)
    NC->>SV: TCP 接続
    SV->>SV: 接続用のタスクを fork
    NC->>SV: OP_CONNECT と GREETING
    SV->>RC: RemoteDriverImpl.connect 経由で new(db.share())
    SV-->>NC: REPLY_OK
    SV->>RC: serve(sock)
    IJ->>NC: execute_query(qry)
    NC->>RC: OP_EXECUTE_QUERY と SQL
    RC->>EC: execute_query(mut conn, qry)
    EC-->>RC: EmbeddedResultSet
    RC-->>NC: REPLY_OK と結果セット番号
    loop 行と列ごと
        IJ->>NC: next / get_int / get_string
        NC->>RC: 操作コード、番号、列名
        RC->>EC: 同名の関数
        RC-->>NC: REPLY_OK と値
    end
    IJ->>NC: rs.close
    NC->>RC: OP_CLOSE_RESULT_SET
    RC->>EC: close と commit
    RC-->>NC: REPLY_OK
    IJ->>NC: conn.close
    NC->>RC: OP_CLOSE
    RC->>EC: finish() でコミット
    RC-->>NC: REPLY_OK
```

実行に失敗すると、組み込みの実装が `simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.fail_with` で現在のトランザクションをロールバックし、原因の文面を `DbError.Sql` に包みます。ネットワークでは、その文面を `REPLY_FAILED` に載せて運び、`simpledb/jdbc/network/network_connection.blood:NetworkConnection.request` が `.Sql` に戻します。接続はそのまま使い続けられます。

## 共有データ型

### `Driver` と `Client`

`simpledb/jdbc/driver.blood:Client`、`simpledb/jdbc/driver.blood:Driver`:

```blood
/// The services a client program needs: those of the engine for an embedded database, and the
/// network for a server.
pub bundle Client = { simpledb.System, std.sys.Net, std.sys.Dns }

/// The two drivers. `java.sql.Driver` is an interface, and `DriverAdapter` implements the methods
/// that SimpleDB doesn't support. Here, only those exist that it does support.
@derive(Copy, Eq, Show)
pub enum Driver {
    Embedded
    Network
}
```

`Driver` は、どちらの実装を使うかだけを表す値です。`Client` は型ではなく、関数の `needs` に書くサービスの束です。`simpledb.System` はファイル、標準入出力、時計のサービスをまとめたものです(`simpledb/system.blood:System`)。1 つの関数が両方のドライバを扱うため、組み込みだけを使うプログラムも `Net` と `Dns` を宣言します。

### `Connection`、`Statement`、`ResultSet`、`ResultSetMetaData`

`simpledb/jdbc/connection.blood:Connection`:

```blood
/// A connection to a database, in the place of `java.sql.Connection` and `ConnectionAdapter`.
///
/// It is linear: the compiler makes sure that a program closes it.
pub linear enum Connection {
    Embedded(simpledb.jdbc.embedded.EmbeddedConnection)
    Network(simpledb.jdbc.network.NetworkConnection)
}
```

`simpledb/jdbc/statement.blood:Statement`:

```blood
@derive(Copy)
pub enum Statement {
    Embedded(simpledb.jdbc.embedded.EmbeddedStatement)
    Network(simpledb.jdbc.network.NetworkStatement)
}
```

`simpledb/jdbc/result_set.blood:ResultSet`:

```blood
/// It is usable until it is closed or its transaction ends, whichever comes first.
pub enum ResultSet {
    Embedded(Box<simpledb.jdbc.embedded.EmbeddedResultSet>)
    Network(simpledb.jdbc.network.NetworkResultSet)
}
```

`simpledb/jdbc/result_set_meta_data.blood:ResultSetMetaData`:

```blood
pub enum ResultSetMetaData {
    Embedded(simpledb.jdbc.embedded.EmbeddedMetaData)
    Network(simpledb.jdbc.network.NetworkMetaData)
}
```

どの型も同じ 2 つのバリアントを持ちますが、中身の重さは大きく違います。

| 型 | `Embedded` の中身 | `Network` の中身 |
|---|---|---|
| `Connection` | `SimpleDB` のハンドルと現在の `Transaction` | ソケット |
| `Statement` | `Planner` | なし |
| `ResultSet` | スキャン、スキーマ、開いたときのトランザクション番号 | サーバー上の結果セット番号 |
| `ResultSetMetaData` | スキーマ | 受信済みの列名、型、表示幅 |

`Statement` と `ResultSet` は接続を覚えていないので、呼び出しのたびに `mut conn` を渡します。組み込みの文や結果セットにネットワークの接続を渡すような食い違いは、`simpledb/jdbc/statement.blood:foreign` のエラーになります。

### `Message` と `FrameLength`

クライアント側とサーバー側が共有する型です。`simpledb/jdbc/network/protocol.blood:FrameLength`、`simpledb/jdbc/network/protocol.blood:Message`:

```blood
/// The length of a body that either side accepts. The length of a frame that arrives is checked once,
/// when it becomes a `FrameLength`.
pub type FrameLength = u32 where self <= 1048576
```

```blood
/// The body of a frame, while it is being built or read.
pub struct Message {
    priv bytes: Vec<u8>
    priv pos: u64
}
```

`bytes` はフレームの本体、`pos` は次に読む位置です。本体の先頭には、要求なら操作コード、返信なら `REPLY_OK` か `REPLY_FAILED` が入ります。送受信のときには、その前に 4 バイトのビッグエンディアンの長さが付きます。

### サーバー側の `Client`

`simpledb/server/start_server.blood:Client`:

```blood
/// A new connection on its way to the task that serves it.
priv linear struct Client {
    sock: std.os.Fd
    db: simpledb.server.SimpleDB
}
```

受け付けたソケットと、`share` で増やした `SimpleDB` のハンドルの組です。先に出てきたサービスの束 `simpledb.jdbc.Client` とは、名前が同じだけの別物です。タスクは `linear` な値を捕捉できないので、この組はチャネルで渡されます。`SimpleDB` 自体の定義は [11.5 データベースサーバー](11-Client-Interface-And-Server/11.5-Database-Server.md) にあります。

### `DbError`

`simpledb/error.blood:DbError`:

```blood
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

エンジン全体で使う失敗の型です。このサブシステムでは、エンジンの失敗をおもに `Sql` に包み、`message` に元の失敗の `to_text()` を入れます。

## 主要な設計判断

- **インタフェースの代わりに閉じた enum を使う。** Blood には実装すべき `java.sql` がなく、動的ディスパッチもありません。そこで、クライアントが使う 5 つの型だけを、2 つの実装を束ねる enum として定義しています(`docs/DESIGN.md` の 2 節、7 節)。
- **SQL を実行する実装は 1 つだけ。** Java 版の `Remote*Impl` は `Embedded*` の内容を繰り返していましたが、ここでは `Embedded*` を呼び出します。そのため、コミットとロールバックの規則は両方の経路で同じです。
- **コミットは自動で行われる。** `execute_update` の成功、`ResultSet.close`、`Connection.close` がコミットします。`execute_query`、`execute_update`、`next`、`get_int`、`get_string` をエンジンが実行して失敗すると、ロールバックします。結果セットは、開いたときのトランザクションが終わると使えなくなります。このため、読みかけの結果セットを残したまま同じ接続で更新すると、続きは読めません。
- **接続の閉じ忘れをコンパイラが検出する。** `Connection` は `linear` です。Java の try-with-resources に当たる `simpledb/jdbc/connection.blood:Connection.close_after` は、必ず接続を閉じ、最初の失敗を返します。一方、`ResultSet` は `linear` ではないので、閉じ忘れは検出されません。
- **RMI を独自プロトコルに置き換えた。** `Remote*` インタフェースのメソッドは操作コードになりました。Java 版のクライアントやサーバーとは通信できません。サーバー上に状態のない文の作成とクローズには、操作コードがありません。
- **クライアントが消えたら、サーバーがロールバックする。** `simpledb/jdbc/network/remote_connection_impl.blood:RemoteConnectionImpl.serve` を抜けるときに、有効なトランザクションが残っていれば取り消されます。`docs/DESIGN.md` の 6 節によれば、RMI ではロックが残ったままでした。
- **1 つのディレクトリを開けるのは一度に 1 か所だけ。** `simpledb/file/file_mgr.blood:FileMgr.lock_directory` が `simpledb.log` に排他ロックをかけます。組み込み接続は 1 本ごとにデータベースを開くので、2 本目は失敗します。複数のクライアントで同時に使うには、サーバーを経由します。
- **同時接続は 200 本まで。** 接続ごとにタスクプールのスレッドを 1 つ使い、上限を超えた接続は待たせずに `too many connections` で断ります(`simpledb/server/start_server.blood:MAX_CONNECTIONS`)。
- **認証も暗号化もない。** そのため、サーバーは既定で `127.0.0.1` だけを待ち受けます。ほかのアドレスは、起動時の第 2 引数で明示的に指定します。

説明とコードが食い違う箇所が 2 つあります。

- `Driver.connect` のコメントは、どの失敗も `SQLException` になると述べています。しかし組み込みドライバは、`SimpleDB.new` の失敗を `.Sql` に包まずに返します。
- `docs/DESIGN.md` の 6 節は、不正なフレームを受け取ると接続を閉じると述べています。挨拶が済んだ後にコードが接続を閉じるのは、フレーム自体か操作コードを読めなかったときです。引数を読めなかったときは `REPLY_FAILED` を返し、接続を続けます。

ビルドと起動の手順は [2 ビルド・実行・検証](2-Build-Run-Verify.md)、移植全体の方針は [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) を参照してください。

Sources:

- `docs/DESIGN.md`
- `README.md`
- `simpleclient/simple_ij.blood`
- `simpleclient/student_major_no_jdbc.blood`
- `simpleclient/embedded/student_major.blood`
- `simpledb/jdbc/connection.blood`
- `simpledb/jdbc/driver.blood`
- `simpledb/jdbc/statement.blood`
- `simpledb/jdbc/result_set.blood`
- `simpledb/jdbc/result_set_meta_data.blood`
- `simpledb/jdbc/embedded/embedded_driver.blood`
- `simpledb/jdbc/embedded/embedded_connection.blood`
- `simpledb/jdbc/embedded/embedded_statement.blood`
- `simpledb/jdbc/embedded/embedded_result_set.blood`
- `simpledb/jdbc/embedded/embedded_meta_data.blood`
- `simpledb/jdbc/network/protocol.blood`
- `simpledb/jdbc/network/network_driver.blood`
- `simpledb/jdbc/network/network_connection.blood`
- `simpledb/jdbc/network/network_statement.blood`
- `simpledb/jdbc/network/network_result_set.blood`
- `simpledb/jdbc/network/network_meta_data.blood`
- `simpledb/jdbc/network/remote_driver_impl.blood`
- `simpledb/jdbc/network/remote_connection_impl.blood`
- `simpledb/jdbc/network/remote_statement_impl.blood`
- `simpledb/jdbc/network/remote_result_set_impl.blood`
- `simpledb/jdbc/network/remote_meta_data_impl.blood`
- `simpledb/server/simple_db.blood`
- `simpledb/server/start_server.blood`
- `simpledb/error.blood`
- `simpledb/system.blood`
- `simpledb/file/file_mgr.blood`
- `simpledb/tx/transaction.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
