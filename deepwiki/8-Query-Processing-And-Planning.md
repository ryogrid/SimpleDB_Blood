# クエリ処理とプランニング

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/plan/plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/plan.blood)
- [`simpledb/plan/planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/planner.blood)
- [`simpledb/plan/query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/query_planner.blood)
- [`simpledb/plan/update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/update_planner.blood)
- [`simpledb/plan/basic_query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/basic_query_planner.blood)
- [`simpledb/plan/better_query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/better_query_planner.blood)
- [`simpledb/plan/basic_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/basic_update_planner.blood)
- [`simpledb/plan/table_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/table_plan.blood)
- [`simpledb/plan/select_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/select_plan.blood)
- [`simpledb/plan/project_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/project_plan.blood)
- [`simpledb/plan/product_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/product_plan.blood)
- [`simpledb/plan/optimized_product_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/optimized_product_plan.blood)
- [`simpledb/query/scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/scan.blood)
- [`simpledb/query/update_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/update_scan.blood)
- [`simpledb/query/select_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/select_scan.blood)
- [`simpledb/query/project_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/project_scan.blood)
- [`simpledb/query/product_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/product_scan.blood)
- [`simpledb/query/constant.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/constant.blood)
- [`simpledb/query/expression.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/expression.blood)
- [`simpledb/query/term.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/term.blood)
- [`simpledb/query/predicate.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/predicate.blood)
- [`simpledb/opt/heuristic_query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/heuristic_query_planner.blood)
- [`simpledb/opt/table_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/table_planner.blood)
- [`simpledb/index/planner/index_select_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/planner/index_select_plan.blood)
- [`simpledb/index/planner/index_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/planner/index_update_planner.blood)
- [`simpledb/materialize/materialize_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/materialize/materialize_plan.blood)
- [`simpledb/multibuffer/multibuffer_product_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/multibuffer/multibuffer_product_plan.blood)
- [`simpledb/metadata/stat_info.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/stat_info.blood)
- [`simpledb/metadata/stat_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/stat_mgr.blood)
- [`simpledb/parse/parser.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/parser.blood)
- [`simpledb/parse/query_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/query_data.blood)
- [`simpledb/parse/update_cmd.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/update_cmd.blood)
- [`simpledb/jdbc/embedded/embedded_connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_connection.blood)
- [`simpledb/jdbc/embedded/embedded_statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_statement.blood)
- [`simpledb/jdbc/embedded/embedded_result_set.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_result_set.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`simpledb/system.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/system.blood)
- [`tools/blood/operators_main.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/blood/operators_main.blood)

</details>

このセクションが扱うのは、SQL 文字列を受け取ってから、レコードを 1 件ずつ返す、または書き換えるまでの部分です。中心になるパッケージは `simpledb/plan`(計画)、`simpledb/query`(スキャンと述語)、`simpledb/opt`(ヒューリスティックな最適化)の 3 つです。入口は `simpledb/plan/planner.blood:Planner` で、JDBC 層が SQL 文字列、`MetadataMgr`、現在のトランザクションを渡して呼びます。構文解析は [7 SQL 構文解析](7-SQL-Parsing.md) の `Parser` に、カタログと統計の参照は [6 レコードとカタログ](6-Records-And-Catalog.md) の `MetadataMgr` に任せます。

出口は文の種類で変わります。`select` 文では、`Planner` は実行前の木 `Plan` を返します。呼び出し側がそれを `Plan.open` でスキャンの木 `Scan` に変え、`next` でレコードを進めます。更新文と `create` 文は `Planner.execute_update` の中で最後まで実行され、影響を受けたレコード数だけが返ります。どちらの場合も、ページの読み書きは [5 トランザクション](5-Transactions.md) の `Transaction` を通ります。

## コンポーネント

