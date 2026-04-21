import 'package:flutter/material.dart';

class DataTable extends StatelessWidget {
  final List<String> columns;
  final List<List<String>> rows;

  const DataTable({
    Key? key,
    required this.columns,
    required this.rows,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Material(
        child: Table(
          columnWidths: {
            for (int i = 0; i < columns.length; i++)
              i: FixedColumnWidth(150.0),
          },
          border: TableBorder.all(),
          children: [
            // Encabezado
            TableRow(
              decoration: BoxDecoration(
                color: Colors.blue.shade200,
              ),
              children: columns
                  .map((column) => Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          column,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ))
                  .toList(),
            ),
            // Filas de datos
            ...rows
                .map(
                  (row) => TableRow(
                    children: row
                        .map((cell) => Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                cell,
                                textAlign: TextAlign.center,
                              ),
                            ))
                        .toList(),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }
}
