import 'package:flutter/material.dart';

// 1.エントリーポイントのメイン関数
void main() {

  // 2. MyAppを呼び出す
  runApp(const MyApp());
}


// MyAppのクラス
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    
    // 3.タイトルとテーマを設定する。画面の本体はMyHomePageで作る
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // このアプリのテーマを決める箇所
        //
        // 起動する際にはpowershell等で「flutter run」コマンドをたたく
        // サーバー起動後const Color.fromARGB()の引数を変えて、
        // 「r」を押すとホットリロードされてテーマの色が変わる
        //
        // なおホットリロードをした際にカウンタを動かしていてもカウンタはリセットされないことに注意
        // アプリの状態を元に戻す（カウンタを０に戻す）には再起動する必要がある
        //
        // 同様にほとんどのコード変更はホットリロードをすることでテストできる。
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 240, 112, 7)),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // このウィジッドはアプリのホーム画面にステートフルである
  //（外観に影響を与えるフィールドを含む State オブジェクト（以下で定義）を持つ）

  // このクラスは状態を設定している。 
  // 親クラス（この場合はAppウィジェット）から提供され、
  // Stateのビルドメソッドで使用される値（この場合はタイトル）を保持する。
  // Widgetサブクラスのフィールドは常に「final」とマークされる

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // このsetStateの呼び出しは、
      // FlutterフレームワークにこのStateに何らかの変更があったことを伝え、
      // 以下のbuildメソッドを再実行して、表示に更新された値を反映させる。
      // setState()を呼び出さずに_counterを変更した場合、buildメソッドは再度呼び出されず、
      // 何も起こらないように見える。
      _counter++;
      // ignore: avoid_print
      print("Helloworld");
    });
  }

  @override
  Widget build(BuildContext context) {
    // このメソッドは、setState が呼び出されるたびに再実行される。
    //たとえば、上記の _incrementCounter メソッドで実行される。
    //Flutter フレームワークはビルドメソッドの再実行を高速化するように最適化されているため、
    //ウィジェットのインスタンスを個別に変更するのではなく、更新が必要なものだけを再構築できる。
    return Scaffold(
      appBar: AppBar(
        // 試してみましょう: ここで色を特定の色 (たとえば Colors.amber など) に変更し、
        //ホット リロードをトリガーして、他の色はそのままで AppBar の色が変更されることを確認します。
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // ここでは、App.build メソッドによって作成された MyHomePage オブジェクトから値を取得し、
        // それを使用してアプリバーのタイトルを設定する。
        title: Text(widget.title),
      ),
      body: Center(
        // Center はレイアウトウィジェットで子要素を 1 つ取り、親要素の中央に配置する。
        child: Column(
          // Columnもレイアウトウィジェットで、子要素のリストを受け取り、それらを垂直方向に配置する。
          // デフォルトでは、子要素の水平方向のサイズに合わせてサイズが調整され、親要素と同じ高さになるように調整される。
          //
          // Column には列自体のサイズや子要素の配置を制御するための様々なプロパティがある。
          //ここでは、mainAxisAlignment を使用して子要素を垂直方向に中央揃えしている。
          //Columnは垂直方向であるため、ここでの主軸は垂直軸（交差軸は水平方向）。
          //
          // 試してみましょう: 「デバッグ ペイント」を呼び出す
          // (IDE で「デバッグ ペイントの切り替え」アクションを選択するか、コンソールで「p」を押す)。
          // 各ウィジェットのワイヤーフレームを表示
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
