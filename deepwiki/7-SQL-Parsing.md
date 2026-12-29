# SQL 構文解析

<details>
<summary>関連ソースファイル</summary>

- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)
- [`simpledb/parse/stream_tokenizer.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/stream_tokenizer.blood)
- [`simpledb/parse/lexer.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/lexer.blood)
- [`simpledb/parse/parser.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/parser.blood)
- [`simpledb/parse/pred_parser.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/pred_parser.blood)
- [`simpledb/parse/update_cmd.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/update_cmd.blood)
- [`simpledb/parse/query_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/query_data.blood)
- [`simpledb/parse/insert_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/insert_data.blood)
- [`simpledb/parse/delete_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/delete_data.blood)
- [`simpledb/parse/modify_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/modify_data.blood)
- [`simpledb/parse/create_table_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/create_table_data.blood)
- [`simpledb/parse/create_view_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/create_view_data.blood)
- [`simpledb/parse/create_index_data.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/parse/create_index_data.blood)
- [`simpledb/query/constant.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/constant.blood)
- [`simpledb/query/expression.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/expression.blood)
- [`simpledb/query/term.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/term.blood)
- [`simpledb/query/predicate.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/query/predicate.blood)
- [`simpledb/record/schema.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/record/schema.blood)
- [`simpledb/plan/planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/planner.blood)
- [`simpledb/plan/query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/query_planner.blood)
- [`simpledb/plan/update_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/plan/update_planner.blood)
- [`simpledb/opt/heuristic_query_planner.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/opt/heuristic_query_planner.blood)
- [`simpledb/metadata/view_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/view_mgr.blood)
- [`simpledb/metadata/metadata_mgr.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/metadata/metadata_mgr.blood)
- [`simpledb/jdbc/embedded/embedded_connection.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_connection.blood)
- [`simpledb/jdbc/embedded/embedded_statement.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_statement.blood)
- [`simpledb/error.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/error.blood)

</details>

SQL 文 1 つの文字列を、プランナーが使える型付きの値に変えるサブシステムです。実装は名前空間 `simpledb.parse`(ディレクトリ `simpledb/parse`)にあり、3 段の部品でできています。`StreamTokenizer` が文字をトークンに切り分け、`Lexer` が現在のトークンを調べて消費し、`Parser` が再帰下降で文を読みます。

エンジンの中での入口は `simpledb/parse/parser.blood:Parser.new` だけで、呼ぶのは `simpledb.plan` です。問い合わせは `Parser.query` が `QueryData` にし、更新系の文は `Parser.update_cmd` が `UpdateCmd` にして、どちらもプランナーに返します。文法に合わなければ `simpledb.DbError` の `.BadSyntax` で失敗します。見るのは語の並びだけです。カタログ、トランザクション、ディスクには触れず、表や列が存在するかも調べません。

## コンポーネント

- **[7.1 トークナイザと字句解析器](7-SQL-Parsing/7.1-Tokenizer-And-Lexer.md)**: `StreamTokenizer` と `Lexer`。空白とコメントの読み飛ばし、単語の小文字化、数値と文字列の読み取り、キーワードと識別子の区別、`match_*` / `eat_*` による照合と消費を扱います。
- **[7.2 構文解析器と文データ](7-SQL-Parsing/7.2-Parser-And-Statement-Data.md)**: `Parser` と、その結果を持つ `QueryData`、`InsertData` などの struct、更新系の文をまとめる `UpdateCmd`。受け付ける文法、ビュー定義の文字列化、判定だけを行う `PredParser` も扱います。

## サブシステム図

実線は SQL の文字列やデータの流れ、または呼び出し、点線は型の利用を表します。

