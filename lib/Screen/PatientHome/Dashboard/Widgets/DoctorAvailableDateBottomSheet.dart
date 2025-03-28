import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void doctorAvailableDateBottomSheet(BuildContext context, Function(DateTime) onDateSelected) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Doctor by filter by date",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                DateTime? selectedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (selectedDate != null) {
                  onDateSelected(selectedDate);
                  Navigator.pop(context); // Close bottom sheet
                }
              },
              child: Text("Pick a Date"),
            ),
          ],
        ),
      );
    },
  );
}
