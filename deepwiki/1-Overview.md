# 概要

<details>
<summary>関連ソースファイル</summary>

- [`README.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/README.md)
- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`package.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/package.blood)
- [`simpleclient/simple_ij.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpleclient/simple_ij.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`simpledb/server/start_server.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/start_server.blood)
- [`simpledb/plan/planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/planner.blood)
- [`simpledb/plan/plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/plan.blood)
- [`simpledb/plan/query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/query_planner.blood)
- [`simpledb/plan/update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/update_planner.blood)
- [`simpledb/plan/basic_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/basic_update_planner.blood)
- [`simpledb/query/scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/scan.blood)
- [`simpledb/record/table_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/table_scan.blood)
- [`simpledb/record/record_page.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/record_page.blood)
- [`simpledb/metadata/metadata_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/metadata_mgr.blood)
- [`simpledb/tx/transaction.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/transaction.blood)
- [`simpledb/tx/tx_statics.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/tx_statics.blood)
- [`simpledb/tx/recovery/recovery_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/recovery/recovery_mgr.blood)
- [`simpledb/buffer/buffer_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/buffer/buffer_mgr.blood)
- [`simpledb/file/file_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/file_mgr.blood)
- [`simpledb/jdbc/driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/driver.blood)
- [`simpledb/jdbc/statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/statement.blood)
- [`simpledb/jdbc/embedded/embedded_driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_driver.blood)
- [`simpledb/jdbc/embedded/embedded_connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_connection.blood)
- [`simpledb/jdbc/embedded/embedded_statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_statement.blood)
- [`simpledb/jdbc/embedded/embedded_result_set.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_result_set.blood)
- [`simpledb/jdbc/network/network_driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/network_driver.blood)
- [`simpledb/jdbc/network/remote_driver_impl.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/remote_driver_impl.blood)
- [`simpledb/jdbc/network/remote_connection_impl.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/network/remote_connection_impl.blood)
- [`simpledb/error.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/error.blood)
- [`simpledb/system.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/system.blood)
- [`tools/blood/operators_main.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/blood/operators_main.blood)
- [`tools/build.sh`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/build.sh)

</details>

