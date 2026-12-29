# 実体化と高度な演算子

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/materialize/temp_table.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/temp_table.blood)
- [`simpledb/materialize/materialize_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/materialize_plan.blood)
- [`simpledb/materialize/sort_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/sort_plan.blood)
- [`simpledb/materialize/sort_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/sort_scan.blood)
- [`simpledb/materialize/record_comparator.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/record_comparator.blood)
- [`simpledb/materialize/group_by_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/group_by_plan.blood)
- [`simpledb/materialize/group_by_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/group_by_scan.blood)
- [`simpledb/materialize/aggregation_fn.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/aggregation_fn.blood)
- [`simpledb/materialize/merge_join_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/merge_join_plan.blood)
- [`simpledb/materialize/merge_join_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/merge_join_scan.blood)
- [`simpledb/multibuffer/multibuffer_product_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/multibuffer/multibuffer_product_plan.blood)
- [`simpledb/multibuffer/multibuffer_product_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/multibuffer/multibuffer_product_scan.blood)
- [`simpledb/multibuffer/chunk_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/multibuffer/chunk_scan.blood)
- [`simpledb/multibuffer/buffer_needs.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/multibuffer/buffer_needs.blood)
- [`simpledb/plan/plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/plan.blood)
- [`simpledb/plan/query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/query_planner.blood)
- [`simpledb/query/scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/scan.blood)
- [`simpledb/query/update_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/update_scan.blood)
- [`simpledb/query/product_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/product_scan.blood)
- [`simpledb/record/table_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/table_scan.blood)
- [`simpledb/opt/table_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/table_planner.blood)
- [`simpledb/opt/heuristic_query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/heuristic_query_planner.blood)
- [`simpledb/parse/lexer.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/lexer.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`simpledb/file/file_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/file/file_mgr.blood)
- [`tools/blood/operators_main.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/blood/operators_main.blood)

</details>

このセクションは、途中結果を一時表に書き出してから処理する演算子を扱います。対象は `simpledb/materialize` と `simpledb/multibuffer` の 2 パッケージで、実体化、整列、グループ化と集約、マージ結合、マルチバッファ直積の 5 つの演算子があります。選択や射影のように入力を 1 行ずつ通すのではなく、`open` の中で入力を最後まで読み、整列済みの列や読み直せるコピーを作ってから行を返します。

入口は、ほかの演算子と同じ `simpledb/plan/plan.blood:Plan.open` です。下位の `Plan` を開いて入力を受け取り、`Transaction` を通して一時表を読み書きし、結果を `simpledb/query/scan.blood:Scan` として呼び出し側に返します。ただし、SQL からの使われ方には大きな差があります。プランナーが組み立てるのはマルチバッファ直積と、その左側を包む実体化だけで、それもヒューリスティックプランナーを選んだ場合に限られます。整列、グループ化、マージ結合を選ぶプランナーは無く、Blood のコードから直接組み立てて使います。

## コンポーネント

- [10.1 一時表と実体化](10-Materialization-And-Advanced-Operators/10.1-Temp-Tables-And-Materialization.md) — カタログに載らない作業用の表 `TempTable` と、下位プランの全行をそこへ写す `MaterializePlan`。ほかの 4 ページの土台になります。
- [10.2 外部マージソート](10-Materialization-And-Advanced-Operators/10.2-Merge-Sort.md) — 入力を整列済みのラン(一時表)に分け、2 本以下になるまでマージする `SortPlan` と、最後のマージを読みながら行う `SortScan`。
- [10.3 グループ化と集約関数](10-Materialization-And-Advanced-Operators/10.3-Grouping-And-Aggregation.md) — 整列した入力を先頭から読み、同じ値が続く区間ごとに件数(`CountFn`)と最大値(`MaxFn`)を求める `GroupByPlan` / `GroupByScan`。
- [10.4 マージ結合](10-Materialization-And-Advanced-Operators/10.4-Merge-Join.md) — 両入力を結合フィールドで整列し、並行に読み進めて等しい組を返す `MergeJoinPlan` / `MergeJoinScan`。
- [10.5 マルチバッファ直積](10-Materialization-And-Advanced-Operators/10.5-Multibuffer-Product.md) — 右側の一時表を数ブロックずつまとめてバッファに固定し、左側の走査回数をチャンク数に抑える `MultibufferProductPlan` / `MultibufferProductScan`。

## サブシステム図

