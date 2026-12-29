# ビルド・実行・検証

<details>
<summary>関連ソースファイル</summary>

- [`.github/workflows/ci.yml`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/.github/workflows/ci.yml)
- [`README.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/README.md)
- [`package.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/package.blood)
- [`package.lock`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/package.lock)
- [`tools/build.sh`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/build.sh)
- [`tools/compare_java.sh`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/compare_java.sh)
- [`tools/server_test.sh`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/server_test.sh)
- [`simpleclient/simple_ij.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpleclient/simple_ij.blood)
- [`simpledb/jdbc/driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/driver.blood)
- [`simpledb/jdbc/embedded/embedded_driver.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/jdbc/embedded/embedded_driver.blood)
- [`simpledb/server/start_server.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/start_server.blood)
- [`simpledb/server/simple_db.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/simpledb/server/simple_db.blood)
- [`tools/blood/operators_main.blood`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/tools/blood/operators_main.blood)
- [`docs/DESIGN.md`](https://github.com/ryogrid/SimpleDB_Blood/blob/38a006de3ed0abb68275c98f811ca7d57983dfae/docs/DESIGN.md)

</details>

このセクションは、SimpleDB_Blood のソースを実行ファイルにし、動かし、Java の原作と同じ振る舞いをするか確かめるまでの道具立てを扱います。中心になるのは、使う Blood の版とホストへのアクセス権を決める `package.blood`、`main` を持つプログラムを `build/` に出力する `tools/build.sh`、作られた実行ファイルを試す `tools/server_test.sh` と `tools/compare_java.sh`、そしてこれらを GitHub Actions 上で順に実行する `.github/workflows/ci.yml` です。

入口は 2 つあります。手元で開発する人は `blood` コマンドと `tools/` のスクリプトを直接呼び、CI は手動起動されたワークフローが同じコマンドを呼びます。出口は、`build/` の実行ファイル、それを動かしたときカレントディレクトリの下にできるデータベース、そして検証スクリプトの終了コードと差分ファイルです。エンジンの内部は他のセクションの担当で、全体像は [1 概要](1-Overview.md) と [3 アーキテクチャと移植設計](3-Architecture-And-Porting.md) にあります。

## コンポーネント

- [2.1 ビルドと実行の手順](2-Build-Run-Verify/2.1-Build-And-Run.md) — Blood の導入、`tools/build.sh` の仕組み、SQL インタプリタ `simpleclient.simple_ij` とサーバー `simpledb.server.start_server` の起動方法、入力や接続に関する注意点。
- [2.2 検証ツールと CI](2-Build-Run-Verify/2.2-Verification-Tools-And-CI.md) — Java 版と出力・ファイルを比べる `tools/compare_java.sh`、サーバーに負荷・切断・強制終了を与える `tools/server_test.sh`、CI ジョブの各ステップ。

## サブシステム図

実線は、実行、起動、生成、またはファイルの受け渡しを表します。

```mermaid
flowchart TD
  subgraph S21["2.1 ビルドと実行"]
    PKG["package.blood"]
    BSH["tools/build.sh"]
    OUT["build/ の実行ファイル"]
    IJ["simpleclient/simple_ij.blood"]
    SRV["simpledb/server/start_server.blood"]
  end
  subgraph S22["2.2 検証と CI"]
    CI[".github/workflows/ci.yml"]
    ST["tools/server_test.sh"]
    CJ["tools/compare_java.sh"]
    OPB["tools/blood/operators_main.blood"]
    OPJ["tools/java/Operators.java"]
    SQL["tools/statements.sql<br/>tools/corner_cases.sql"]
  end
  subgraph NEXT["隣接するサブシステム"]
    JD["simpledb/jdbc"]
    DB["simpledb/server/simple_db.blood"]
  end
  CI -->|"引数なしで全プログラム"| BSH
  CI --> ST
  CI -->|"compare_java が true のとき"| CJ
  PKG -->|"toolchain と caps"| OUT
  BSH -->|"blood build"| OUT
  OUT --> IJ
  OUT --> SRV
  OUT --> OPB
  ST -->|"起動と kill -9"| SRV
  ST -->|"SQL を標準入力へ"| IJ
  CJ --> IJ
  CJ --> OPB
  CJ -->|"javac と java"| OPJ
  SQL -->|"標準入力"| CJ
  IJ -->|"Driver.connect"| JD
  JD -->|"埋め込み接続"| DB
  SRV -->|"SimpleDB.new"| DB
  SRV -->|"要求の処理"| JD
```

`tools/build.sh` 自身は `package.blood` を読みません。`package.blood` を使うのは、スクリプトが呼び出す `blood` コンパイラです。`tools/compare_java.sh` は、図に描いた 2 つのほかにも、`simpledb/` と `simpleclient/` の小さなサンプルプログラムを多数動かします。

## データフロー

### 手元で SQL を実行するまで

1. `blood check` が型と所有権だけを検査します。実行ファイルは作りません(`README.md` の「Build」)。
2. `tools/build.sh` に名前空間を渡すと、名前ごとに `blood build NAME.main -o build/NAME` を並列に実行します。引数がなければ、`simpledb`、`simpleclient`、`tools` の下で行頭が `pub fn main()` のファイルを探し、その `namespace` 行を対象の一覧にします。このコミットでは 46 個です。
3. `simpleclient/simple_ij.blood:main` が最初の行を接続 URL として読みます。`//` を含めば `.Network`、含まなければ `.Embedded` を選びます。
4. 埋め込み接続では、`simpledb/jdbc/embedded/embedded_driver.blood:EmbeddedDriver.connect` が同じプロセスの中でデータベースを開きます。ネットワーク接続では、別に起動した `simpledb/server/start_server.blood:main` がポート 1099 で応答します。
5. どちらの経路も `simpledb/server/simple_db.blood:SimpleDB.new` に行き着きます。`simpledb/server/simple_db.blood:initialize` は、新しいデータベースなら `creating new database`、既存なら `recovering existing database` と表示し、既存の場合は先に回復処理を行います。
6. `simpleclient/simple_ij.blood:run` が 1 行を 1 文として実行し、結果を標準出力に書きます。

`blood run` は、`package.blood` の `entry` を手掛かりに手順 2 を省いてインタプリタを起動します。接続の先の処理は [11 クライアントインタフェースとサーバー](11-Client-Interface-And-Server.md) を参照してください。

### CI で検証するとき

`.github/workflows/ci.yml` のジョブ `test` は、次の順に進みます。前のステップが失敗すると、残りは実行されません(差分を保存する最後のステップだけは `failure()` が条件です)。

1. clang と Blood を導入します。Blood のアーカイブは、`BLOOD_SHA256` と一致したときだけ展開されます。
2. `blood check` と `blood test --timeout 300` を実行します。後者は、ステップ名によれば単体テスト、モデル検査、クラッシュテストです。
3. `tools/build.sh` を引数なしで実行し、以降のスクリプトが使う実行ファイルをそろえます。
4. `tools/server_test.sh` がサーバーと複数の `simple_ij` を起動し、並行書き込み、消えるクライアント、接続数の上限、不正な要求、書き込み中の `kill -9` と再起動を試します。
5. 入力 `compare_java` が真なら、原作 `ryogrid/SimpleDB_Orig_Java` を取得してコンパイルし、`tools/compare_java.sh` に渡します。
   - `tools/compare_java.sh:check` が、両版に同じ標準入力を与えて標準出力を比べます(42 回)。
   - `tools/compare_java.sh:same_files` が、残ったデータベースの全ファイルを比べます(15 個)。
   - `tools/compare_java.sh:turn` が、1 つのデータベースを Java と Blood に交互に使わせます。
6. 失敗した場合は、`/tmp/simpledb-compare.*` を成果物 `differences-from-java` として保存します。

ビルドと検証をつなぐのは、`build/` に並ぶ実行ファイルの名前だけです。どちらの検証スクリプトもビルドは行わないので、手元で使うときは先に `tools/build.sh` を実行しておく必要があります。

## 共有データ型

### パッケージ定義 `Package`

ビルド、実行、テストの条件をまとめたレコードです。`package.blood:Package` の全文を引用します。

```blood
/// SimpleDB 3.4, ported from Java to Blood. See docs/DESIGN.md.
Package {
    name: "simpledb"
    version: "0.1.0"
    entry: "simpleclient.simple_ij.main"
    toolchain: "0.0.26"
    caps: [.Fs, .Stdio, .Net, .Scheduler, .Clock, .Env, .Random]
    test_caps: [.Fs, .Stdio, .Net, .Scheduler, .Clock, .Env, .Random, .Process]
    test_deps: [Dep { name: "verify", source: .Blood }]
}
```

- `entry` は、`blood run` が既定で起動する関数です。SQL インタプリタの `main` を指します。
- `toolchain` は使用する Blood の版です。CI の `BLOOD_VERSION` と README の導入手順も、同じ `0.0.26` を別々に書いています。
- `caps` は、プログラムに許すホストへのアクセスの範囲です(`docs/DESIGN.md` 3 節)。`test_caps` はテスト用で、違いは `.Process` が加わることだけです。
- `test_deps` は、テストだけが使うモデル検査器 `verify` です。取得元のタグ、コミット、ハッシュは `package.lock` が固定します。プログラム本体に依存パッケージはありません(`README.md` の「Test」)。

### データベースの構成 `Options`

`simple_ij` もサーバーも `SimpleDB.new` を通り、次の型の既定値でデータベースを開きます。出典は `simpledb/server/simple_db.blood:Options` です。

```blood
/// Which planners and which kind of index the system uses. The defaults are those of the original,
/// where the alternatives are commented out.
///
/// The index kind must stay the same for the life of a database.
@derive(Copy)
pub struct Options {
    query_planner: simpledb.plan.QueryPlanner = .Basic
    update_planner: simpledb.plan.UpdatePlanner = .Basic
    index_kind: simpledb.index.IndexKind = .Hash
    block_size: i32 = 400
    buffer_size: i32 = 8
}
```

- `query_planner` と `update_planner` は、使うプランナーを選びます([8 クエリ処理とプランニング](8-Query-Processing-And-Planning.md))。
- `index_kind` は索引の種類です。コメントのとおり、1 つのデータベースを使い続ける間は変えられません([9 インデックス](9-Indexes.md))。
- `block_size` はブロック長(バイト)、`buffer_size` はバッファの個数です([4 ストレージ層](4-Storage-Layer.md))。

既定値は原作と同じです。コマンドライン引数で変える手段はなく、`simpledb/server/simple_db.blood:SimpleDB.with_options` を呼ぶプログラムを書いて指定します。既定では使われないプランナー、B-tree、各種演算子を検証で動かすために、専用のプログラム `tools/blood/operators_main.blood` があります。

## 主要な設計判断

- **パッケージは 1 つです。** 他のパッケージから依存されるパッケージでは、`needs` を持つ `main` を Blood が拒否します。SimpleDB はほぼすべてのパッケージに `main` があるため、Java 版のような 2 プロジェクト構成にはしていません(`docs/DESIGN.md` 3 節)。
- **ビルド対象の一覧表はありません。** `tools/build.sh` が `main` を検索するので、プログラムを追加しても設定の変更は不要です。実行ファイルの名前はファイル名ではなく名前空間で決まります。
- **原作の `*Test` クラスは単体テストではありません。** `main` を持つ小さなプログラムで、Blood が `_test.blood` という末尾をテスト専用としているため、`*_test_main.blood` という名前で移植されています。Java 版との比較の主な材料です。
- **正しさの基準は Java の原作です。** 標準出力だけでなく、データベースのファイルまでバイト単位で比べます。乱数や JVM 固有の文言に左右される出力はフィルターで除き、乱数データを持つデータベースはファイル比較の対象にしません。ほかに比較から外すファイルは `cornerdb/simpledb.log` だけです。Java が失敗の前に書くログレコードを、移植版は書かないためです。
- **サーバーには比較相手がいません。** Blood に Java RMI がないため独自のプロトコルを使い、Java のクライアントともサーバーとも通信できません。そこで `tools/server_test.sh` が単独で検証します。クラッシュ後は、応答済みの行がすべて残り、応答前の文は各クライアントで最大 1 つだけ残りうる、という条件を確かめます。
- **CI は自動では動きません。** 起動条件は `workflow_dispatch` だけなので、プッシュやプルリクエストの時点では何も検証されません。変更後は手元で実行するか、手動でワークフローを起動します。
- **版の更新は複数箇所に及びます。** `package.blood` の `toolchain`、CI の `BLOOD_VERSION` と `BLOOD_SHA256`、README の手順をそろえます。`package.lock` の `verify` も、同じ版のタグ `v0.0.26` を指しています。

Sources:

- `.github/workflows/ci.yml`
- `README.md`
- `package.blood`
- `package.lock`
- `tools/build.sh`
- `tools/compare_java.sh`
- `tools/server_test.sh`
- `simpleclient/simple_ij.blood`
- `simpledb/jdbc/driver.blood`
- `simpledb/jdbc/embedded/embedded_driver.blood`
- `simpledb/server/start_server.blood`
- `simpledb/server/simple_db.blood`
- `tools/blood/operators_main.blood`
- `docs/DESIGN.md`

<sub>Generated by deepwiki-with-muse from `SimpleDB_Blood` @ `38a006de3`</sub>
