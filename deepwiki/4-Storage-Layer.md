# ストレージ層

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/buffer/buffer.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/buffer/buffer.blood)
- [`simpledb/buffer/buffer_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/buffer/buffer_mgr.blood)
- [`simpledb/file/block_id.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/block_id.blood)
- [`simpledb/file/file_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/file_mgr.blood)
- [`simpledb/file/page.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/page.blood)
- [`simpledb/log/log_iterator.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/log/log_iterator.blood)
- [`simpledb/log/log_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/log/log_mgr.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`simpledb/tx/buffer_list.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/buffer_list.blood)
- [`simpledb/tx/recovery/recovery_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/recovery/recovery_mgr.blood)
- [`simpledb/tx/transaction.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/transaction.blood)

</details>

ストレージ層は、データベースディレクトリの中のファイルを固定長ブロックの並びとして扱い、その内容をメモリ上のページとして上位に提供します。3 つの名前空間からなります。`simpledb.file` がブロックの入出力とページ上の値の符号化を、`simpledb.log` がログファイルへの追記と逆順の読み出しを、`simpledb.buffer` がデータブロックのメモリ上への保持を受け持ちます。

この層を直接使うのは、主に [5 トランザクション](5-Transactions.md) です。`Transaction` がロックを取ってからバッファプールを読み書きし、`RecoveryMgr` がログを書き、読み戻します。レコード、インデックス、クエリ処理は `Transaction` を通してこの層に届きます。下側の出口は、ホストのファイルサービス `std.sys.Fs` です。ディスク上のブロックを読み書きするのは `FileMgr` だけで、ログもデータも必ずここを通ります。ロック、コミットの意味、ログレコードの中身、ページ内のスロットの並びは、この層の関心ではありません。

## コンポーネント

- [4.1 ファイル管理とページ形式](4-Storage-Layer/4.1-File-Manager-And-Page.md) — `simpledb/file/file_mgr.blood:FileMgr` がディレクトリの排他ロック、ブロックの読み書き、ファイルの伸長を行い、`simpledb/file/page.blood:Page` が整数と文字列のバイト表現を定める。
- [4.2 ログ管理](4-Storage-Layer/4.2-Log-Manager.md) — `simpledb/log/log_mgr.blood:LogMgr` がログレコードを追記して LSN を返し、要求された LSN までをディスクに書く。`simpledb/log/log_iterator.blood:LogIterator` が新しい順に読み戻す。
- [4.3 バッファプール](4-Storage-Layer/4.3-Buffer-Pool.md) — `simpledb/buffer/buffer_mgr.blood:BufferMgr` が決まった数のバッファにブロックをピンし、ページへのアクセスを仲介し、ログを先に書いてからデータを書き戻す。

## サブシステム図

矢印は呼び出しの向きです。`simple_db.blood` は 3 つのマネージャを作るだけなので点線で示します。

```mermaid
flowchart TD
    SDB["simpledb/server/simple_db.blood"]
    TX["simpledb/tx/transaction.blood"]
    BL["simpledb/tx/buffer_list.blood"]
    RM["simpledb/tx/recovery/recovery_mgr.blood"]

    subgraph STORAGE["ストレージ層"]
        BM["simpledb/buffer/buffer_mgr.blood"]
        BU["simpledb/buffer/buffer.blood"]
        LM["simpledb/log/log_mgr.blood"]
        LI["simpledb/log/log_iterator.blood"]
        FM["simpledb/file/file_mgr.blood"]
        PG["simpledb/file/page.blood"]
    end

    FS["std.sys.Fs"]

    SDB -.->|"new"| FM
    SDB -.->|"new"| LM
    SDB -.->|"new"| BM
    TX -->|"pin / unpin"| BL
    BL -->|"pin / unpin"| BM
    TX -->|"get_int / set_int / set_modified"| BM
    TX -->|"length / append"| FM
    TX -->|"commit / rollback / recover"| RM
    RM -->|"ログレコードの追記 / flush / iterator"| LM
    RM -->|"変更前の値の読み取り / flush_all"| BM
    BM -->|"assign_to_block / flush"| BU
    BU -->|"flush(lsn): データより先"| LM
    BU -->|"write / read"| FM
    BU -->|"contents"| PG
    LM -->|"write / append / read"| FM
    LM -->|"logpage"| PG
    LM -->|"new / next"| LI
    LI -->|"read"| FM
    FM -->|"load / contents"| PG
    FM -->|"read_at / write_at / sync"| FS
```

## データフロー

1. **開く** — `simpledb/server/simple_db.blood:open` が、`FileMgr.new`、`LogMgr.new`、`BufferMgr.new` の順に作ります。`simpledb/file/file_mgr.blood:FileMgr.new` はディレクトリを用意し、`simpledb.log` のロックを取り、名前が `temp` で始まるファイルを消します。`simpledb/log/log_mgr.blood:LogMgr.new` はログの末尾ブロックを読み込むか、最初のブロックを作ります。`simpledb/buffer/buffer_mgr.blood:BufferMgr.new` は空のバッファを並べるだけで、ディスクには触れません。
2. **ブロックをピンする** — `simpledb/tx/transaction.blood:Transaction.pin` から `simpledb/tx/buffer_list.blood:BufferList.pin` を経て `simpledb/buffer/buffer_mgr.blood:BufferMgr.pin` に届きます。目的のブロックがプールにあればそれを使い、なければ最初の未ピンのバッファに読み込みます。追い出すバッファが変更済みなら、`simpledb/buffer/buffer.blood:Buffer.assign_to_block` が先に書き戻します。全バッファがピンされていれば最長 10 秒待ち、空かなければ `BufferAbort` で失敗します。
3. **読む** — `simpledb/tx/transaction.blood:Transaction.get_int` は共有ロックを取り、`BufferList` からバッファの添字を得て、`simpledb/buffer/buffer_mgr.blood:BufferMgr.get_int` を呼びます。ピン済みのブロックなので、ディスクアクセスは起きません。
4. **変更する** — `simpledb/tx/transaction.blood:Transaction.set_int` は、排他ロック、変更前の値のログへの追記、ページの書き換え、`set_modified` による LSN の記録、の順に進みます。この時点では、ログもデータもメモリ上にしかないことがあります。
5. **コミットする** — `simpledb/tx/recovery/recovery_mgr.blood:RecoveryMgr.commit` が `BufferMgr.flush_all` で変更済みのバッファを書き出し、そのあとでコミットレコードを追記して `LogMgr.flush` します。
6. **ファイルを伸ばす** — `simpledb/tx/transaction.blood:Transaction.append` はファイル終端のロックを取り、バッファプールを通らずに `simpledb/file/file_mgr.blood:FileMgr.append` を直接呼びます。
7. **取り消す** — ロールバックとリカバリは `simpledb/log/log_mgr.blood:LogMgr.iterator` でログを新しい順にさかのぼり、変更前の値を書き戻します。詳しくは [5 トランザクション](5-Transactions.md) を参照してください。

変更からコミットまでを、層をまたぐ呼び出しだけに絞って示します。

```mermaid
sequenceDiagram
    participant TX as "Transaction"
    participant RM as "RecoveryMgr"
    participant BM as "BufferMgr"
    participant LM as "LogMgr"
    participant FM as "FileMgr"

    TX->>RM: set_int(lm, bm, buff, offset)
    RM->>BM: get_int(変更前の値), block
    RM->>LM: append(SetIntRecord)
    LM-->>TX: lsn(RecoveryMgr 経由)
    TX->>BM: set_int(buff, offset, val)
    TX->>BM: set_modified(buff, txnum, lsn)
    Note over TX,FM: ここからコミット
    TX->>RM: commit(lm, bm)
    RM->>BM: flush_all(txnum)
    loop このトランザクションが変更したバッファごと
        BM->>LM: flush(lsn)
        opt lsn が last_saved_lsn 以上
            LM->>FM: write(ログの末尾ブロック)
        end
        BM->>FM: write(データブロック)
    end
    RM->>LM: append(CommitRecord)
    RM->>LM: flush(コミットレコードの LSN)
    LM->>FM: write(ログの末尾ブロック)
```

ループ内の呼び出しは、`BufferMgr` のミューテックスの内側で `simpledb/buffer/buffer.blood:Buffer.flush` が行うものです。

## 共有データ型

### `BlockId` — ブロックの名前

```blood
@derive(Eq, Hash)
pub struct BlockId {
    priv filename: str
    priv blknum: i32
}
```

出典: `simpledb/file/block_id.blood:BlockId`

`filename` はデータベースディレクトリの中のファイル名、`blknum` は 0 から数えたブロック番号です。ファイル内のバイト位置は `blknum × ブロックサイズ` になります。等値比較とハッシュを導出しているので、バッファの検索、`BufferList` のキー、ロック表のキーにそのまま使えます。`simpledb/tx/transaction.blood:END_OF_FILE`(`-1`)を番号に持つ `BlockId` は実在のブロックではなく、ファイルの長さを守るロックのキーです。

### `Page` — ブロックまたはログレコードの内容

```blood
pub struct Page {
    priv bb: Vec<u8>
}
```

出典: `simpledb/file/page.blood:Page`

`bb` の長さは作成時に決まります。ブロック用ならブロックサイズ、ログレコード用ならそのレコードの長さです。整数は 4 バイトのビッグエンディアン、文字列は長さの整数に続く US-ASCII バイト列で、オフセットと長さはアクセスのたびに検査されます。どの位置に何があるかを `Page` は知りません。

### 3 つのマネージャ — 共有状態へのハンドル

```blood
pub linear struct FileMgr {
    priv db_directory: str
    priv blocksize: BlockSize
    priv is_new: bool
    priv open_files: std.sync.Shared<std.sync.Mutex<OpenFiles>>
}
```

出典: `simpledb/file/file_mgr.blood:FileMgr`

```blood
pub linear struct LogMgr {
    priv fm: simpledb.file.FileMgr
    priv logfile: str
    priv tail: std.sync.Shared<std.sync.Mutex<LogTail>>
}
```

出典: `simpledb/log/log_mgr.blood:LogMgr`

```blood
pub linear struct BufferMgr {
    priv fm: simpledb.file.FileMgr
    priv lm: simpledb.log.LogMgr
    priv pool: std.sync.Shared<std.sync.Mutex<BufferPool>>
}
```

出典: `simpledb/buffer/buffer_mgr.blood:BufferMgr`

3 つは同じ形をしています。変わらない設定と下位のマネージャのハンドルを直接持ち、可変の状態は `Shared<Mutex<...>>` の中に 1 つだけ置きます。

| 型 | ミューテックスの内側の状態 | 内容 |
|---|---|---|
| `FileMgr` | `simpledb/file/file_mgr.blood:OpenFiles` | 開いたファイルの記述子と、ファイル名からの索引 |
| `LogMgr` | `simpledb/log/log_mgr.blood:LogTail` | ログの末尾ページ、そのブロック、最新の LSN と保存済みの LSN |
| `BufferMgr` | `simpledb/buffer/buffer_mgr.blood:BufferPool` | バッファの配列、未ピンの個数、空きを待つための `Condition` |

`share` は同じ状態を指すハンドルを増やし、`close` は手放します。`BufferMgr` は自分用の `fm` と `lm` のハンドルを、`LogMgr` は自分用の `fm` のハンドルを持つので、ファイルが閉じられるのは最後の `FileMgr` ハンドルがなくなったときです。

> **文書とコードの違い**: `docs/DESIGN.md` 4.1 節の例では `open_files` の中身が `Vec<OpenFile>` ですが、実際のコードでは `OpenFiles` です。

### `Buffer` — プールの 1 要素

```blood
pub struct Buffer {
    priv contents: simpledb.file.Page
    priv blk: Option<simpledb.file.BlockId>
    /// Unsigned, so it cannot get negative. `unpin` has a contract instead.
    priv pins: u32
    priv txnum: i32
    priv lsn: i32
}
```

出典: `simpledb/buffer/buffer.blood:Buffer`

`contents` は `blk` が示すブロックの内容で、ディスク上より新しいことがあります。`pins` が 0 のバッファだけが、別のブロックに割り当て直されます。`txnum` は最後に変更したトランザクションの番号で、`-1` なら書き戻す必要はありません。`lsn` は最後のログ付き変更の LSN で、このバッファを書く前にログをどこまで書くべきかを示します。

### 型を持たない 2 つの値

- **LSN**(`i32`) — `LogMgr.append` が返す通し番号です。開くたびに 0 から数え直し、最初のレコードが 1 になります。ディスクには残りません。`-1` は「ログを取らない変更」を表します。
- **バッファの添字**(`u64`) — `BufferMgr.pin` が返す、プール内の位置です。ピンを持っている間だけ意味があります。

## 主要な設計判断

- **ログが先、データが後。** `simpledb/buffer/buffer.blood:Buffer.flush` は、必ず `lm.flush(b.lsn)` を済ませてから `fm.write` を呼びます。追い出しでもコミットでも、変更済みのページはこの関数を通ってディスクに出ます。先行書き込みログ(WAL)の順序を守る箇所はここ 1 つです。
- **書き込みは毎回同期する。** `FileMgr.write` と `FileMgr.append` は、`simpledb/file/file_mgr.blood:write_block` の中で書いたあとに `Fs.sync(fd, .Stable)` まで行います。呼び出しが成功して戻れば、内容はディスクに届いています。上の順序が意味を持つのはこのためです。
- **`close` は何も書き出さない。** `LogMgr.close` も `BufferMgr.close` も、未保存のログや変更済みのバッファを書きません。永続化は、コミット、ロールバック、リカバリが明示的に行います。
- **ロックの順序は `BufferMgr`、`LogMgr`、`FileMgr`。** 上位のミューテックスを持ったまま下位を呼ぶので、逆順に取ってはいけません(`docs/DESIGN.md` 4.1 節)。ミューテックスはマネージャごとに 1 つで、入出力の間も保持されます。バッファを入れ替えている間は、プール全体へのアクセスが待たされます。
- **参照ではなく添字を渡す。** バッファの実体は `BufferMgr` のミューテックスの外に出ません。`BufferMgr.get_int` や `BufferMgr.set_int` は、添字を受け取り、1 回のアクセスごとにミューテックスを取ります。ページを変えたら `set_modified` も呼ぶのは、呼び出し側の義務です。
- **同じディレクトリは一度に 1 回しか開けない。** `FileMgr.new` が `simpledb.log` にアドバイザリロックを取り、2 回目は同じプロセスからでも失敗します。同じデータベースを別のタスクで使うには、開き直さずに `share` します。
- **ファイル末尾より先を読んでも失敗しない。** `FileMgr.read` はページの以前の内容を残します。どのバッファが選ばれるかが結果に見えうるので、置換方針(先頭の未ピンバッファ)も移植元から変えていません(`docs/DESIGN.md` 9.1 節)。
- **ディスク形式は移植元と同じ。** 既定のブロックサイズは 400 バイト、バッファ数は 8 で、`simpledb/server/simple_db.blood:Options` で変えられます(`docs/DESIGN.md` 8 節)。
- **ブロックは丸ごと書かれると仮定している。** 途中まで書かれたブロックがあると、リカバリは正しく働きません。ディレクトリも同期しないため、作ったばかりのファイルが電源断で失われることがあります(`docs/DESIGN.md` 15 節)。

ハンドル、`linear` 型、`needs` / `fails` の読み方は [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) に、用語は [12 用語集](12-Glossary.md) にあります。ページの上に組み立てられるスロットの並びは [6 レコードとカタログ](6-Records-And-Catalog.md) で説明します。

Sources:

- `docs/DESIGN.md`
- `simpledb/buffer/buffer.blood`
- `simpledb/buffer/buffer_mgr.blood`
- `simpledb/file/block_id.blood`
- `simpledb/file/file_mgr.blood`
- `simpledb/file/page.blood`
- `simpledb/log/log_iterator.blood`
- `simpledb/log/log_mgr.blood`
- `simpledb/server/simple_db.blood`
- `simpledb/tx/buffer_list.blood`
- `simpledb/tx/recovery/recovery_mgr.blood`
- `simpledb/tx/transaction.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