```mermaid
flowchart TD
    HQ["simpledb/opt (HeuristicQueryPlanner, TablePlanner)"] -->|"直積を組み立てる"| MB
    OM["tools/blood/operators_main.blood"] -->|"プランを直接組み立てる"| PL
    PL["simpledb/plan/plan.blood (Plan.open)"] -->|"open"| MP
    PL -->|"open"| SO
    PL -->|"open"| GB
    PL -->|"open"| MJ
    PL -->|"open"| MB
    GB["group_by_plan.blood"] -->|"1 本の SortPlan"| SO
    MJ["merge_join_plan.blood"] -->|"左右 2 本の SortPlan"| SO
    MB["multibuffer_product_plan.blood"] -->|"左側を包む"| MP
    MB -->|"右側を写す"| TT
    SO["sort_plan.blood"] -->|"ラン 1 本につき 1 つ"| TT
    MP["materialize_plan.blood"] -->|"全行を写す"| TT
    TT["temp_table.blood"] -->|"TableScan として開く"| TS["simpledb/record/table_scan.blood"]
    TS -->|"ページの読み書き"| TX["simpledb/tx/transaction.blood"]
    TX --> FM["simpledb/file/file_mgr.blood"]
    SO -->|"SortScan"| SC["simpledb/query/scan.blood (Scan)"]
    GB -->|"GroupByScan"| SC
    MJ -->|"MergeJoinScan"| SC
    MB -->|"MultibufferProductScan"| SC
```

上から下へプランが下位の部品を使い、`Scan` に集まる矢印が呼び出し側へ返る結果です。`MaterializePlan` は専用のスキャンを持たず、一時表の `TableScan` をそのまま返すので、図では `temp_table.blood` を経由します。`TempTable` に依存しない演算子は、この中にはありません。

## データフロー

### 整列を土台にする経路

`SortPlan`、`GroupByPlan`、`MergeJoinPlan` は、整列のコードを共有します。

1. `simpledb/plan/plan.blood:Plan.open` が、バリアントに応じて `SortPlan.open`、`GroupByPlan.open`、`MergeJoinPlan.open` のどれかを呼びます。
2. `simpledb/materialize/sort_plan.blood:SortPlan.open_sort_scan` が下位プランを開きます。`simpledb/materialize/sort_plan.blood:split_into_runs` は、次のレコードが直前より小さくなるたびに新しい `TempTable` へ切り替え、昇順の並びごとに 1 本のランを作ります。
3. ランが 3 本以上ある間、`simpledb/materialize/sort_plan.blood:do_a_merge_iteration` が 2 本ずつマージし、結果をそのつど新しい一時表に書きます。
4. 残った 1〜2 本のランを `simpledb/materialize/sort_scan.blood:SortScan.new` が開きます。最後のマージは一時表に書かず、`simpledb/materialize/sort_scan.blood:SortScan.next` が 1 行ずつ行います。
5. グループ化では、`simpledb/materialize/group_by_scan.blood:GroupByScan.next` がこのスキャンを次のグループの先頭まで読み進め、途中の行を集約関数に渡します。
6. マージ結合では、`simpledb/materialize/merge_join_scan.blood:MergeJoinScan.next` が左右のうち小さい側を進めます。左側の次の行も同じ値なら、`simpledb/materialize/sort_scan.blood:SortScan.save_position` で覚えておいた右側のグループの先頭へ、`simpledb/materialize/sort_scan.blood:SortScan.restore_position` で戻ります。

### SQL からマルチバッファ直積に届く経路

`simpledb/server/simple_db.blood:Options` で `query_planner` に `.Heuristic` を指定すると、`simpledb/plan/query_planner.blood` が問い合わせの計画を `HeuristicQueryPlanner` に渡します。

```mermaid
sequenceDiagram
    participant HQ as "HeuristicQueryPlanner"
    participant TP as "TablePlanner"
    participant MP as "MultibufferProductPlan"
    participant MA as "MaterializePlan"
    participant MS as "MultibufferProductScan"
    HQ->>TP: make_join_plan(current)
    alt どの表にも結合述語が無い
        TP-->>HQ: None
        HQ->>TP: make_product_plan(current)
        TP->>MP: new(current, 選択後の表)
    else 使えるインデックスがある
        TP-->>HQ: IndexJoin を使うプラン
    else 結合述語はあるがインデックスは使えない
        TP->>MP: make_product_plan 経由で new
        TP-->>HQ: 直積に結合述語の Select を重ねたプラン
    end
    MP->>MA: new(左側のプラン)
    Note over HQ,MS: ここまでは計画。以下は Plan.open が呼ばれてから
    MP->>MA: open で左側を一時表へ写す
    MP->>MP: copy_records_from で右側を一時表へ写す
    MP->>MS: new(左のスキャン, 右の表名, レイアウト)
```

図の `MaterializePlan` と `MultibufferProductScan` へのメッセージは、マルチバッファ直積が作られた場合のものです。

