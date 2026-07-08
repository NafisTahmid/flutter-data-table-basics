import 'package:data_table_tutorial/data.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Coin> coins = List.from(dummyCoins);
  bool _isAsscSort = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildUI());
  }

  Widget _buildUI() {
    return SafeArea(
      child: SizedBox.expand(
        child: SingleChildScrollView(
          child: DataTable(columns: _createColumns(), rows: _createRows()),
        ),
      ),
    );
  }

  List<DataColumn> _createColumns() {
    return [
      const DataColumn(label: const Text("ID")),
      DataColumn(
        label: const Text("Name"),
        onSort: (columnIndex, _) {
          setState(() {
            if (_isAsscSort) {
              coins.sort((a, b) => a.name.compareTo(b.name));
            } else {
              coins.sort((a, b) => b.name.compareTo(a.name));
            }
            _isAsscSort = !_isAsscSort;
          });
        },
      ),
      const DataColumn(label: const Text("Chain")),
      DataColumn(
        label: const Text("Price"),
        onSort: (columnIndex, _) {
          setState(() {
            if (_isAsscSort) {
              coins.sort((a, b) => a.price.compareTo(b.price));
            } else {
              coins.sort((a, b) => b.price.compareTo(a.price));
            }
            _isAsscSort = !_isAsscSort;
          });
        },
      ),
      DataColumn(
        label: const Text("Change 24H"),
        onSort: (columnIndex, _) {
          setState(() {
            if (_isAsscSort) {
              coins.sort((a, b) => a.change24h.compareTo(b.change24h));
            } else {
              coins.sort((a, b) => b.change24h.compareTo(a.change24h));
            }
            _isAsscSort = !_isAsscSort;
          });
        },
      ),
    ];
  }

  List<DataRow> _createRows() {
    return coins.map((coin) {
      return DataRow(
        cells: [
          DataCell(Text(coin.id.toString())),
          DataCell(Text(coin.name.toString())),
          DataCell(Text(coin.chainName.toString())),
          DataCell(Text(coin.price.toString())),
          DataCell(
            Text(
              coin.change24h.toString(),
              style: TextStyle(
                color: coin.change24h >= 0 ? Colors.green : Colors.red,
              ),
            ),
          ),
        ],
      );
    }).toList();
  }
}
