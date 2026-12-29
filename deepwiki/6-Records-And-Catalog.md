# レコードとカタログ

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/metadata/metadata_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/metadata_mgr.blood)
- [`simpledb/metadata/table_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/table_mgr.blood)
- [`simpledb/metadata/view_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/view_mgr.blood)
- [`simpledb/metadata/stat_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/stat_mgr.blood)
- [`simpledb/metadata/stat_info.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/stat_info.blood)
- [`simpledb/metadata/index_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/index_mgr.blood)
- [`simpledb/metadata/index_info.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/index_info.blood)
- [`simpledb/record/schema.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/schema.blood)
- [`simpledb/record/layout.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/layout.blood)
- [`simpledb/record/rid.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/rid.blood)
- [`simpledb/record/record_page.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/record_page.blood)
- [`simpledb/record/table_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/table_scan.blood)
- [`simpledb/tx/transaction.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/transaction.blood)
- [`simpledb/plan/table_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/table_plan.blood)
- [`simpledb/plan/query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/query_planner.blood)
- [`simpledb/plan/basic_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/basic_update_planner.blood)
- [`simpledb/opt/table_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/table_planner.blood)
- [`simpledb/query/scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/scan.blood)
- [`simpledb/index/index.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/index.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)

</details>

このサブシステムは、ブロックとバイト位置を指定して整数や文字列を読み書きするトランザクション層と、「テーブル」や「フィールド」を単位に考える SQL 処理との間をつなぎます。名前空間は 2 つあります。`simpledb.record` は、固定長スロットの並びとしてレコードをブロックに詰め、`TableScan` というカーソルでファイル全体を 1 本のレコード列に見せます。`simpledb.metadata` は、テーブル、ビュー、インデックスの定義をカタログテーブルに保存し、プランナーに `Layout`、ビュー定義、`IndexInfo`、`StatInfo` として返します。カタログの読み書きにも `TableScan` を使うので、`simpledb.metadata` は `simpledb.record` の上に載っています。

主な利用者はプランナーです。プランナーは `simpledb/metadata/metadata_mgr.blood:MetadataMgr` に定義と統計を尋ね、得た `Layout` で `simpledb/record/table_scan.blood:TableScan` を開いてレコードを読み書きします。出ていく先は 1 つで、ページへのアクセスはすべて引数の `mut tx: simpledb.tx.Transaction` を通ります。ロック、ログ、バッファの管理は [5 トランザクション](5-Transactions.md) と [4 ストレージ層](4-Storage-Layer.md) の担当です。

## コンポーネント

- [6.1 スキーマとレイアウト](6-Records-And-Catalog/6.1-Schema-And-Layout.md) — 論理的な形 `Schema` と物理的な配置 `Layout`、オフセットの計算、`TableMgr` による `tblcat` と `fldcat` への保存と復元。
- [6.2 レコードページと TableScan](6-Records-And-Catalog/6.2-Record-Page-And-Table-Scan.md) — 1 ブロック分のスロットを操作する `RecordPage`、ブロックを渡り歩くカーソル `TableScan`、レコード識別子 `RID`、ピンとロックの扱い。
- [6.3 メタデータ管理と統計情報](6-Records-And-Catalog/6.3-Metadata-And-Statistics.md) — 窓口の `MetadataMgr`、ビュー・インデックス・統計の各マネージャ、`StatInfo` と `IndexInfo` によるコスト見積もり。

`simpledb/metadata/` のマネージャとカタログテーブルの対応は次のとおりです。

| マネージャ | 作成するカタログテーブル | フィールド |
|---|---|---|
| `simpledb/metadata/table_mgr.blood:TableMgr` | `tblcat` | `tblname`、`slotsize` |
| 同上 | `fldcat` | `tblname`、`fldname`、`type`、`length`、`offset` |
| `simpledb/metadata/view_mgr.blood:ViewMgr` | `viewcat` | `viewname`、`viewdef` |
| `simpledb/metadata/index_mgr.blood:IndexMgr` | `idxcat` | `indexname`、`tablename`、`fieldname` |
| `simpledb/metadata/stat_mgr.blood:StatMgr` | なし(メモリ上だけに保持) | — |

## サブシステム図

矢印は呼び出しの向きです。上段がこのサブシステムの利用者、中段が `simpledb/metadata/`、その下が `simpledb/record/` です。