- [8.1 スキャンと関係代数演算子](8-Query-Processing-And-Planning/8.1-Scans-And-Relational-Operators.md) — レコードを 1 件ずつ取り出すカーソル `Scan` と、基本の実装である `TableScan`、`SelectScan`、`ProjectScan`、`ProductScan`。更新操作もここに載っています。
- [8.2 定数・式・述語](8-Query-Processing-And-Planning/8.2-Constants-Expressions-Predicates.md) — `where` 句を表す `Constant`、`Expression`、`Term`、`Predicate`。レコードの判定、選択率の見積もり、述語の分割を受け持ちます。
- [8.3 プランとコスト見積もり](8-Query-Processing-And-Planning/8.3-Plans-And-Cost-Estimation.md) — 演算の木 `Plan` と、ブロックアクセス数、出力レコード数、異なり値数の 3 つの見積もり。
- [8.4 Planner と基本クエリプランナー](8-Query-Processing-And-Planning/8.4-Planner-And-Basic-Query-Planners.md) — SQL の受付窓口 `Planner` と、`from` 句の順に直積を積む `Basic`、直積ごとに左右を選ぶ `Better`。ビューの展開も扱います。
- [8.5 ヒューリスティッククエリプランナー](8-Query-Processing-And-Planning/8.5-Heuristic-Query-Planner.md) — 出力レコード数の見積もりが最小の表から結合していく `HeuristicQueryPlanner` と、表ごとに索引の利用を決める `TablePlanner`。
- [8.6 更新プランナーとインデックス保守](8-Query-Processing-And-Planning/8.6-Update-Planners.md) — 更新文を実行する `BasicUpdatePlanner` と、索引も合わせて更新する `IndexUpdatePlanner`。

## サブシステム図

```mermaid
flowchart TD
    EC["simpledb/jdbc/embedded"] -->|"SQL 文字列"| PL["plan/planner.blood<br/>Planner"]
    PL --> PA["simpledb/parse<br/>Parser"]
    PL -->|"QueryData"| QP["plan/query_planner.blood<br/>QueryPlanner"]
    PL -->|"UpdateCmd の中身"| UP["plan/update_planner.blood<br/>UpdatePlanner"]
    QP -->|".Basic"| BQ["plan/basic_query_planner.blood"]
    QP -->|".Better"| TQ["plan/better_query_planner.blood"]
    QP -->|".Heuristic"| HQ["simpledb/opt"]
    UP -->|".Basic"| BU["plan/basic_update_planner.blood"]
    UP -->|".Index"| IU["index/planner/index_update_planner.blood"]
    BQ --> PN["plan/plan.blood<br/>Plan"]
    TQ --> PN
    HQ --> PN
    BU --> PN
    IU --> PN
    PN -->|"表の定義と統計"| MD["simpledb/metadata<br/>MetadataMgr"]
    PN -->|"open"| SC["query/scan.blood<br/>Scan"]
    SC --> PR["query/predicate.blood<br/>Predicate"]
    SC --> OP["simpledb/index<br/>simpledb/materialize<br/>simpledb/multibuffer"]
    SC --> TS["record/table_scan.blood<br/>TableScan"]
    TS --> TX["tx/transaction.blood<br/>Transaction"]
```

図では主な流れだけを示しました。このほかに、`query_planner.blood` はビュー定義を、`simpledb/opt` は索引の一覧を `MetadataMgr` に直接問い合わせます。更新プランナーは `create` 文を `MetadataMgr` に渡し、`IndexUpdatePlanner` は索引も直接書き換えます。`simpledb/index` などの演算子も、最終的には `Transaction` を通してページに触れます。

## データフロー

### select 文

```mermaid
sequenceDiagram
    participant ST as "EmbeddedStatement"
    participant PL as "Planner"
    participant PS as "Parser"
    participant QP as "QueryPlanner"
    participant MD as "MetadataMgr"
    participant RS as "EmbeddedResultSet"
    participant PN as "Plan"
    participant SC as "Scan"
    ST->>PL: create_query_plan(qry, mdm, tx)、EmbeddedConnection 経由
    PL->>PS: query()
    PS-->>PL: QueryData
    PL->>QP: create_plan(data, mdm, tx)
    QP->>MD: ビュー定義、レイアウト、統計
    QP-->>PL: Plan
    PL-->>ST: Plan
    ST->>RS: new(plan, conn)
    RS->>PN: open(tx)
    PN-->>RS: Scan
    RS->>PN: schema()
    loop 利用者が next を呼ぶたび
        RS->>SC: next(tx)
        SC-->>RS: true / false
        RS->>SC: get_int / get_string(tx, fldname)
    end
    RS->>SC: close(tx)
```

