# インデックス

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/index/index.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/index.blood)
- [`simpledb/metadata/index_info.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/index_info.blood)
- [`simpledb/metadata/index_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/index_mgr.blood)
- [`simpledb/metadata/metadata_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/metadata_mgr.blood)
- [`simpledb/index/hash/hash_index.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/hash/hash_index.blood)
- [`simpledb/index/btree/btree_index.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/btree/btree_index.blood)
- [`simpledb/index/btree/btree_dir.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/btree/btree_dir.blood)
- [`simpledb/index/btree/btree_leaf.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/btree/btree_leaf.blood)
- [`simpledb/index/btree/bt_page.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/btree/bt_page.blood)
- [`simpledb/index/planner/index_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/planner/index_update_planner.blood)
- [`simpledb/index/planner/index_select_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/planner/index_select_plan.blood)
- [`simpledb/index/planner/index_join_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/planner/index_join_plan.blood)
- [`simpledb/index/query/index_select_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/query/index_select_scan.blood)
- [`simpledb/index/query/index_join_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/query/index_join_scan.blood)
- [`simpledb/opt/table_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/table_planner.blood)
- [`simpledb/opt/heuristic_query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/heuristic_query_planner.blood)
- [`simpledb/plan/planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/planner.blood)
- [`simpledb/plan/basic_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/basic_update_planner.blood)
- [`simpledb/plan/query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/query_planner.blood)
- [`simpledb/query/constant.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/constant.blood)
- [`simpledb/record/rid.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/rid.blood)
- [`simpledb/record/table_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/table_scan.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)

</details>

インデックスは、フィールドの値からデータレコードの位置(`RID`)を引くための仕組みです。`simpledb/index/index.blood:Index` という 1 つの列挙型の下に、静的ハッシュ(`HashIndex`)と B-tree(`BTreeIndex`)の 2 種類の実装があります。どちらも「検索キーの前に位置付け、`next` で進め、`get_data_rid` で位置を得る」という同じ操作を備え、インデックスレコードを専用のファイルに保存します。

制御は 3 か所から入ります。`create index` 文は定義をカタログ表 `idxcat` に 1 行書きます。更新系の SQL 文は `IndexUpdatePlanner` を通じてインデックスレコードを追加・削除します。問い合わせは `TablePlanner` を通じてインデックス選択またはインデックス結合の計画になります。外へ出ていくのは `RID` で、値の読み出しは、その位置へ移動したデータ表の `TableScan` が行います。ページの読み書きはすべて引数の `Transaction` を通るので、インデックスのファイルもデータ表と同じロックとログの経路に乗ります。

## コンポーネント

- **[9.1 インデックス抽象とカタログ情報](9-Indexes/9.1-Index-Abstraction-And-Catalog.md)** — 実装を振り分ける `Index`、定義を `idxcat` に保存する `IndexMgr`、インデックスを開く処理とコスト見積もりを受け持つ `IndexInfo`。
- **[9.2 静的ハッシュインデックス](9-Indexes/9.2-Static-Hash-Index.md)** — ハッシュ値を 100 で割った余りごとに 1 つの表ファイルを使う `HashIndex`。既定の種類。
- **[9.3 B-tree インデックス](9-Indexes/9.3-B-Tree-Index.md)** — リーフとディレクトリを別ファイルに置く `BTreeIndex`。両者に共通のページ形式と、探索・挿入・分割・削除を扱う。
- **[9.4 インデックス選択とインデックス結合](9-Indexes/9.4-Index-Select-And-Join.md)** — 述語から使えるインデックスを選ぶ `TablePlanner` と、`IndexSelectPlan` / `IndexJoinPlan` およびそのスキャン。

## サブシステム図

矢印は呼び出しまたは値の受け渡しです。`simpledb/` は 2 つ目以降のノードで省略しています。

```mermaid
flowchart TD
    PL["simpledb/plan/planner.blood"] -->|"更新文と create index"| IUP["index/planner/index_update_planner.blood"]
    PL -->|"問い合わせ"| TP["opt/table_planner.blood"]

    IUP -->|"create_index / get_index_info"| IM["metadata/index_mgr.blood"]
    TP -->|"get_index_info"| IM
    IM -->|"IndexInfo.new"| II["metadata/index_info.blood"]
    IUP -->|"IndexInfo.open"| II
    TP -->|"IndexInfo を渡して計画を作る"| IP["index/planner/index_select_plan.blood と index_join_plan.blood"]
    IP -->|"open と見積もり"| II
    IP -->|"Index と TableScan を渡す"| IS["index/query/index_select_scan.blood と index_join_scan.blood"]

    II -->|"種類に応じて作る"| IX["index/index.blood"]
    IUP -->|"insert / delete"| IX
    IS -->|"before_first / next / get_data_rid"| IX

    IX -->|".Hash"| HI["index/hash/hash_index.blood"]
    IX -->|".BTree"| BI["index/btree/btree_index.blood"]
    BI --> BD["index/btree/btree_dir.blood と btree_leaf.blood"]
    BD --> BP["index/btree/bt_page.blood"]

    HI -->|"バケット"| TS["record/table_scan.blood"]
    IM -->|"idxcat"| TS
    IS -->|"move_to_rid(データ表)"| TS
    TS -->|"RecordPage 経由"| TX["tx/transaction.blood"]
    BP -->|"ブロックを直接読み書き"| TX
```

図は、更新プランナーに `.Index`、問い合わせプランナーに `.Heuristic` を選んだ場合の経路です。また、次の中継を省いています。

- `planner.blood` から先の振り分けは、列挙型 `UpdatePlanner` と `QueryPlanner` が行います。問い合わせは、さらに `simpledb/opt/heuristic_query_planner.blood:HeuristicQueryPlanner` を通って `TablePlanner` に届きます。
- `IndexMgr` の呼び出しは、`simpledb/metadata/metadata_mgr.blood:MetadataMgr` が取り次ぎます。
- `IndexUpdatePlanner` は、データ表そのものも `TablePlan` / `SelectPlan` を開いて更新します。

ハッシュと B-tree では、下の層との接し方が違います。ハッシュのバケットは表と同じ形式のファイルなので、`TableScan` にそのまま任せます。B-tree は独自のページ形式 `BTPage` を持ち、`Transaction` を直接使います。

## データフロー

### 定義の登録

1. `simpledb/plan/planner.blood:Planner.execute_update` が `create index` 文を解析し、更新プランナーに渡します。
2. `simpledb/index/planner/index_update_planner.blood:IndexUpdatePlanner.execute_create_index` が `MetadataMgr.create_index` を呼び、`simpledb/metadata/index_mgr.blood:IndexMgr.create_index` がインデックス名・表名・フィールド名を `idxcat` に追加します。`BasicUpdatePlanner` でも同じです。
3. 処理はここで終わります。インデックスのファイルは作られず、表にすでにあるレコードも登録されません。

### 更新時の保守

1. `simpledb/index/planner/index_update_planner.blood:IndexUpdatePlanner.execute_insert` は、先にデータ表へレコードを挿入して `RID` を得ます。続いて `simpledb/metadata/index_mgr.blood:IndexMgr.get_index_info` で、「フィールド名 → `IndexInfo`」のマップを受け取ります。
2. 文に列挙されたフィールドにインデックスがあれば、`simpledb/metadata/index_info.blood:IndexInfo.open` で `Index` を作り、`simpledb/index/index.blood:Index.insert` に値と `RID` を渡して閉じます。
3. `Index.insert` は、`simpledb/index/hash/hash_index.blood:HashIndex.insert` か `simpledb/index/btree/btree_index.blood:BTreeIndex.insert` に振り分けます。どちらも最初に自分の `before_first` を呼び、値に対応するバケットまたはリーフを開いてから書きます。
4. `execute_delete` は、表のすべてのインデックスからレコードの `RID` を消した後、データレコードを消します。`execute_modify` は、対象フィールドのインデックスだけで古い値を `delete` し、新しい値を `insert` します。

### 検索

次の図は、`where F = 定数` の `F` にインデックスがある場合の流れです。

```mermaid
sequenceDiagram
    participant TP as "TablePlanner"
    participant ISP as "IndexSelectPlan"
    participant II as "IndexInfo"
    participant ISS as "IndexSelectScan"
    participant IX as "Index (Hash / BTree)"
    participant DT as "TableScan (データ表)"
    TP->>ISP: IndexSelectPlan.new(p, ii, val)
    Note over TP,ISP: "ここから下は計画を開いた後"
    ISP->>II: open(tx)
    II-->>ISP: Index
    ISP->>ISS: IndexSelectScan.new(ts, idx, val, tx)
    ISS->>IX: before_first(tx, val)
    loop "next が true を返す間"
        ISS->>IX: next(tx)
        IX-->>ISS: true
        ISS->>IX: get_data_rid(tx)
        IX-->>ISS: RID
        ISS->>DT: move_to_rid(tx, rid)
    end
```

1. `simpledb/opt/table_planner.blood:make_index_select` は、マップを順に見て、述語が定数と等しいとしているフィールドのインデックスを 1 つ選びます。コストの比較はせず、最初に見つかったものを使います。
2. `simpledb/index/planner/index_select_plan.blood:IndexSelectPlan.open` が、データ表の `TableScan` と `Index` を開いて `IndexSelectScan` に渡します。
3. `simpledb/index/query/index_select_scan.blood:IndexSelectScan.next` が、`Index.next` → `Index.get_data_rid` → `TableScan.move_to_rid` の順に呼びます。以後のフィールドの読み出しは `TableScan` に対して行います。
4. 結合では、`simpledb/index/query/index_join_scan.blood:IndexJoinScan` が左側のレコードから検索キーを取り、左側が進むたびに `Index.before_first` を呼び直します。

キーから `RID` を得るまでの経路は、種類ごとに次のように分かれます。

| | ハッシュ | B-tree |
|---|---|---|
| 位置付け | `HashIndex.before_first`: `hash_code() % NUM_BUCKETS` のバケットを開く | `BTreeIndex.before_first`: `BTreeDir.search` でリーフ番号を求め、`BTreeLeaf` を開く |
| `next` | バケットを順に読み、`dataval` がキーに等しいレコードで止まる | リーフ内の次のスロットを見る。キーの範囲が終わればオーバーフローブロックを調べる |
| ファイル(名前 `idx` の場合) | `idx<余り>.tbl`。余りは負にもなる | `idxleaf` と `idxdir` |
| ファイルができる時点 | そのバケットを最初に開いたとき | `BTreeIndex.new`、つまりインデックスを開いたとき |

## 共有データ型

### `Index` と `IndexKind`

出典: `simpledb/index/index.blood:Index`、`simpledb/index/index.blood:IndexKind`

```blood
/// A way to find records by the value of one field. Java has an interface; here the enum lists its
/// implementations.
pub enum Index {
    Hash(Box<simpledb.index.hash.HashIndex>)
    BTree(Box<simpledb.index.btree.BTreeIndex>)
}

/// Which implementation new `Index` values use. All indexes of a database must have the same kind,
/// because the catalog does not record it.
@derive(Copy, Eq, Show)
pub enum IndexKind { Hash, BTree }
```

`Index` は**開いたインデックス**で、現在位置を持つ実装を `Box` に入れて所有します。`IndexKind` は**どちらを作るか**を表すだけの値です。`simpledb/server/simple_db.blood:Options` の `index_kind`(既定は `.Hash`)が `IndexMgr` を経て各 `IndexInfo` に入ります。

### `IndexInfo`

出典: `simpledb/metadata/index_info.blood:IndexInfo`

```blood
/// Information about an index: enough to open it, and to estimate the cost of using it.
pub struct IndexInfo {
    priv idxname: str
    priv fldname: str
    priv kind: simpledb.index.IndexKind
    priv idx_layout: simpledb.record.Layout
    priv si: StatInfo
}
```

カタログ、プランナー、インデックス実装の間を渡る値です。

- `idxname` は、実装がファイル名を作るときの前半になります。
- `fldname` は対象フィールドで、`get_index_info` が返すマップのキーと同じです。
- `idx_layout` は**インデックスレコード**のレイアウトで、データ表のものではありません。`IndexInfo.new` が、表のスキーマと `fldname` から作ります。
- `si` は**対象の表**の統計です。`blocks_accessed`、`records_output`、`distinct_values` は、これを元に見積もります。

### インデックスレコードと `RID`

2 種類の実装は、同じ形のインデックスレコードを保存します。`simpledb/metadata/index_info.blood:create_idx_layout` が決める 3 フィールドで、`block` と `id`(どちらも整数)が `RID` の 2 要素、`dataval` が対象フィールドの値です。`dataval` の型と長さは対象フィールドに合わせます。

出典: `simpledb/record/rid.blood:RID`

```blood
/// The identifier of a record in a file: the block number and the slot in that block.
@derive(Copy, Eq)
pub struct RID {
    priv blknum: i32
    priv slot: i32
}
```

`RID` はファイル名を含まないので、どの表の位置かは、一緒に使う `TableScan` が決めます。検索キーと `dataval` の値は `simpledb/query/constant.blood:Constant`(`Int` か `Str`)です。

### `HashIndex` と `BTreeIndex`

出典: `simpledb/index/hash/hash_index.blood:HashIndex`

```blood
/// A static hash index. It has a fixed number of buckets, and each bucket is a table of index
/// records.
pub struct HashIndex {
    priv idxname: str
    priv layout: simpledb.record.Layout
    priv searchkey: Option<simpledb.query.Constant>
    /// The scan of the current bucket, if any.
    priv ts: Option<simpledb.record.TableScan>
}
```

出典: `simpledb/index/btree/btree_index.blood:BTreeIndex`

```blood
/// A B-tree index. The leaves are in one file and the directory in another.
pub struct BTreeIndex {
    priv dir_layout: simpledb.record.Layout
    priv leaf_layout: simpledb.record.Layout
    priv leaftbl: str
    /// The leaf that contains the current search key, if any.
    priv leaf: Option<BTreeLeaf>
    priv rootblk: simpledb.file.BlockId
}
```

現在位置は、ハッシュでは `ts`、B-tree では `leaf` が持ちます。どちらも `before_first` で `.Some` になり、`close` で `.None` に戻ります。`.None` のまま `next` や `get_data_rid` を呼ぶと、停止せずに `DbError` で失敗します。`rootblk` は常にディレクトリファイルのブロック 0 です。

## 主要な設計判断

- **既定の構成ではインデックスは使われない。** `Options` の既定値は、更新も問い合わせも `.Basic` です。`BasicUpdatePlanner` は `create index` を記録しますがインデックスを保守せず、`BasicQueryPlanner` はインデックスを参照しません。使うには `update_planner: .Index` と `query_planner: .Heuristic` の両方が必要です。`.Heuristic` だけを選ぶと、`TablePlanner` が保守されていないインデックスを選ぶことがあり、その場合は結果から行が漏れます。
- **インデックスは後からの更新だけを反映する。** `create index` より前からある行と、`insert` に列挙しなかったフィールドは登録されません(`docs/DESIGN.md` 9.1 節)。一方、`TablePlanner` はインデックスが完全かどうかを調べないので、データを入れる前にインデックスを作る必要があります。
- **種類はデータベース全体で 1 つ。** `idxcat` には種類の列がありません。同じデータベースを別の `index_kind` で開くと別のファイルを見ることになり、システムはこれを検出しません。
- **用途は等値検索だけ。** `Index` には範囲を指定する操作がなく、B-tree の `next` もキーが一致するレコードだけを返します。
- **1 フィールドにつき有効なインデックスは 1 つ。** 同じフィールドに複数あれば、`get_index_info` は最後に読んだものだけを返します。マップの順序は Java の `HashMap` に合わせてあり、どのインデックスが選ばれるかに影響します(`docs/DESIGN.md` 4.6 節)。
- **インタフェースの代わりに閉じた列挙型を使う。** Blood のトレイトには動的ディスパッチがないためです(`docs/DESIGN.md` 2 節、4.2 節)。`Index` の各関数は振り分けだけを行い、処理は実装側のファイルにあります。背景は [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) を参照してください。
- **ハッシュ関数はファイル形式の一部。** バケットのファイル名が Java 版と一致するように、`Constant.hash_code` は Java のハッシュ値を再現し、負の余りもそのまま使います(`docs/DESIGN.md` 8 節)。
- **B-tree はピンを残す。** `BTreeIndex.new` が最初のリーフを作ったときと、`BTPage.split` がブロックを足したときのピンは、トランザクションの終わりまで外れません。既定の 8 バッファでは、1 トランザクションで挿入できる件数が限られます(`docs/DESIGN.md` 9.1 節)。バッファの扱いは [4 ストレージ層](4-Storage-Layer.md) にあります。
- **B-tree には元の実装の誤りへの修正が入っている。** コミットされなかった作成の後始末、ディレクトリの子の選択、オーバーフローブロックの扱いの 4 件です(`docs/DESIGN.md` 9.3 節)。ファイル形式は変わっていません。

関連するセクション: カタログと `TableScan` は [6 レコードとカタログ](6-Records-And-Catalog.md)、ロックとログは [5 トランザクション](5-Transactions.md)、プランナー全体は [8 クエリ処理とプランニング](8-Query-Processing-And-Planning.md)。

Sources:

- `docs/DESIGN.md`
- `simpledb/index/index.blood`
- `simpledb/metadata/index_info.blood`
- `simpledb/metadata/index_mgr.blood`
- `simpledb/metadata/metadata_mgr.blood`
- `simpledb/index/hash/hash_index.blood`
- `simpledb/index/btree/btree_index.blood`
- `simpledb/index/btree/btree_dir.blood`
- `simpledb/index/btree/btree_leaf.blood`
- `simpledb/index/btree/bt_page.blood`
- `simpledb/index/planner/index_update_planner.blood`
- `simpledb/index/planner/index_select_plan.blood`
- `simpledb/index/planner/index_join_plan.blood`
- `simpledb/index/query/index_select_scan.blood`
- `simpledb/index/query/index_join_scan.blood`
- `simpledb/opt/table_planner.blood`
- `simpledb/opt/heuristic_query_planner.blood`
- `simpledb/plan/planner.blood`
- `simpledb/plan/basic_update_planner.blood`
- `simpledb/plan/query_planner.blood`
- `simpledb/query/constant.blood`
- `simpledb/record/rid.blood`
- `simpledb/record/table_scan.blood`
- `simpledb/server/simple_db.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