```mermaid
flowchart TD
    SDB["server/simple_db.blood"] -->|"起動時に作成"| MM["metadata_mgr.blood"]
    BUP["plan/basic_update_planner.blood"] -->|"create_table / create_view / create_index"| MM
    QP["plan/query_planner.blood"] -->|"get_view_def"| MM
    TP["plan/table_plan.blood"] -->|"get_layout / get_stat_info"| MM
    OPT["opt/table_planner.blood"] -->|"get_index_info"| MM
    TP -->|"open() で開く"| TS
    SC["query/scan.blood"] -->|"next / get_* / set_* / insert"| TS

    subgraph META["simpledb/metadata"]
        MM --> TM["table_mgr.blood"]
        MM --> VM["view_mgr.blood"]
        MM --> SM["stat_mgr.blood"]
        MM --> IM["index_mgr.blood"]
        VM -->|"get_layout"| TM
        SM -->|"get_layout"| TM
        IM -->|"get_layout"| TM
        IM -->|"IndexInfo.new"| II["index_info.blood"]
    end

    subgraph REC["simpledb/record"]
        TS["table_scan.blood"] -->|"1 ブロックずつ"| RP["record_page.blood"]
        RP -->|"slot_size / offset"| LA["layout.blood"]
        LA --> SCH["schema.blood"]
    end

    TM -->|"tblcat, fldcat"| TS
    VM -->|"viewcat"| TS
    SM -->|"全テーブルを数える"| TS
    IM -->|"idxcat"| TS
    II -->|"open()"| IDX["index/index.blood"]
    TS -->|"size / append / unpin"| TX["tx/transaction.blood"]
    RP -->|"pin / get_* / set_*"| TX
```

図では省きましたが、`TableScan` はインデックスや一時テーブルからも使われます。ハッシュインデックスのバケットも、ソートや実体化の途中結果も、1 つのテーブルとして `TableScan` で開かれます([9 インデックス](9-Indexes.md)、[10 実体化と高度な演算子](10-Materialization-And-Advanced-Operators.md))。

## データフロー

### 起動時: カタログの用意

1. `simpledb/server/simple_db.blood:initialize` は、1 つのトランザクションの中で、既存データベースのリカバリーと `MetadataMgr` の構築を行います。データベースが新規の場合と、リカバリー後に `simpledb/metadata/metadata_mgr.blood:MetadataMgr.exists` が偽を返した場合は、`isnew` を真にします。
2. `simpledb/metadata/metadata_mgr.blood:MetadataMgr.new` が、`TableMgr`、`ViewMgr`、`StatMgr`、`IndexMgr` をこの順に作ります。`isnew` が真なら、`StatMgr` 以外の 3 つがそれぞれのカタログテーブルを登録します。
3. `simpledb/metadata/stat_mgr.blood:refresh_statistics` が、`tblcat` に載っている全テーブルを走査して最初の統計を計算します。
4. `initialize` がコミットします。

### `create table`: 定義をカタログの行にする

1. `simpledb/plan/basic_update_planner.blood:BasicUpdatePlanner.execute_create_table` が、構文解析器の作った `Schema` を `MetadataMgr.create_table` に渡します。
2. `simpledb/metadata/table_mgr.blood:TableMgr.create_table` が、`simpledb/record/layout.blood:Layout.new` で配置を計算し、`Layout.fits` で 1 レコードがブロックに収まることを確かめます。
3. `tblcat` に 1 行、`fldcat` にフィールドの数だけ行を挿入します。テーブル本体のファイルには触れません。最初のブロックは、後で `TableScan.new` がファイルの大きさ 0 を見つけたときに追加されます。

### 問い合わせ: カタログから `Layout` を得てレコードを読む

テーブル 1 つを読む場合の呼び出し順です。基本プランナーでは、これより前に `simpledb/plan/query_planner.blood:table_plans` が `get_view_def` を呼び、名前がビューでないことを確かめています。

```mermaid
sequenceDiagram
    participant TP as "TablePlan"
    participant MM as "MetadataMgr"
    participant TM as "TableMgr"
    participant SM as "StatMgr"
    participant SC as "Scan / TableScan"
    participant RP as "RecordPage"
    participant TX as "Transaction"
    TP->>MM: get_layout(tblname)
    MM->>TM: get_layout(tblname)
    Note over TM: tblcat と fldcat を TableScan で走査
    TM-->>TP: Layout
    TP->>MM: get_stat_info(tblname, layout)
    MM->>SM: get_stat_info(tblname, layout)
    Note over SM: キャッシュになければテーブルを走査
    SM-->>TP: StatInfo
    TP->>SC: open() が TableScan.new(tblname, layout) を呼ぶ
    SC->>TX: size(filename)
    SC->>RP: RecordPage.new(ブロック 0)
    RP->>TX: pin(blk)
    Note over SC: ここから先は問い合わせの実行側が呼ぶ
    SC->>RP: next() が next_after(currentslot) を呼ぶ
    RP->>TX: get_int(blk, フラグの位置)
    SC->>RP: get_int(currentslot, fldname)
    RP->>TX: get_int(blk, フィールドの位置)
    SC->>TX: close() が unpin(blk) を呼ぶ
```