1. **受付**: `simpledb/jdbc/embedded/embedded_statement.blood:open_query` が `simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.create_query_plan` を呼び、そこで `MetadataMgr` と現在のトランザクションが添えられます。
2. **解析**: `simpledb/plan/planner.blood:Planner.create_query_plan` が `simpledb/parse/parser.blood:Parser.query` を呼び、フィールド名、表名、述語を持つ `QueryData` を得ます。
3. **計画**: `simpledb/plan/query_planner.blood:QueryPlanner.create_plan` が、選ばれている実装に振り分けます。`Basic` と `Better` は共通の `simpledb/plan/query_planner.blood:plan_nested` で「直積、選択、射影」の順に木を組みます。`Heuristic` は `simpledb/opt/heuristic_query_planner.blood:HeuristicQueryPlanner.create_plan` で、述語を表ごとに分けながら結合順を決めます。
4. **オープン**: `simpledb/jdbc/embedded/embedded_result_set.blood:EmbeddedResultSet.new` が `simpledb/plan/plan.blood:Plan.open` を呼びます。`SelectPlan` や `ProductPlan` は子を先に開き、できたスキャンを包んで返します。末端の `TablePlan` は `TableScan` を作ります。
5. **取り出し**: `simpledb/query/scan.blood:Scan.next` が根から末端へ伝わります。`simpledb/query/select_scan.blood:SelectScan.next` は `simpledb/query/predicate.blood:Predicate.is_satisfied` が真になるまで子を進めます。フィールドの値は、`next` の後で `Scan.get_int` などを呼んで読みます。
6. **終了**: `simpledb/query/scan.blood:Scan.close` が子のスキャンまで閉じ、ブロックのピンを外します。その後 `EmbeddedResultSet.close` がコミットします。

### 更新文と create 文

1. `simpledb/plan/planner.blood:Planner.execute_update` が `simpledb/parse/parser.blood:Parser.update_cmd` を呼び、6 種類の文を表す `simpledb/parse/update_cmd.blood:UpdateCmd` を得ます。
2. `match` で文の種類ごとに、`simpledb/plan/update_planner.blood:UpdatePlanner` の `execute_insert`、`execute_delete`、`execute_modify`、`execute_create_table`、`execute_create_view`、`execute_create_index` のどれかを呼びます。各関数は `.Basic` か `.Index` の実装へ転送します。
3. `insert` は `TablePlan` を、`delete` と `update` は `TablePlan` に `SelectPlan` を重ねたものを開きます(`simpledb/plan/basic_update_planner.blood:selected_table`)。得られたスキャンに対し、`simpledb/query/update_scan.blood` の `insert`、`delete`、`set_val` を呼んでレコードを変えます。`.Index` の実装は、このとき索引レコードも出し入れします。
4. `create` 文は `MetadataMgr` の `create_table`、`create_view`、`create_index` に渡され、結果は `0` です。
5. コミットは呼び出し側の仕事です。`simpledb/jdbc/embedded/embedded_statement.blood:update_and_commit` が成功時にコミットし、失敗時は `EmbeddedStatement.execute_update` が `EmbeddedConnection.fail_with` を通じてロールバックします。

## 共有データ型

### Planner と 2 つの選択肢

```blood
/// Executes SQL statements.
@derive(Copy)
pub struct Planner {
    priv qplanner: QueryPlanner
    priv uplanner: UpdatePlanner
}
```

出典: `simpledb/plan/planner.blood:Planner`

```blood
/// Creates plans for queries. Java has an interface; here the enum lists its implementations. They
/// have no state, so it is also the option that selects one.
@derive(Copy, Eq, Show)
pub enum QueryPlanner {
    Basic
    Better
    Heuristic
}
```

出典: `simpledb/plan/query_planner.blood:QueryPlanner`

```blood
/// Executes update statements. Java has an interface; here the enum lists its implementations. They
/// have no state, so it is also the option that selects one.
@derive(Copy, Eq, Show)
pub enum UpdatePlanner {
    Basic
    Index
}
```

出典: `simpledb/plan/update_planner.blood:UpdatePlanner`

`Planner` が持つのは「どの実装を使うか」という 2 つの値だけです。`qplanner` は `select` 文に、`uplanner` はそれ以外の文に使われます。2 つは独立に選べ、組み合わせの検査はありません。カタログもトランザクションも持たないので、呼び出しのたびに引数で受け取ります。

