# トランザクション

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/tx/transaction.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/transaction.blood)
- [`simpledb/tx/tx_statics.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/tx_statics.blood)
- [`simpledb/tx/buffer_list.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/buffer_list.blood)
- [`simpledb/tx/concurrency/concurrency_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/concurrency/concurrency_mgr.blood)
- [`simpledb/tx/concurrency/lock_table.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/concurrency/lock_table.blood)
- [`simpledb/tx/recovery/recovery_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/recovery/recovery_mgr.blood)
- [`simpledb/tx/recovery/log_record.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/recovery/log_record.blood)
- [`simpledb/tx/recovery/set_int_record.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/recovery/set_int_record.blood)
- [`simpledb/file/block_id.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/block_id.blood)
- [`simpledb/log/log_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/log/log_mgr.blood)
- [`simpledb/buffer/buffer.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/buffer/buffer.blood)
- [`simpledb/buffer/buffer_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/buffer/buffer_mgr.blood)
- [`simpledb/record/record_page.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/record_page.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`simpledb/jdbc/embedded/embedded_connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_connection.blood)

</details>

`simpledb/tx` は、レコード・索引・カタログといった上位層と、ファイル・ログ・バッファからなる [ストレージ層](4-Storage-Layer.md) の間にある層です。上位層はブロックの中身を `BufferMgr` から直接読み書きせず、`Transaction` の `pin`、`get_int`、`set_string` などを呼びます。`Transaction` は呼び出しごとに、ブロックのロック、ピン済みバッファの検索、旧値のログ記録を決まった順序で行います。これにより、並行するトランザクションの変更が混ざることを防ぎ、ロールバックやクラッシュの後に変更を取り消せるようにします。

制御は `simpledb/server/simple_db.blood:SimpleDB.new_tx` から入ります。得られた `Transaction` は、プランやスキャンの関数に `mut tx` 引数として渡されていきます。出口は `commit` か `rollback` で、変更済みページと終了レコードをディスクに書いてからロックとピンを手放します。既存のデータベースを開くときだけは、利用者のトランザクションより先に `Transaction.recover` が走り、前回終わらなかったトランザクションを取り消します。

## コンポーネント

- [5.1 トランザクションの操作と寿命](5-Transactions/5.1-Transaction-Lifecycle.md) — 窓口となる `Transaction` の全操作と、`new` から `close` / `abandon` までの状態の変化。ピンを記録する `BufferList` と、共有状態を束ねる `TxStatics` も扱います。
- [5.2 ロックと並行性制御](5-Transactions/5.2-Locking-And-Concurrency-Control.md) — トランザクションごとの `ConcurrencyMgr` と全体で 1 つの `LockTable`。共有(S)/排他(X)ロックの許可規則、最長 10 秒の待機、デッドロック時の挙動を説明します。
- [5.3 ログレコードとリカバリ](5-Transactions/5.3-Log-Records-And-Recovery.md) — `RecoveryMgr` と 6 種類のログレコード。コミット、ロールバック、起動時のリカバリの手順と、旧値だけを記録する undo-only 方式の根拠を説明します。

## サブシステム図

```mermaid
flowchart TD
    subgraph UP["上位層"]
        SDB["server/simple_db.blood"]
        CONN["jdbc/embedded/embedded_connection.blood"]
        REC["record/record_page.blood"]
        BT["index/btree/bt_page.blood"]
    end
    subgraph TXP["simpledb/tx"]
        TX["transaction.blood"]
        ST["tx_statics.blood"]
        BL["buffer_list.blood"]
        CM["concurrency/concurrency_mgr.blood"]
        LT["concurrency/lock_table.blood"]
        RM["recovery/recovery_mgr.blood"]
        LR["recovery/log_record.blood"]
    end
    subgraph SL["ストレージ層"]
        BM["buffer/buffer_mgr.blood"]
        LM["log/log_mgr.blood"]
        FM["file/file_mgr.blood"]
    end
    CONN -->|"new_tx"| SDB
    SDB -->|"new, recover, commit"| TX
    CONN -->|"commit, rollback, close"| TX
    REC -->|"pin, get, set"| TX
    BT -->|"pin, get, set, append"| TX
    TX -->|"採番"| ST
    ST -->|"保持"| LT
    TX -->|"s_lock, x_lock, release"| CM
    CM -->|"未取得のロックだけ要求"| LT
    TX -->|"ピンの記録と検索"| BL
    BL -->|"pin, unpin"| BM
    TX -->|"ページの読み書き"| BM
    TX -->|"旧値の記録, commit, rollback, recover"| RM
    RM -->|"flush_all, 旧値の読み取り"| BM
    RM -->|"追記, flush, 逆順の走査"| LM
    RM -->|"復元と undo"| LR
    LR -->|"undo: 旧値を set"| TX
    TX -->|"size, append"| FM
    BM -->|"ページより先に flush"| LM
    BM -->|"ブロックの読み書き"| FM
    LM -->|"ログブロックの読み書き"| FM
```

`recovery/log_record.blood` から `transaction.blood` に戻る矢印があるのは、undo もトランザクションの公開操作でページを書き戻すためです。`recovery/log_record.blood` はレコードの種別ごとに、同じディレクトリの `set_int_record.blood` などへ処理を振り分けます。

## データフロー

### 開始・更新・コミット

```mermaid
sequenceDiagram
    participant C as "上位層"
    participant T as "Transaction"
    participant CM as "ConcurrencyMgr"
    participant RM as "RecoveryMgr"
    participant BM as "BufferMgr"
    participant LM as "LogMgr"
    C->>T: new(fm, lm, bm, statics)
    T->>RM: new(txnum, lm)
    RM->>LM: START を追記
    C->>T: pin(blk)
    T->>BM: BufferList を通して pin(blk)
    C->>T: set_int(blk, offset, val, true)
    T->>CM: x_lock(locktbl, blk)
    T->>RM: set_int(lm, bm, buff, offset)
    RM->>LM: 旧値を SETINT として追記
    LM-->>T: LSN
    T->>BM: set_int の後に set_modified(txnum, lsn)
    C->>T: commit()
    T->>RM: commit(lm, bm)
    RM->>BM: flush_all(txnum)
    BM->>LM: flush(lsn) の後にページを書く
    RM->>LM: COMMIT を追記して flush
    T->>CM: release(locktbl)
    T->>BM: unpin_all
```

1. **開始。** `simpledb/tx/transaction.blood:Transaction.new` が `simpledb/tx/tx_statics.blood:TxStatics.next_tx_number` で番号を取り、`simpledb/tx/recovery/recovery_mgr.blood:RecoveryMgr.new` が START レコードをログに追記します。
2. **ピン。** `simpledb/tx/transaction.blood:Transaction.pin` がブロックをバッファに載せ、そのバッファ番号を `simpledb/tx/buffer_list.blood:BufferList` に記録します。この段階ではロックを取りません。ピンしていないブロックの読み書きは失敗します。
3. **読み取り。** `simpledb/tx/transaction.blood:Transaction.get_int` は S ロックを取ってから、ピン済みバッファの値を返します。
4. **更新。** `simpledb/tx/transaction.blood:Transaction.set_int` は、X ロック、旧値のログ記録、ページの変更、`set_modified` の順に進みます。`set_modified` は、変更したトランザクションの番号と LSN をバッファに付けます。
5. **コミット。** `simpledb/tx/recovery/recovery_mgr.blood:RecoveryMgr.commit` が、変更済みバッファの書き出し、COMMIT レコードの追記、ログの `flush` をこの順に行います。それが成功してから、`Transaction.commit` がロックとピンを手放します。

### ロールバック

1. `simpledb/tx/transaction.blood:Transaction.rollback` は、undo に使う空きバッファを確保するため、先にピンをすべて外します。ロックは持ったままです。
2. `simpledb/tx/recovery/recovery_mgr.blood:do_rollback` がログを新しい順に読み、自分の番号のレコードを START まで undo します。`simpledb/tx/recovery/set_int_record.blood:SetIntRecord.undo` は `pin`、`set_int(..., false)`、`unpin` で旧値を書き戻します。
3. `RecoveryMgr.rollback` がバッファの書き出し、ROLLBACK レコードの追記、ログの `flush` を行います。
4. undo の成否にかかわらず、ロックとピンを解放します。失敗した場合は ROLLBACK レコードが残らないので、次のリカバリが取り消しを完了させます。

### 起動時のリカバリ

1. `SimpleDB.new` か `SimpleDB.with_options` で既存のデータベースを開くと、`simpledb/server/simple_db.blood:initialize` がトランザクションを 1 つ作り、`Transaction.recover` を呼びます。デバッグ用の `SimpleDB.new_basic` はリカバリを行いません。
2. `simpledb/tx/recovery/recovery_mgr.blood:do_recover` がログを新しい順に読み、レコードごとに `simpledb/tx/recovery/recovery_mgr.blood:recovery_step` の判断に従います。COMMIT か ROLLBACK があるトランザクションは飛ばし、それ以外の変更を undo して、CHECKPOINT かログの先頭で止まります。
3. `RecoveryMgr.recover` がバッファを書き出し、CHECKPOINT レコードを書きます。次回のリカバリは、ここより前を読みません。
4. ロックとピンの解放は `recover` ではなく、同じトランザクションの `commit` が行います。`initialize` はカタログを用意した後に `commit` します。

## 共有データ型

### Transaction

上位層の関数から関数へ渡されていく、このサブシステムの窓口です。出典: `simpledb/tx/transaction.blood:Transaction`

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

- `recovery_mgr`、`concur_mgr`、`mybuffers` は、このトランザクション専用の状態です。順に、ログに使う番号、保持中のロック、ピン中のバッファを持ちます。
- `bm`、`fm`、`lm`、`statics` は、全トランザクションが共有するエンジンへの自分用ハンドルです。`Transaction.new` が `share()` で作り、`Transaction.abandon` が閉じます。
- `txnum` は、ログレコードとバッファに付く「変更者」の番号です。
- `finished` は `commit` の成功時、または `rollback` の後に真になります。偽のまま `close` を呼ぶと、先にロールバックを試みます。

### TxStatics

トランザクションをまたいで共有する状態です。出典: `simpledb/tx/tx_statics.blood:TxStatics`、`simpledb/tx/tx_statics.blood:Counters`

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

`locktbl` は全員が競合を調停するロック表です。`counters` は最後に発行したトランザクション番号と一時表番号を持ち、1 を足してから返すので、最初の番号は 1 です。ソースのコメントによると、Java では静的フィールドだったものです。`SimpleDB` が 1 つ持ち、`new_tx` のたびに渡します。

### ConcurrencyMgr と RecoveryMgr

`Transaction` が仕事を任せる 2 つの部品です。出典: `simpledb/tx/concurrency/concurrency_mgr.blood:ConcurrencyMgr`、`simpledb/tx/concurrency/concurrency_mgr.blood:LockKind`、`simpledb/tx/recovery/recovery_mgr.blood:RecoveryMgr`

```blood
pub struct ConcurrencyMgr {
    priv locks: Map<simpledb.file.BlockId, LockKind>
}

@derive(Copy, Eq)
pub enum LockKind { S, X }
```

```blood
@derive(Copy)
pub struct RecoveryMgr {
    priv txnum: i32
}
```

`locks` は、自分がすでに持つロックの記録です。ここにあるロックは `LockTable` に再要求せず、終了時にはこの一覧を使って一括で解放します。`RecoveryMgr` の状態は番号だけで、`Transaction` の `txnum` と同じ値です。どちらもロック表、ログ、バッファへの参照を持たず、呼び出しごとに引数で受け取ります。ページを書き戻す `rollback` と `recover` だけは、`mut tx` 全体を受け取ります。

### BlockId

ロック、ピン、ログレコードのすべてが対象を指すのに使う鍵です。出典: `simpledb/file/block_id.blood:BlockId`

```blood
@derive(Eq, Hash)
pub struct BlockId {
    priv filename: str
    priv blknum: i32
}
```

ロックの単位はレコードではなくブロックです。ブロック番号 -1 は実在のブロックを指さず、ファイルの長さを守るロックの鍵として `size` と `append` が使います(`simpledb/tx/transaction.blood:END_OF_FILE`)。

## 主要な設計判断

- **トランザクションは保持せず、渡す。** Java 版ではスキャン、ページ、プランが `tx` への参照を持ちますが、ここでは所有者が 1 つで、ページに触れる関数が毎回 `mut tx` を受け取ります。`docs/DESIGN.md` 4.1 節は、代案の `Shared<Mutex<Transaction>>` を退けた理由として、スキャンやプランがすべて linear になることと、`Mutex` が再入で停止することを挙げています。
- **`linear` な型で後始末を強制する。** `Transaction` は `close` か `abandon` で必ず手放します。`docs/DESIGN.md` 4.1 節によると、linear な型の `close` を忘れるとコンパイルエラーになります。`commit` や `rollback` だけではオブジェクトの寿命は終わりません。
- **ロックは終了まで持ち、個別には手放さない。** 解放の入口は `simpledb/tx/concurrency/concurrency_mgr.blood:ConcurrencyMgr.release` だけです。コミットではディスクへの書き出しの後、ロールバックでは undo の後に解放するので、これらが成功する限り、他のトランザクションが未確定の値を読むことはありません。例外は `Transaction.abandon` で、クラッシュを模擬するために undo なしでロックを手放します。
- **リカバリは undo-only。** 更新レコードは旧値だけを持ち、やり直し(redo)はしません。これは 2 つの順序に支えられています。`simpledb/buffer/buffer.blood:Buffer.flush` がページより先にログを書くことと、`RecoveryMgr.commit` が COMMIT より先に変更済みページを書くことです。
- **チェックポイントは起動時にだけ書く。** CHECKPOINT レコードを書くのは `RecoveryMgr.recover` だけです。これより前を読まなくてよいのは、他のトランザクションが動いていないときに書くからです。`Transaction.recover` のコメントは起動時に実行すると定めていますが、実行時の検査はありません。
- **失敗しても自動ではロールバックしない。** ロック待ちの時間切れ(`.LockAbort`)やバッファ不足(`.BufferAbort`)の後も、取得済みのロックは残ります。呼び出し側が `rollback` か `close` を呼ぶ必要があり、組み込み JDBC 層では `simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.fail_with` がこれを行います。デッドロックの検出はなく、時間切れだけが解消の手段です。
- **ログに残らない変更がある。** `ok_to_log` に `false` を渡した書き込みは、ロールバックで戻りません。使うのは undo 自身と、`simpledb/record/record_page.blood:RecordPage.format` のような新しいブロックの初期化です。`append` で伸びたファイルも縮みません。
- **判断の規則はモデル検査と共用する。** ロックの遷移規則(`simpledb/tx/concurrency/lock_table.blood:LockValue`)と `recovery_step` は、入出力のない関数に切り出されています。`docs/DESIGN.md` 15 節によると、モデルはこれらの実コードを直接呼び、小さな範囲(2〜3 トランザクション、2 ブロック)で全状態を調べています。同じ節は、ブロックが途中まで書かれるディスクではリカバリが正しく働かないことなど、保証の範囲外も挙げています。

隣接する層は [4 ストレージ層](4-Storage-Layer.md)、[6 レコードとカタログ](6-Records-And-Catalog.md)、[11 クライアントインタフェースとサーバー](11-Client-Interface-And-Server.md) を、移植全体の方針は [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) を参照してください。

Sources:

- `docs/DESIGN.md`
- `simpledb/tx/transaction.blood`
- `simpledb/tx/tx_statics.blood`
- `simpledb/tx/buffer_list.blood`
- `simpledb/tx/concurrency/concurrency_mgr.blood`
- `simpledb/tx/concurrency/lock_table.blood`
- `simpledb/tx/recovery/recovery_mgr.blood`
- `simpledb/tx/recovery/log_record.blood`
- `simpledb/tx/recovery/set_int_record.blood`
- `simpledb/file/block_id.blood`
- `simpledb/log/log_mgr.blood`
- `simpledb/buffer/buffer.blood`
- `simpledb/buffer/buffer_mgr.blood`
- `simpledb/record/record_page.blood`
- `simpledb/server/simple_db.blood`
- `simpledb/jdbc/embedded/embedded_connection.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