```mermaid
flowchart TD
    JD["simpledb/jdbc/embedded"] -->|"SQL の文字列"| PL["plan/planner.blood"]
    PL -->|"Parser.new(qry) / Parser.new(cmd)"| PA["parse/parser.blood"]
    QP["plan/query_planner.blood"] -->|"Parser.new(viewdef)"| PA
    VM["metadata/view_mgr.blood"] -->|"保存済みのビュー定義"| QP
    subgraph PARSE["simpledb/parse"]
        PA -->|"match_* / eat_*"| LX["lexer.blood"]
        PP["pred_parser.blood"] -->|"match_* / eat_*"| LX
        LX -->|"next_token"| ST["stream_tokenizer.blood"]
        PA -->|"select 文の結果"| QD["query_data.blood"]
        PA -->|"更新系の文の結果"| UC["update_cmd.blood"]
    end
    QY["simpledb/query(Predicate など)"] -.-> PA
    SC["record/schema.blood"] -.-> PA
    QD -->|"QueryPlanner.create_plan"| QP
    UC -->|"match で分岐"| UP["plan/update_planner.blood"]
    UP -->|"create view: view_def()"| VM
```

`pred_parser.blood` に外からの矢印がないのは、エンジンの中に利用者がいないためです。`UpdateCmd` が包む 6 種類の struct は、それぞれ `simpledb/parse` の別のファイル(`insert_data.blood` など)にあります。また、`update_planner.blood` から `view_mgr.blood` までの間には、更新プランナーの実装と `MetadataMgr` が入りますが、図では省いています。

プランナー側は [8 クエリ処理とプランニング](8-Query-Processing-And-Planning.md)、`Schema` とカタログは [6 レコードとカタログ](6-Records-And-Catalog.md)、SQL を渡す側は [11 クライアントインタフェースとサーバー](11-Client-Interface-And-Server.md) を参照してください。

## データフロー

### 問い合わせ

1. 組み込みドライバの `simpledb/jdbc/embedded/embedded_statement.blood:EmbeddedStatement.execute_query` に渡された文字列が、`simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.create_query_plan` を経て `simpledb/plan/planner.blood:Planner.create_query_plan` に届きます。
2. `simpledb/parse/parser.blood:Parser.new` が `simpledb/parse/lexer.blood:Lexer.new` を呼びます。`Lexer.new` は `StreamTokenizer` を作り、最初のトークンまで読んでおきます。
3. `simpledb/parse/parser.blood:Parser.query` が `select`、列名の並び、`from`、表名の並び、省略できる `where` 句の順に読みます。トークンが必要になるたびに `simpledb/parse/stream_tokenizer.blood:StreamTokenizer.next_token` が次の 1 つを切り出すので、文全体のトークン列を先に作ることはありません。
4. `where` 句は `simpledb/parse/parser.blood:Parser.predicate` が `simpledb.query` の `Predicate` に組み立てます。
5. できあがった `QueryData` を、`Planner.create_query_plan` が `simpledb/plan/query_planner.blood:QueryPlanner.create_plan` に渡します。

```mermaid
sequenceDiagram
    participant PL as "Planner"
    participant PA as "Parser"
    participant LX as "Lexer"
    participant ST as "StreamTokenizer"
    participant QP as "QueryPlanner"
    PL->>PA: Parser.new(qry)
    PA->>LX: Lexer.new(s)
    LX->>ST: next_token()(最初のトークン)
    PL->>PA: query()
    loop 文を読み終えるまで
        PA->>LX: match_*(現在のトークンの確認)
        PA->>LX: eat_*(照合と消費)
        alt 期待したトークン
            LX->>ST: next_token()
            LX-->>PA: 値(識別子と定数の場合)
        else 期待と違うトークン
            LX-->>PA: .BadSyntax
            PA-->>PL: .BadSyntax
        end
    end
    PA-->>PL: QueryData
    PL->>QP: create_plan(data, mdm, tx)
```

### 更新系の文

1. `simpledb/plan/planner.blood:Planner.execute_update` が同じように `Parser` を作り、`simpledb/parse/parser.blood:Parser.update_cmd` を呼びます。
2. `update_cmd` は先頭の語が `insert`、`delete`、`update` のどれかを調べ、どれでもなければ `create` で始まる文として読みます。
3. 結果は `UpdateCmd` の 1 つの値です。`Planner.execute_update` が `match` で分岐し、`UpdatePlanner` の対応する `execute_*` に中の struct を渡します。

問い合わせとして読むか更新文として読むかは、`Planner` のどちらの関数を呼ぶかで決まります。`Parser` に両方を受け付ける入口はありません。

### ビュー

`create view` では、SQL がこのサブシステムを 2 回通ります。