SimpleDB_Blood は、Edward Sciore の教科書 *Database Design and Implementation* に付属する教育用 RDBMS **SimpleDB 3.4** を、Java から [Blood](https://blood-lang.org/) へ移植したものです。ファイル、ログ、バッファプール、ロックとリカバリを備えたトランザクション、カタログ、SQL パーサ、プランナー、ハッシュと B-tree のインデックス、ソートや結合の演算子、組み込みとネットワークのクライアントインタフェース、サーバーまでを含みます(`README.md`)。Java の 1 パッケージが 1 つの名前空間とフォルダに、1 クラスが 1 ファイルに対応するので、教科書のクラスを同じ場所で探せます。ディスク上の形式も Java 版と同じで、`README.md` は双方向に互換だとしています。

入力は SQL 文字列です。インタプリタ `simpleclient/simple_ij.blood` やクライアントプログラムが、JDBC 風 API を通して、同じプロセス内のエンジンか、TCP ポート 1099 のサーバーへ文を渡します。文はパーサとプランナーを経て、レコード層、トランザクション、バッファ、ファイルの順に下り、データベースディレクトリ内のブロックの読み書きになります。出力は、`select` なら 1 行ずつ読む結果セット、それ以外の文なら影響を受けたレコード数です。

## コンポーネント

| やりたいこと | 読み始めるページ |
|---|---|
| まず動かす | [2 ビルド・実行・検証](2-Build-Run-Verify.md) |
| Java 版を知っていて、違いを知りたい | [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) |
| 教科書と同じ順に、下の層から読む | [4 ストレージ層](4-Storage-Layer.md) から順に |
| 用語を引く | [12 用語集](12-Glossary.md) |

エンジンは `simpledb/`、クライアントは `simpleclient/`、ビルドと比較の道具は `tools/` にあります。

- [2 ビルド・実行・検証](2-Build-Run-Verify.md) — `package.blood` はコンパイラを Blood 0.0.26 に固定し、プログラムに許す権限(`caps`)を列挙します。`tools/build.sh` が実行ファイルを `build/` に作り、`tools/compare_java.sh` が Java 版と出力やファイルを比べます。
- [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) — 全層に共通する規則です。共有部品を指すハンドル、引数で渡す `mut tx`、インタフェースに代わる enum、失敗の型 `DbError`(`simpledb/error.blood`)、サービスの束 `System`(`simpledb/system.blood`)、Java の算術やハッシュの再現(`simpledb/java_compat.blood`)を扱います。
- [4 ストレージ層](4-Storage-Layer.md) — `simpledb/file`、`simpledb/log`、`simpledb/buffer`。ブロック単位のファイル入出力、末尾から逆順に読むログ、固定個数のバッファプールです。
- [5 トランザクション](5-Transactions.md) — `simpledb/tx` と、その下の `concurrency`、`recovery`。ブロック単位の共有・排他ロック、旧値のログ記録、ロールバックと起動時のリカバリを受け持ちます。
- [6 レコードとカタログ](6-Records-And-Catalog.md) — `simpledb/record` と `simpledb/metadata`。ブロックを固定長スロットに区切ってレコードを置き、テーブル、ビュー、インデックスの定義をカタログテーブルに保存し、統計情報を計算します。
- [7 SQL 構文解析](7-SQL-Parsing.md) — `simpledb/parse`。SQL 文を `QueryData` または `UpdateCmd` に変えます。
- [8 クエリ処理とプランニング](8-Query-Processing-And-Planning.md) — `simpledb/query`、`simpledb/plan`、`simpledb/opt`。見積もりを持つ `Plan` の木を作り、それを開いた `Scan` の木から 1 レコードずつ取り出します。
- [9 インデックス](9-Indexes.md) — `simpledb/index`。静的ハッシュと B-tree の 2 種類と、それを使う選択、結合、更新プランナーです。
- [10 実体化と高度な演算子](10-Materialization-And-Advanced-Operators.md) — `simpledb/materialize` と `simpledb/multibuffer`。一時表、マージソート、グループ化、マージ結合、マルチバッファ直積です。
- [11 クライアントインタフェースとサーバー](11-Client-Interface-And-Server.md) — `simpledb/jdbc`、`simpledb/server`、`simpleclient`。5 つの API 型、組み込みドライバ、独自プロトコルのネットワークドライバ、サーバー、SQL インタプリタです。
- [12 用語集](12-Glossary.md) — データベース、このエンジン、Blood 言語の用語をまとめています。

## サブシステム図

矢印は主な呼び出しの向きです。見やすさのため、B-tree のページが `simpledb/tx` を直接呼ぶ経路や、`Schema` や `BlockId` のような値型への依存は省いています。

```mermaid
flowchart TD
    CL["simpleclient/ (simple_ij.blood ほか)"] --> JD["simpledb/jdbc"]
    JD -->|"jdbc:simpledb:名前"| JE["simpledb/jdbc/embedded"]
    JD -->|"jdbc:simpledb://ホスト"| JN["simpledb/jdbc/network"]
    JN -->|"TCP 1099 で接続"| SS["simpledb/server/start_server.blood"]
    SS -->|"接続ごとに RemoteDriverImpl.connect"| JN
    JN -->|"Remote*Impl から"| JE
    SS --> DB["simpledb/server/simple_db.blood"]
    JE --> DB
    JE -->|"SQL 文字列"| PL["simpledb/plan"]
    PL --> PA["simpledb/parse"]
    PL -->|".Heuristic のとき"| OP["simpledb/opt"]
    PL --> MD["simpledb/metadata"]
    PL -->|"Plan.open"| Q["simpledb/query の Scan"]
    PL -->|".Index のとき"| IX["simpledb/index"]
    OP --> IX
    OP --> MB["simpledb/multibuffer"]
    MB --> MA["simpledb/materialize"]
    Q --> RE["simpledb/record"]
    MD --> RE
    IX --> RE
    MA --> RE
    RE -->|"mut tx"| TX["simpledb/tx"]
```

`simpledb/tx` より下は次のとおりです。`simple_db.blood` は `open` でこの 3 つのマネージャを下から順に作り、`new_tx` でトランザクションへ渡します。

```mermaid
flowchart TD
    DB["simpledb/server/simple_db.blood"] -->|"new_tx"| TX["simpledb/tx/transaction.blood"]
    TX -->|"s_lock / x_lock"| CC["simpledb/tx/concurrency"]
    TX -->|"set_int / commit / rollback"| RC["simpledb/tx/recovery"]
    TX -->|"pin / get / set"| BU["simpledb/buffer"]
    TX -->|"length / append"| FI["simpledb/file"]
    RC -->|"ログレコード"| LO["simpledb/log"]
    RC -->|"flush_all"| BU
    BU -->|"ページより先にログを flush"| LO
    BU -->|"read / write"| FI
    LO --> FI
```

## データフロー

`simple_ij` から組み込みデータベースに `select` を投げたときの経路です。

1. **接続。** `simpleclient/simple_ij.blood:main` は 1 行目を URL として読み、`//` を含めば `.Network`、含まなければ `.Embedded` のドライバを選びます。組み込みの場合、`simpledb/jdbc/embedded/embedded_driver.blood:EmbeddedDriver.connect` が URL から接頭辞を除いた名前のディレクトリを `SimpleDB.new` で開きます。
2. **起動処理。** `simpledb/server/simple_db.blood:open` が `FileMgr`、`LogMgr`、`BufferMgr`、`TxStatics`、`Planner` を用意し、`simpledb/server/simple_db.blood:initialize` が既存のデータベースをリカバリしてから `MetadataMgr` を作ります。続いて接続が最初のトランザクションを始めます。
3. **文の振り分け。** `simpleclient/simple_ij.blood:run` は、`select` で始まる行を `do_query` に、`exit` で始まる行以外の残りを `do_update` に渡します。
4. **計画。** `simpledb/plan/planner.blood:Planner.create_query_plan` が `Parser.query` で文を `QueryData` にし、選ばれた `QueryPlanner` が `Plan` を返します。既定の `.Basic` は、テーブルの直積、選択、射影をこの順に重ねます(`simpledb/plan/query_planner.blood:plan_nested`)。
5. **実行。** `simpledb/jdbc/embedded/embedded_result_set.blood:EmbeddedResultSet.new` が `Plan.open` で `Scan` の木を開きます。以後、`next` のたびに木の末端の `TableScan.next` が次の使用中スロットを探します。
6. **ページへのアクセス。** `simpledb/record/record_page.blood:RecordPage.get_int` がフィールドの位置を計算し、`simpledb/tx/transaction.blood:Transaction.get_int` が共有ロックを取ってからバッファのページを読みます。ブロックがプールになければ、`pin` のときに `simpledb/buffer/buffer_mgr.blood:BufferMgr.pin` がファイルから読み込みます。
7. **終了。** 結果セットを閉じると、スキャンのピンが外れ、トランザクションがコミットされて次のトランザクションが始まります(`simpledb/jdbc/embedded/embedded_result_set.blood:EmbeddedResultSet.close`)。

```mermaid
sequenceDiagram
    participant IJ as "simple_ij"
    participant ST as "EmbeddedStatement"
    participant PL as "Planner"
    participant RS as "EmbeddedResultSet"
    participant SC as "Scan / TableScan"
    participant TX as "Transaction"
    IJ->>ST: execute_query(select 文)
    ST->>PL: create_query_plan(qry, mdm, tx)
    PL-->>ST: Plan
    ST->>RS: EmbeddedResultSet.new(plan, conn)
    RS->>SC: Plan.open(tx)
    ST-->>IJ: 結果セット
    IJ->>RS: next / get_int / get_string
    RS->>SC: 同名の関数
    SC->>TX: RecordPage 経由で pin / get_int / get_string
    TX-->>IJ: 値(RecordPage, Scan, 結果セットを順に戻る)
    IJ->>RS: close
    RS->>SC: close(ピンを外す)
    RS->>TX: commit
```

**更新系の文**では、`simpledb/plan/planner.blood:Planner.execute_update` が文を `UpdateCmd` に変え、6 種類それぞれの関数を `UpdatePlanner` から呼びます。値の変更は `simpledb/tx/transaction.blood:Transaction.set_int` か `Transaction.set_string` に届き、排他ロックの取得、旧値のログ記録、ページの変更、変更済みの印付けの順に進みます。文が成功すると `simpledb/jdbc/embedded/embedded_statement.blood:EmbeddedStatement.execute_update` がコミットし、失敗するとロールバックします。

**サーバー経由**では、`simpledb/jdbc/network` のクライアント側が呼び出しをメッセージにして送ります。`simpledb/server/start_server.blood:accept_clients` は接続ごとにタスクを `fork` し、`RemoteConnectionImpl.serve` が受け取った要求を `simpledb/jdbc/embedded` の接続に対して実行します。そこから先は、手順 4 以降と同じコードです。

## 共有データ型

### `SimpleDB` — 開いているデータベース

出典: `simpledb/server/simple_db.blood:SimpleDB`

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

エンジンの共有部品へのハンドル一式です。`fm`、`lm`、`bm` がストレージ層、`statics` がロック表とトランザクション番号などの採番、`mdm` がカタログ、`planner` が SQL の入口です。`share` は同じデータベースへのハンドルをもう一組作り、最後の `close` がファイルを閉じます。サーバーは、接続ごとに `share` した一式をタスクへ渡します。

### `Options` — 構成

出典: `simpledb/server/simple_db.blood:Options`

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

Java 版がコメントアウトされた行で切り替えていた選択肢を、値にしたものです。既定値は Java 版と同じです。`SimpleDB.new` は既定値を使い、変えるには `SimpleDB.with_options` を呼びます。`index_kind` はカタログに記録されないため、データベースを使い続ける間は変えられません。

### `Transaction` — ページに触れる窓口

出典: `simpledb/tx/transaction.blood:Transaction`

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

レコード層より上のコードは、この型を `mut tx` として受け取ってブロックを読み書きします。`concur_mgr` はこのトランザクションが持つロック、`mybuffers` はピンしたバッファ、`txnum` はログレコードに書く番号です。`commit` と `rollback` はロックとピンを放して `finished` を `true` にします。`finished` が `false` のまま `close` すると、先にロールバックします。

### `Planner` — SQL の入口

出典: `simpledb/plan/planner.blood:Planner`

```blood
@derive(Copy)
pub struct Planner {
    priv qplanner: QueryPlanner
    priv uplanner: UpdatePlanner
}
```

保持するのは、どちらのプランナーを使うかという選択だけです。`MetadataMgr` と `Transaction` は呼び出しのたびに受け取ります。

### `Plan` と `Scan` — 実行前と実行中の問い合わせ

出典: `simpledb/plan/plan.blood:Plan`

```blood
pub enum Plan {
    Table(Box<TablePlan>)
    Select(Box<SelectPlan>)
    Project(Box<ProjectPlan>)
    Product(Box<ProductPlan>)
    OptimizedProduct(Box<OptimizedProductPlan>)
    IndexSelect(Box<simpledb.index.planner.IndexSelectPlan>)
    IndexJoin(Box<simpledb.index.planner.IndexJoinPlan>)
    Materialize(Box<simpledb.materialize.MaterializePlan>)
    Sort(Box<simpledb.materialize.SortPlan>)
    GroupBy(Box<simpledb.materialize.GroupByPlan>)
    MergeJoin(Box<simpledb.materialize.MergeJoinPlan>)
    MultibufferProduct(Box<simpledb.multibuffer.MultibufferProductPlan>)
}
```

`Plan` は構築後に変わらない値で、スキーマとコスト見積もりを答え、`open` で `Scan` を返します。

出典: `simpledb/query/scan.blood:Scan`

```blood
pub enum Scan {
    Table(Box<simpledb.record.TableScan>)
    Select(Box<SelectScan>)
    Project(Box<ProjectScan>)
    Product(Box<ProductScan>)
    IndexSelect(Box<simpledb.index.query.IndexSelectScan>)
    IndexJoin(Box<simpledb.index.query.IndexJoinScan>)
    Sort(Box<simpledb.materialize.SortScan>)
    MergeJoin(Box<simpledb.materialize.MergeJoinScan>)
    GroupBy(Box<simpledb.materialize.GroupByScan>)
    Chunk(Box<simpledb.multibuffer.ChunkScan>)
    MultibufferProduct(Box<simpledb.multibuffer.MultibufferProductScan>)
}
```

`Scan` は現在位置を持つカーソルです。どちらも Java のインタフェースに当たる閉じた enum で、演算子を加えるにはバリアントと各関数の分岐を増やします。`Scan` は自分のトランザクションを覚えていないので、ページに触れうる呼び出しには毎回 `mut tx` を渡します。

## 主要な設計判断

- **結果は Java 版に合わせ、壊れる箇所だけ直す。** Java 版が結果を返すなら、疑わしくても同じ結果を返します。クラッシュやハングをする箇所、決して動かない箇所は、きれいに失敗させるか動くようにします(`docs/DESIGN.md` 9 節)。奇妙に見える挙動は、不具合と判断する前に [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) で確かめてください。
- **共有する部品はハンドル、トランザクションは引数。** `FileMgr`、`LogMgr`、`BufferMgr` などは `linear` 型のハンドルで、`close` を忘れるとコンパイルエラーになります。`Transaction` の所有者は 1 つだけで、スキャンやプランには保存しません(`docs/DESIGN.md` 4.1 節)。
- **失敗と入出力はシグネチャに現れる。** エンジンの失敗は `fails { simpledb.DbError }`、使うサービスは `needs { ... }` で示します。Blood のトラップはプロセス全体を止めるため、利用者の入力で起こりうる条件はすべて `fail` にする方針です(`docs/DESIGN.md` 4.3 節)。
- **既定の構成ではインデックスは使われも保守されもしない。** `.Basic` の更新プランナーはインデックスを更新せず、`.Basic` と `.Better` のクエリプランナーはインデックスを参照しません。`simple_ij` とサーバーは常に既定の構成でデータベースを開きます。SQL からインデックスを使うには、自分のプログラムで `SimpleDB.with_options` を呼ぶか、`tools/blood/operators_main.blood` のように `Planner.new(.Heuristic, .Index)` を作ります。
- **SQL から届かない演算子がある。** `Sort`、`GroupBy`、`MergeJoin`、`OptimizedProduct` のプランを組み立てるプランナーはありません。使うにはコードで `Plan` を組み立てます。`MergeJoin` 以外の例は `tools/blood/operators_main.blood` にあります。
- **1 つのディレクトリを開けるのは一度に 1 つの `SimpleDB` だけ。** `FileMgr` が `simpledb.log` に勧告ロックをかけます(`docs/DESIGN.md` 4.4 節)。複数のクライアントで使うにはサーバーを立てます。
- **サーバーには認証も暗号化もない。** 既定では 127.0.0.1 だけで待ち受けます。Java 版の RMI とは互換性がなく、Java のクライアントやサーバーとはつながりません(`README.md`)。
- **教育用の制限が残る。** 既定ではブロックが 400 バイト、バッファが 8 個で、ロックとバッファの待ちは 10 秒で失敗します。テーブル名とフィールド名は 16 文字までで、超えるとカタログが壊れます(`README.md` の Limits)。

Sources:

- `README.md`
- `docs/DESIGN.md`
- `package.blood`
- `simpleclient/simple_ij.blood`
- `simpledb/server/simple_db.blood`
- `simpledb/server/start_server.blood`
- `simpledb/plan/planner.blood`
- `simpledb/plan/plan.blood`
- `simpledb/plan/query_planner.blood`
- `simpledb/plan/update_planner.blood`
- `simpledb/plan/basic_update_planner.blood`
- `simpledb/query/scan.blood`
- `simpledb/record/table_scan.blood`
- `simpledb/record/record_page.blood`
- `simpledb/metadata/metadata_mgr.blood`
- `simpledb/tx/transaction.blood`
- `simpledb/tx/tx_statics.blood`
- `simpledb/tx/recovery/recovery_mgr.blood`
- `simpledb/buffer/buffer_mgr.blood`
- `simpledb/file/file_mgr.blood`
- `simpledb/jdbc/driver.blood`
- `simpledb/jdbc/statement.blood`
- `simpledb/jdbc/embedded/embedded_driver.blood`
- `simpledb/jdbc/embedded/embedded_connection.blood`
- `simpledb/jdbc/embedded/embedded_statement.blood`
- `simpledb/jdbc/embedded/embedded_result_set.blood`
- `simpledb/jdbc/network/network_driver.blood`
- `simpledb/jdbc/network/remote_driver_impl.blood`
- `simpledb/jdbc/network/remote_connection_impl.blood`
- `simpledb/error.blood`
- `simpledb/system.blood`
- `tools/blood/operators_main.blood`
- `tools/build.sh`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