1. `simpledb/plan/table_plan.blood:TablePlan.new` が `Layout` と `StatInfo` を取得して保持します。`StatInfo` は計画の比較に、`Layout` は `open` に使います。
2. `simpledb/plan/table_plan.blood:TablePlan.open` が `TableScan` を作り、`simpledb/query/scan.blood:Scan` の `.Table` に包んで返します。
3. `simpledb/record/table_scan.blood:TableScan.next` は、現在のブロックで次の使用中スロットを探し、なければ次のブロックへ移ります。末尾のブロックでも見つからなければ `false` です。
4. `simpledb/record/record_page.blood:field_position` が「スロット番号 × スロット長 + フィールドのオフセット」でバイト位置を求め、`Transaction` がロックを取ってページを読みます。

### `insert`: 空きスロットを確保してから値を書く

1. `simpledb/plan/basic_update_planner.blood:BasicUpdatePlanner.execute_insert` が、ビューかどうかを確かめずに `TablePlan.new` と `open` でテーブルを開き、`insert` を呼びます。
2. `simpledb/record/table_scan.blood:TableScan.insert` が、現在位置より後ろの空きスロットを探して使用中にします。末尾まで空きがなければブロックを 1 つ追加します。
3. 続けてフィールドごとに `set_val` を呼びます。値は `simpledb/record/record_page.blood:RecordPage.set_int` か `RecordPage.set_string` から `Transaction` に渡り、旧値がログに書かれた後でページが変わります。

## 共有データ型

### `Schema`

`simpledb/record/schema.blood:Schema`

```blood
/// The record schema of a table: the name and type of each field, and the length of each varchar
/// field.
pub struct Schema {
    /// Field names in the order they were added. A name that is added twice appears twice.
    priv fields: Vec<str>
    /// The type and length of each field. A name that is added twice keeps the last ones.
    priv info: Map<str, FieldInfo>
}
```

テーブルの論理的な形です。`fields` が並び順を、`info` が型と宣言長を持ちます。型は `INTEGER`(4)か `VARCHAR`(12)の整数コードで、カタログにもそのまま保存されます。構文解析器、プラン、カタログの間を流れる型で、プランの出力列を表すのにも使われます。

### `Layout`

`simpledb/record/layout.blood:Layout`

```blood
/// The structure of a record: the offset of each field, and the size of a record slot.
pub struct Layout {
    priv schema: Schema
    priv offsets: Map<str, i32>
    priv slotsize: i32
}
```

`Schema` に物理的な配置を加えたもので、`simpledb.metadata` から `simpledb.record` へ渡る中心的な値です。`offsets` はスロットの先頭から数えたバイト位置、`slotsize` は先頭 4 バイトの使用中フラグを含むスロット全体の長さです。`Layout.new` がスキーマから計算する場合と、`Layout.from_catalog` が保存済みの値から組み立てる場合があります。

### `TableScan` と `RID`

`simpledb/record/table_scan.blood:TableScan`

```blood
/// Provides the abstraction of an arbitrarily large array of records, stored in the blocks of a
/// file.
pub struct TableScan {
    priv rp: RecordPage
    priv filename: str
    priv currentslot: i32
}
```

`rp` が現在のブロック、`currentslot` がその中の現在位置です。-1 は「ブロックの先頭より前」を表し、開いた直後やブロックを移った直後の値です。

`simpledb/record/rid.blood:RID`

```blood
/// The identifier of a record in a file: the block number and the slot in that block.
@derive(Copy, Eq)
pub struct RID {
    priv blknum: i32
    priv slot: i32
}
```

`TableScan.get_rid` が現在位置を `RID` として取り出し、`TableScan.move_to_rid` がその位置へ移ります。インデックスは検索キーの値とデータレコードの `RID` を組にして保存します。ファイル名は含まないので、どのテーブルの `RID` かは使う側が知っている必要があります。

### `MetadataMgr`

`simpledb/metadata/metadata_mgr.blood:MetadataMgr`

```blood
/// The single point of access to the system's metadata.
pub linear struct MetadataMgr {
    priv tblmgr: TableMgr
    priv viewmgr: ViewMgr
    priv statmgr: StatMgr
    priv idxmgr: IndexMgr
}
```

プランナーには引数 `mdm` として渡されます。`simpledb/metadata/metadata_mgr.blood:MetadataMgr.share` は、`statmgr` は共有ハンドルを増やし、残りの 3 つは複製します。

### `StatInfo` と `IndexInfo`

`simpledb/metadata/stat_info.blood:StatInfo`