1. `simpledb/parse/parser.blood:Parser.create_view` が、`as` の後の問い合わせを `QueryData` として読みます。
2. `simpledb/parse/create_view_data.blood:CreateViewData.view_def` がそれを文字列に戻し、`simpledb/metadata/view_mgr.blood:ViewMgr.create_view` がカタログ表 `viewcat` に保存します。
3. 後でそのビューを使う問い合わせが来ると、`simpledb/plan/query_planner.blood:table_plans` が保存した文字列を読み出し、新しい `Parser` で解析し直します。

3 を行うのは `.Basic` と `.Better` のプランナーです。`simpledb/opt/heuristic_query_planner.blood:HeuristicQueryPlanner` はビューを展開しません。

## 共有データ型

### `Lexer`: 字句と構文の境目

```blood
pub struct Lexer {
    priv tok: StreamTokenizer
}
```

出典: `simpledb/parse/lexer.blood:Lexer`

`Parser` と `PredParser` が持つ状態は、この `Lexer` 1 つだけです。`tok` は入力全体と読み取り位置に加えて、現在のトークンの種類(`ttype`)、単語や文字列の中身(`sval`)、数値(`nval`)を持ちます。`Lexer.new` が最初の 1 つを読むので、`Lexer` には常に「現在のトークン」があり、入力が尽きれば種類が `TT_EOF` になります。

### `QueryData`: `select` 文の結果

```blood
pub struct QueryData {
    priv fields: Vec<str>
    priv tables: Vec<str>
    priv pred: simpledb.query.Predicate
}
```

出典: `simpledb/parse/query_data.blood:QueryData`

- `fields` と `tables` は、`select` 句の列名と `from` 句の名前を書かれた順に持ちます。`tables` の要素が表かビューかは、まだ区別されていません。
- `pred` は `where` 句です。句がなければ、常に真になる空の `Predicate` です。
- パーサが作る値では `fields` も `tables` も空になりません。`simpledb/parse/parser.blood:id_list` が識別子を 1 つ以上要求するためです。

### `UpdateCmd`: 更新系の文の結果

```blood
pub enum UpdateCmd {
    Insert(InsertData)
    Delete(DeleteData)
    Modify(ModifyData)
    CreateTable(CreateTableData)
    CreateView(CreateViewData)
    CreateIndex(CreateIndexData)
}
```

出典: `simpledb/parse/update_cmd.blood:UpdateCmd`

SQL の `update` 文に当たるのは `Modify` です。中の struct が持つ内容は次のとおりです。定義の引用と各フィールドの説明は [7.2](7-SQL-Parsing/7.2-Parser-And-Statement-Data.md) にあります。

| 型 | 持つもの |
|---|---|
| `simpledb/parse/insert_data.blood:InsertData` | 表名、列名の並び、定数の並び。2 つの並びは添字で対応するが、長さが同じかどうかはパーサが検査しない |
| `simpledb/parse/delete_data.blood:DeleteData` | 表名と、削除するレコードの条件 |
| `simpledb/parse/modify_data.blood:ModifyData` | 表名、変更する列 1 つ、新しい値の式、変更するレコードの条件 |
| `simpledb/parse/create_table_data.blood:CreateTableData` | 表名と `simpledb.record.Schema` |
| `simpledb/parse/create_view_data.blood:CreateViewData` | ビュー名と `QueryData` |
| `simpledb/parse/create_index_data.blood:CreateIndexData` | インデックス名、表名、列名 1 つ |

### `Predicate`・`Term`・`Expression`・`Constant`: 条件と値

これらは `simpledb.query` の型です。パーサが組み立て、プランナーとスキャンが評価します。

```blood
pub struct Predicate {
    priv terms: Vec<Term>
}

pub struct Term {
    priv lhs: Expression
    priv rhs: Expression
}

pub enum Expression {
    Val(Constant)
    Field(str)
}

pub enum Constant {
    Int(i32)
    Str(str)
}
```

出典: `simpledb/query/predicate.blood:Predicate`、`simpledb/query/term.blood:Term`、`simpledb/query/expression.blood:Expression`、`simpledb/query/constant.blood:Constant`