1. `simpledb/opt/heuristic_query_planner.blood:HeuristicQueryPlanner.create_plan` は、まだ使っていない表ごとに `simpledb/opt/table_planner.blood:TablePlanner.make_join_plan` を試します。結合できる表が 1 つも無いときだけ、純粋な直積を作ります。
2. `simpledb/opt/table_planner.blood:TablePlanner.make_product_plan` が、これまでのプランを左、選択条件を適用した新しい表を右にして `MultibufferProductPlan` を組み立てます。`simpledb/` の中でこの型を作るのは、ここだけです。
3. `simpledb/multibuffer/multibuffer_product_plan.blood:MultibufferProductPlan.open` が両側を一時表に写します。左は `MaterializePlan.open` が返すスキャンとして、右は表名とレイアウトとして `MultibufferProductScan.new` に渡ります。
4. `simpledb/multibuffer/multibuffer_product_scan.blood:MultibufferProductScan.new` が、その時点の空きバッファ数を `BufferNeeds.best_factor` に渡してチャンクの大きさを決めます。
5. `simpledb/multibuffer/multibuffer_product_scan.blood:MultibufferProductScan.next` は、現在のチャンクとの直積を出し終えるたびに `ChunkScan` を次の範囲へ差し替え、左側を先頭から読み直します。

## 共有データ型

### `Plan` と `Scan`

演算子どうしは、この 2 つの列挙型で結ばれます。どの演算子も下位プランを `Plan` として受け取り、結果を `Scan` として返すので、`operators_main.blood` のように表のプランを直接渡すことも、選択や別の演算子の上に重ねることもできます。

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

出典: `simpledb/plan/plan.blood:Plan`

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

出典: `simpledb/query/scan.blood:Scan`

このセクションのプランは末尾の 5 つです。バリアントは 1 対 1 には対応しません。`Plan.Materialize` を開くと `Scan.Table` が返ります。`Scan.Chunk` には対応するプランが無く、マルチバッファ直積の右側としてだけ現れます。

`Sort`、`MergeJoin`、`GroupBy`、`Chunk`、`MultibufferProduct` のスキャンは読み取り専用です。`insert` や `set_val`、`get_rid` は `simpledb/query/update_scan.blood:not_updatable` のエラーになります。

### `TempTable`

```blood
/// A table that is not registered in the catalog. Its name is `temp` and a number. `FileMgr`
/// deletes such files at the next start.
pub struct TempTable {
    priv tblname: str
    priv layout: simpledb.record.Layout
}
```

出典: `simpledb/materialize/temp_table.blood:TempTable`

- `tblname`: `temp1` のような表名です。行は `tblname` に `.tbl` を付けたファイルにあり、この構造体自体は行を持ちません。
- `layout`: 行の配置です。カタログに登録されないので、開き直すときに頼れるのはこの値だけです。

整列ではラン 1 本が `TempTable` 1 つに当たり、`Vec<TempTable>` として受け渡されます。マルチバッファ直積では、右側の表名とレイアウトを `ChunkScan` に伝えるために使われます。

### `SortPlan`

```blood
/// The plan of a *sort*, by mergesort on temporary tables.
pub struct SortPlan {
    priv p: simpledb.plan.Plan
    priv sch: simpledb.record.Schema
    priv comp: RecordComparator
}
```

出典: `simpledb/materialize/sort_plan.blood:SortPlan`

- `p`: 並べ替える下位プランです。
- `sch`: `p` のスキーマで、すべてのランに共通です。
- `comp`: 整列フィールドを優先順に持つ比較器です。ランの分割、マージ、`SortScan` が同じ比較器を使います。

`GroupByPlan` と `MergeJoinPlan` は、下位プランを `Plan` ではなく `SortPlan` の型で保持します。

```blood
/// The plan of a *groupby*. Sorts its input by the grouping fields.
pub struct GroupByPlan {
    priv p: SortPlan
    priv groupfields: Vec<str>
    priv aggfns: Vec<AggregationFn>
    priv sch: simpledb.record.Schema
}
```

出典: `simpledb/materialize/group_by_plan.blood:GroupByPlan`

```blood
/// The plan of a *mergejoin*: sorts both inputs and merges them.
pub struct MergeJoinPlan {
    priv p1: SortPlan
    priv p2: SortPlan
    priv fldname1: str
    priv fldname2: str
    priv sch: simpledb.record.Schema
}
```

出典: `simpledb/materialize/merge_join_plan.blood:MergeJoinPlan`

どちらも `new` の中で、`groupfields` や `fldname1` / `fldname2` と同じフィールドを整列キーに渡して `SortPlan` を作ります。この一致が、「同じ値の行は隣り合う」というスキャン側の前提を支えています。

### `MaterializePlan` と `MultibufferProductPlan`

```blood
/// The plan of a *materialize*: copies the records of the underlying query to a temporary table.
pub struct MaterializePlan {
    priv srcplan: simpledb.plan.Plan
}
```

出典: `simpledb/materialize/materialize_plan.blood:MaterializePlan`