```blood
/// Statistical information about a table: how many blocks and records it has.
@derive(Copy)
pub struct StatInfo {
    priv num_blocks: i32
    priv num_recs: i32
}
```

テーブル 1 つ分の統計です。フィールドごとの情報はなく、異なる値の数は `StatInfo.distinct_values` が `1 + num_recs / 3` で見積もります。コメントはこの式を「まったくの当て推量」と断っています。

`simpledb/metadata/index_info.blood:IndexInfo`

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

`idx_layout` は索引レコード(`block`、`id`、`dataval`)の配置、`si` は索引を付けた元のテーブルの統計です。`IndexInfo.open` が `kind` に応じてハッシュか B-tree の `Index` を作ります。

## 主要な設計判断

- **カタログは普通のテーブルです。** 専用の保存形式はなく、カタログの変更も通常のデータと同じロックとログの対象になります。カタログを読むにはその配置が要るという循環は、`simpledb/metadata/table_mgr.blood:TableMgr.new` が `tblcat` と `fldcat` のスキーマをコード中に持つことで断っています。
- **`Layout` はキャッシュされません。** `TableMgr.get_layout` は呼ばれるたびに `tblcat` と `fldcat` を走査します。オフセットは再計算せず、作成時に `fldcat` へ保存した値を使います。
- **トランザクションは保持せず、引数で渡します。** `TableScan` も `RecordPage` も `TableMgr` も `tx` をフィールドに持ちません。ページに触れる関数が毎回 `mut tx` を受け取ります。理由は `docs/DESIGN.md` 4.1 節にあり、[3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) で扱います。
- **このサブシステムで共有される可変状態は統計だけです。** `Schema` と `Layout` は構築後に変わらない値として複製されます。スレッド間で共有されるのは `StatMgr` のキャッシュと呼び出しカウンタで、ミューテックスで守られます。テーブルの走査はミューテックスを放した状態で行うため、同じ統計が重複して計算されることはありますが、走査中のロック待ちがミューテックスを塞いで他のプランナーを止めることはありません。
- **統計は最新とは限りません。** 起動時に計算し、その後は `get_stat_info` の呼び出しが 100 回を超えたときに全件を計算し直します。新しいテーブルがしばらく空とみなされることは、残した挙動として `docs/DESIGN.md` 9.1 節に挙げられています。
- **スロットは固定長で、レコードはブロックをまたぎません。** `TableMgr.create_table` は、スロット長が 1 以上ブロック長以下でないテーブルを拒みます。削除は使用中フラグを戻すだけで、開いている `TableScan` がピンするのは常に 1 ブロックです。
- **存在しないテーブルの検出は遅れます。** `TableMgr.get_layout` は未知の名前でも失敗せず、フィールドがなくスロット長が -1 の `Layout` を返します。失敗するのはその `Layout` でテーブルを開くときで、`TablePlan.new` なら続く統計計算の中です。その時点で、同じ名前のファイルができています。
- **長さは検査されません。** `varchar(n)` より長い文字列も、`MAX_NAME`(16 文字)より長いテーブル名やフィールド名も拒否されず、隣の領域を上書きします。`docs/DESIGN.md` は 9.1 節と 13 節で、どちらも意図して残したと述べています。
- **インデックスの種類はカタログに記録されません。** `idxcat` にあるのは名前だけで、ハッシュか B-tree かは起動時の `simpledb/server/simple_db.blood:Options` で決まります。1 つのデータベースには、最後まで同じ種類を使う必要があります。

Sources:

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/metadata/metadata_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/metadata_mgr.blood)
- [`simpledb/metadata/table_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/table_mgr.blood)
- [`simpledb/metadata/view_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/view_mgr.blood)
- [`simpledb/metadata/stat_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/stat_mgr.blood)
- [`simpledb/metadata/stat_info.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/stat_info.blood)
- [`simpledb/metadata/index_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/index_mgr.blood)
- [`simpledb/metadata/index_info.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/index_info.blood)
- [`simpledb/record/schema.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/schema.blood)
- [`simpledb/record/layout.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/layout.blood)
- [`simpledb/record/rid.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/rid.blood)
- [`simpledb/record/record_page.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/record_page.blood)
- [`simpledb/record/table_scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/table_scan.blood)
- [`simpledb/tx/transaction.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/tx/transaction.blood)
- [`simpledb/plan/table_plan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/table_plan.blood)
- [`simpledb/plan/query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/query_planner.blood)
- [`simpledb/plan/basic_update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/basic_update_planner.blood)
- [`simpledb/opt/table_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/table_planner.blood)
- [`simpledb/query/scan.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/scan.blood)
- [`simpledb/index/index.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/index/index.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