- `Predicate` の `terms` は `and` で結ばれた項で、空なら常に真です。
- `Term` は `lhs = rhs` という等値比較です。比較の種類を示すフィールドはありません。
- `Expression` は定数か列名のどちらかで、入れ子になりません。
- `Constant` は整数か文字列です。型の違う値どうしの `==` は、エラーではなく偽になります。

この 4 つの形が、書ける条件の範囲をそのまま表しています。`or`、大小比較、算術式に当たる値はありません。

## 主要な設計判断

- **字句の規則は `java.io.StreamTokenizer` に合わせてある。** `a-b` は 1 つの識別子、`1.9` は整数 1、`/` は行末までのコメントです。`docs/DESIGN.md` の 5 節によれば、元の版と同じ文を受け付けるために状態機械を移植しています。
- **先読みは 1 トークンで、後戻りしない。** `match_*` は状態を変えず、`eat_*` だけが次へ進みます。どの規則も、現在のトークンだけを見て分岐します。
- **並びと述語はループで読む。** 列名の並び、定数の並び、列定義、`and` の連結は再帰しません(`simpledb/parse/parser.blood:Parser`)。長い文でスタックがあふれると、サーバーごと止まるためです。ビューの入れ子も、同じ理由でプランナーが 50 段までに制限しています(`simpledb/plan/query_planner.blood:MAX_VIEW_DEPTH`)。
- **文の後ろに残った語は無視する。** `query` も `update_cmd` も、入力を使い切ったかを確かめません。`where a=1 or a=2` は `where a=1` と同じ意味になります。`delete from t wher a=1` は `where` 句のない文として扱われ、全レコードを削除します。前者は `docs/DESIGN.md` の 9.1 節が元の版から残した挙動として挙げているもので、後者はコードから導いた帰結です。
- **ビュー定義は文字列定数の引用符を失う。** `QueryData` の文字列化は `'joe'` を `joe` と書くので、解析し直すと列名になります。`docs/DESIGN.md` の 9.1 節は、文字列定数を含むビューは動かないと述べています。
- **構文エラーは位置を伝えない。** `simpledb/error.blood:DbError` の `BadSyntax` は値を持たず、文字列にすると常に `simpledb.parse.BadSyntaxException` です。組み込みドライバでは、`simpledb/jdbc/embedded/embedded_connection.blood:EmbeddedConnection.fail_with` が、構文エラーでも現在のトランザクションをロールバックします。
- **意味の検査はしない。** 表や列の有無、値の個数や型は、このサブシステムの担当ではありません。プランナーにもまとまった検証の段階はありません。`simpledb/plan/planner.blood:Planner.create_query_plan` と `simpledb/plan/planner.blood:Planner.execute_update` のコメントも、検証すべきだが元の版と同じくしていないと述べています。こうした誤りは、プランの作成時や実行時に失敗として現れるものもあれば、`insert` の余分な値のように黙って無視されるものもあります(`docs/DESIGN.md` の 9.1 節)。

Sources:

- `docs/DESIGN.md`
- `simpledb/parse/stream_tokenizer.blood`
- `simpledb/parse/lexer.blood`
- `simpledb/parse/parser.blood`
- `simpledb/parse/pred_parser.blood`
- `simpledb/parse/update_cmd.blood`
- `simpledb/parse/query_data.blood`
- `simpledb/parse/insert_data.blood`
- `simpledb/parse/delete_data.blood`
- `simpledb/parse/modify_data.blood`
- `simpledb/parse/create_table_data.blood`
- `simpledb/parse/create_view_data.blood`
- `simpledb/parse/create_index_data.blood`
- `simpledb/query/constant.blood`
- `simpledb/query/expression.blood`
- `simpledb/query/term.blood`
- `simpledb/query/predicate.blood`
- `simpledb/record/schema.blood`
- `simpledb/plan/planner.blood`
- `simpledb/plan/query_planner.blood`
- `simpledb/plan/update_planner.blood`
- `simpledb/opt/heuristic_query_planner.blood`
- `simpledb/metadata/view_mgr.blood`
- `simpledb/metadata/metadata_mgr.blood`
- `simpledb/jdbc/embedded/embedded_connection.blood`
- `simpledb/jdbc/embedded/embedded_statement.blood`
- `simpledb/error.blood`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