```blood
/// The plan of a multi-buffer product.
pub struct MultibufferProductPlan {
    /// The left plan, materialized.
    priv lhs: simpledb.plan.Plan
    priv rhs: simpledb.plan.Plan
    priv schema: simpledb.record.Schema
}
```

出典: `simpledb/multibuffer/multibuffer_product_plan.blood:MultibufferProductPlan`

`lhs` には、`new` に渡された左のプランを `.Materialize` で包んだものが入ります。左はチャンクごとに読み直されますが、読み直すのは一時表なので、元のプランが実行されるのは `open` 1 回につき 1 回です。`rhs` は渡されたままで、`open` の中で一時表に写されます。

## 主要な設計判断

- **重い処理は `open` で行う。** 実体化、ランの作成とマージ、直積の両側のコピーは、最初の `next` より前に終わります。プランは結果を保存しないので、同じプランを 2 回開けば、この処理も 2 回行われます。一方、返されたスキャンの `before_first` は一時表を読み直すだけです。
- **見積もりに一時表を作るコストは入らない。** `simpledb/materialize/materialize_plan.blood:materialized_blocks` は、下位プランの出力が何ブロックになるかを計算します。`MaterializePlan` と `SortPlan` の `blocks_accessed` はこの値をそのまま返し、グループ化とマージ結合は `SortPlan` の値を使います。ヒューリスティックプランナーが候補の比較に使うのは `blocks_accessed` ではなく `records_output` です(`simpledb/opt/heuristic_query_planner.blood:Best.offer`)。
- **空の入力の扱いは演算子ごとに違う。** 整列は 0 行を返さず、`SortScan.new` が失敗します。整列を使うグループ化とマージ結合も同じです。実体化は 0 行のスキャンを返します。直積は左が空だと右の行を返します。`docs/DESIGN.md` 9.1 節は、整列、グループ化、直積の挙動を Java 版から残したものとして挙げています。
- **行の順序は保証されないことがある。** 整列は同じ値のとき 2 本目のランを先に取るので、安定ではありません。マルチバッファ直積の出力順は、開いた時点の空きバッファ数で変わります(`docs/DESIGN.md` 9.1 節)。
- **マージ結合は Java 版と動作が違う。** `docs/DESIGN.md` 9.2 節によれば、Java の `MergeJoinScan` は最初の行で必ず失敗し、`SortScan.restorePosition` はどちらのランが現在だったかを忘れます。移植版は両方を直しています。
- **一時表は自分では片付けない。** スキャンの `close` はブロックのピンを外すだけで、ファイルは残ります。消すのは次回起動時の `simpledb/file/file_mgr.blood:FileMgr.new` で、名前が `temp` で始まるファイルをすべて対象にします。利用者が `temp` で始まる表を作ると、それも消えます。
- **SQL の文法にグループ化や整列は無い。** `simpledb/parse/lexer.blood:KEYWORDS` に `group` も `order` もありません。使い方の例は、演算子を直接組み立てて結果を印字する `tools/blood/operators_main.blood:operators` にあります。ただし、マージ結合はこのプログラムにも含まれていません。

関連セクション: [4 ストレージ層](4-Storage-Layer.md)、[5 トランザクション](5-Transactions.md)、[6 レコードとカタログ](6-Records-And-Catalog.md)、[8 クエリ処理とプランニング](8-Query-Processing-And-Planning.md)、[9 インデックス](9-Indexes.md)、[12 用語集](12-Glossary.md)

Sources:

- `docs/DESIGN.md`
- `simpledb/materialize/temp_table.blood`
- `simpledb/materialize/materialize_plan.blood`
- `simpledb/materialize/sort_plan.blood`
- `simpledb/materialize/sort_scan.blood`
- `simpledb/materialize/record_comparator.blood`
- `simpledb/materialize/group_by_plan.blood`
- `simpledb/materialize/group_by_scan.blood`
- `simpledb/materialize/aggregation_fn.blood`
- `simpledb/materialize/merge_join_plan.blood`
- `simpledb/materialize/merge_join_scan.blood`
- `simpledb/multibuffer/multibuffer_product_plan.blood`
- `simpledb/multibuffer/multibuffer_product_scan.blood`
- `simpledb/multibuffer/chunk_scan.blood`
- `simpledb/multibuffer/buffer_needs.blood`
- `simpledb/plan/plan.blood`
- `simpledb/plan/query_planner.blood`
- `simpledb/query/scan.blood`
- `simpledb/query/update_scan.blood`
- `simpledb/query/product_scan.blood`
- `simpledb/record/table_scan.blood`
- `simpledb/opt/table_planner.blood`
- `simpledb/opt/heuristic_query_planner.blood`
- `simpledb/parse/lexer.blood`
- `simpledb/server/simple_db.blood`
- `simpledb/file/file_mgr.blood`
- `tools/blood/operators_main.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