### Plan: 実行前の木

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

どの変種にも共通する関数は 5 つです。

| 関数 | 返すもの |
|---|---|
| `Plan.open` | スキャン。閉じるのは呼び出し側 |
| `Plan.blocks_accessed` | スキャンを最後まで読むときのブロックアクセス数の見積もり |
| `Plan.records_output` | 出力レコード数の見積もり |
| `Plan.distinct_values` | 出力でのフィールドの異なり値数の見積もり |
| `Plan.schema` | 出力のスキーマ |

`Select` や `Product` などの変種は、子の `Plan` をフィールドとして所有します。プランは作った後に変わらず、複数の場所で使うときは `clone` されます。

### Scan: 実行中の木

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

`Plan` と `Scan` の変種は 1 対 1 には対応しません。`OptimizedProduct` は安いと見積もった `ProductPlan` をそのまま開くので、`Scan` 側に専用の変種はありません。`Materialize` のプランは、一時表に書き出した後のテーブルスキャンを返します。逆に、`Chunk` に当たるプランはありません。

スキャンは現在位置という状態を持つので、`before_first`、`next`、`close` は `mut s: Scan` を受け取ります。`set_val` や `insert` などの更新操作は `Table` と `Select` にだけあり、ほかの変種に対しては失敗します(`simpledb/query/update_scan.blood:not_updatable`)。`Select` も子に転送するだけなので、更新できるのは、子をたどった先が `Table` の場合に限られます。

### Predicate: 計画と実行の両方で使う条件

```blood
/// A value stored in the database.
///
/// The derived `==` is Java's `equals`: values of different types are simply not equal.
@derive(Eq)
pub enum Constant {
    Int(i32)
    Str(str)
}
```

出典: `simpledb/query/constant.blood:Constant`

```blood
/// An SQL expression: a constant or a field name.
pub enum Expression {
    Val(Constant)
    Field(str)
}
```

出典: `simpledb/query/expression.blood:Expression`

```blood
/// A comparison between two expressions.
pub struct Term {
    priv lhs: Expression
    priv rhs: Expression
}
```

出典: `simpledb/query/term.blood:Term`

```blood
/// A Boolean combination of terms. SimpleDB knows only `and`.
pub struct Predicate {
    priv terms: Vec<Term>
}
```

出典: `simpledb/query/predicate.blood:Predicate`

`Term` は等値比較だけを表し、`Predicate` は項を `and` でつないだものです。`terms` が空なら常に真です。同じ `Predicate` を 3 つの場面で使います。

- `Parser` が `where` 句から作り、`QueryData`、`DeleteData`、`ModifyData` に入れて渡します。
- プランナーは `reduction_factor` で選択率を見積もり、`select_sub_pred` と `join_sub_pred` で述語を分け、`equates_with_constant` と `equates_with_field` で索引を使える条件を探します。
- `SelectScan` が、`is_satisfied` で現在のレコードを判定します。

## 主要な設計判断

