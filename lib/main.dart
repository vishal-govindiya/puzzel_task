import 'package:flutter/material.dart';

void main() => runApp(SudokuApp());

class SudokuApp extends StatelessWidget {
  const SudokuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sudoku UI Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SudokuHomePage(),
    );
  }
}

class SudokuHomePage extends StatefulWidget {
  const SudokuHomePage({super.key});

  @override
  State<SudokuHomePage> createState() => _SudokuHomePageState();
}

class _SudokuHomePageState extends State<SudokuHomePage> {
  List<List<int>> board = List.generate(9, (_) => List.filled(9, 0));
  final List<List<int>> _starter = [
    [0, 0, 4, 0, 2, 0, 0, 0, 0],
    [2, 0, 0, 8, 1, 0, 6, 4, 0],
    [6, 1, 0, 0, 5, 0, 0, 2, 7],
    [0, 2, 0, 7, 0, 0, 4, 0, 6],
    [0, 0, 0, 0, 8, 0, 0, 0, 5],
    [0, 9, 0, 3, 6, 0, 0, 8, 5],
    [5, 0, 0, 0, 0, 0, 3, 0, 7],
    [0, 0, 8, 0, 5, 1, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
  ];
  int? selectedRow;
  int? selectedCol;

  @override
  void initState() {
    super.initState();
    for (int r = 0; r < 9; r++) {
      for (int c = 0; c < 9; c++) {
        board[r][c] = _starter[r][c];
      }
    }
  }

  void onCellTap(int row, int col) {
    setState(() {
      selectedRow = row;
      selectedCol = col;
    });
  }

  void onNumberPressed(int number) {
    if (selectedRow == null || selectedCol == null) return;
    if (_starter[selectedRow!][selectedCol!] != 0) return;

    setState(() {
      board[selectedRow!][selectedCol!] = number;
    });
  }

  Widget buildCell(int r, int c) {
    final int value = board[r][c];
    final bool isStarter = _starter[r][c] != 0;
    final bool isSelected = (selectedRow == r && selectedCol == c);
    return GestureDetector(
      onTap: () => onCellTap(r, c),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withOpacity(0.15) : Colors.white,
          border: Border(
            top: BorderSide(width: r % 3 == 0 ? 2.0 : 0.5, color: Colors.black),
            left:
                BorderSide(width: c % 3 == 0 ? 2.0 : 0.5, color: Colors.black),
            right: BorderSide(width: (c == 8) ? 2.0 : 0.5, color: Colors.black),
            bottom:
                BorderSide(width: (r == 8) ? 2.0 : 0.5, color: Colors.black),
          ),
        ),
        child: Center(
          child: Text(
            value == 0 ? '' : value.toString(),
            style: TextStyle(
              fontSize: 22,
              fontWeight: isStarter ? FontWeight.bold : FontWeight.w500,
              color: isStarter ? Colors.black : Colors.blue[800],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(15)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12.0, vertical: 5),
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.brightness_6_outlined),
                        tooltip: 'Change Theme',
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.share_outlined),
                        tooltip: 'Share Game',
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings_outlined),
                        tooltip: 'Settings',
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Easy',
                    style: TextStyle(fontSize: 15),
                  ),
                  Text(
                    'Modern: 0/3',
                    style: TextStyle(fontSize: 15),
                  ),
                  Text(
                    '00:05 ||',
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
            Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  margin: EdgeInsets.all(8),
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 9,
                    ),
                    itemCount: 9 * 9,
                    itemBuilder: (context, index) {
                      final r = index ~/ 9;
                      final c = index % 9;
                      return buildCell(r, c);
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Icon(Icons.undo),
                      Text(
                        'Undo',
                        style: TextStyle(fontSize: 10),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.backspace_outlined),
                      Text(
                        'Erase',
                        style: TextStyle(fontSize: 10),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.edit),
                      Text(
                        'Notes',
                        style: TextStyle(fontSize: 10),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.lightbulb_outline),
                      Text(
                        'Hint',
                        style: TextStyle(fontSize: 10),
                      )
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 6,
                      children: List.generate(9, (i) {
                        final num = i + 1;
                        return GestureDetector(
                          onTap: () => onNumberPressed(num),
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(5)),
                            height: 40,
                            width: 30,
                            child: Center(
                              child: Text(
                                num.toString(),
                                style: TextStyle(
                                    color: Colors.blue.shade900,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