- **インタフェースの代わりに閉じた enum を使います。** `Plan`、`Scan`、`QueryPlanner`、`UpdatePlanner` は実装を列挙した enum で、その関数は振り分けるだけです(`docs/DESIGN.md` 4.2)。演算子を増やすときは、`Plan` と `Scan` に変種を加え、それぞれの `match` に腕を加えます。
- **トランザクションは保持せず、引数で渡します。** スキャンもプランも `tx` を持ちません。ページに触れる可能性のある関数は `mut tx` を受け取ります。理由は `docs/DESIGN.md` 4.1 と [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) にあります。
- **計画中にも表を読むことがあります。** `TablePlan.new` は統計を求め、`StatMgr` は統計が手元に無い場合や、呼び出しが 100 回を超えた場合に表を走査します(`simpledb/metadata/stat_mgr.blood:StatMgr.get_stat_info`)。一方、見積もり関数はファイルを読みません。関数の宣言に、ファイル操作を含む `simpledb.System` の `needs` がないことからも分かります。
- **見積もりは粗く、桁あふれもそのまま比較に使います。** 表の異なり値数は、フィールドによらず `1 + レコード数 / 3` です(`simpledb/metadata/stat_info.blood:StatInfo.distinct_values`)。積と和は折り返し演算で求めるので、値が負になることもあります。
- **既定は `Basic` と `Basic` です。** `simpledb/server/simple_db.blood:Options` で別の実装を選べますが、`SimpleDB.new` は既定値を使います。`Basic` は見積もりを計画に使わず、`from` 句の順に直積を作ります。
- **索引を検索に使うのは `Heuristic` だけです。** 索引に全レコードが登録されているかは確かめません。`BasicUpdatePlanner` は索引を保守せず、`create index` も既存のレコードを登録しないので、`Heuristic` と組み合わせると行が結果から漏れることがあります。索引で検索するなら、更新側は `.Index` にし、索引はデータを入れる前に作ります。
- **ビューを展開するのは `Basic` と `Better` だけです。** 入れ子は 50 段までです(`simpledb/plan/query_planner.blood:MAX_VIEW_DEPTH`)。`Heuristic` はビューの名前も表とみなします。
- **SQL から到達しない演算子があります。** 3 つのクエリプランナーが組み立てるのは、`Table`、`Select`、`Project`、`Product`、`IndexSelect`、`IndexJoin`、`MultibufferProduct` だけです。`OptimizedProduct`、`Materialize`、`Sort`、`GroupBy`、`MergeJoin` はコードから直接作って使います。`tools/blood/operators_main.blood` に、`MergeJoin` を除く 4 つの例があります([10 実体化と高度な演算子](10-Materialization-And-Advanced-Operators.md))。
- **左側が空の直積は、右側の行を返します。** `ProductScan` は左の入力が空でも気づきません(`simpledb/query/product_scan.blood:ProductScan.before_first`)。`docs/DESIGN.md` 9.1 は、これを元の実装から意図的に残した動作としています。空の表を含む結合の結果を見るときは注意が必要です。
- **文の意味は検証しません。** `Planner` のコメントは、検証すべきだが元の実装と同じく行っていないと述べています。存在しないフィールドは、`select` 句なら `ProjectPlan.new` で失敗し、`where` 句なら、`Basic` と `Better` では実行時に値を読むまで見つかりません。

関連するセクション: [9 インデックス](9-Indexes.md)、[11 クライアントインタフェースとサーバー](11-Client-Interface-And-Server.md)、[12 用語集](12-Glossary.md)

Sources:

- `docs/DESIGN.md`
- `simpledb/plan/plan.blood`
- `simpledb/plan/planner.blood`
- `simpledb/plan/query_planner.blood`
- `simpledb/plan/update_planner.blood`
- `simpledb/plan/basic_query_planner.blood`
- `simpledb/plan/better_query_planner.blood`
- `simpledb/plan/basic_update_planner.blood`
- `simpledb/plan/table_plan.blood`
- `simpledb/plan/select_plan.blood`
- `simpledb/plan/project_plan.blood`
- `simpledb/plan/product_plan.blood`
- `simpledb/plan/optimized_product_plan.blood`
- `simpledb/query/scan.blood`
- `simpledb/query/update_scan.blood`
- `simpledb/query/select_scan.blood`
- `simpledb/query/project_scan.blood`
- `simpledb/query/product_scan.blood`
- `simpledb/query/constant.blood`
- `simpledb/query/expression.blood`
- `simpledb/query/term.blood`
- `simpledb/query/predicate.blood`
- `simpledb/opt/heuristic_query_planner.blood`
- `simpledb/opt/table_planner.blood`
- `simpledb/index/planner/index_select_plan.blood`
- `simpledb/index/planner/index_update_planner.blood`
- `simpledb/materialize/materialize_plan.blood`
- `simpledb/multibuffer/multibuffer_product_plan.blood`
- `simpledb/metadata/stat_info.blood`
- `simpledb/metadata/stat_mgr.blood`
- `simpledb/parse/parser.blood`
- `simpledb/parse/query_data.blood`
- `simpledb/parse/update_cmd.blood`
- `simpledb/jdbc/embedded/embedded_connection.blood`
- `simpledb/jdbc/embedded/embedded_statement.blood`
- `simpledb/jdbc/embedded/embedded_result_set.blood`
- `simpledb/server/simple_db.blood`
- `simpledb/system.blood`
- `tools/blood/operators_main.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
