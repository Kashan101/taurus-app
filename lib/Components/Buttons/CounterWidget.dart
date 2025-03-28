import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Utils/Constants/ColorConstants.dart';

class CounterWidget extends StatefulWidget {
  final int initialValue;
  final ValueChanged<int> onChanged;

  const CounterWidget({super.key, required this.initialValue, required this.onChanged});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _currentValue = 1;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
  }

  void _increment() {
    setState(() {
      if (_currentValue < 99) {
        _currentValue++;
      }
    });
    widget.onChanged(_currentValue);
  }

  void _decrement() {
    setState(() {
      if (_currentValue > 1) {
        _currentValue--;
      }
    });
    widget.onChanged(_currentValue);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            _increment();
          },
          child: Container(
            width: 16.sp,
            height: 16.sp,
            padding: EdgeInsets.zero,
            margin: EdgeInsets.zero,
            decoration: BoxDecoration(
              border: Border.all(color: ColorConstants.appPrimaryColor),
              shape: BoxShape.circle,
            ),
            child: FittedBox(child: Icon(Icons.add, color: ColorConstants.appPrimaryColor)),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 13.w),
          child: SizedBox(
            width: 20.w,
            child: StaticLocalizedText(
              _currentValue.toString(),
              fontSize: 15.sp,
              fontWeight: FontWeight.w400,
              fontColor: ColorConstants.lightGray,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        InkWell(
          onTap: () {
            _decrement();
          },
          child: Container(
            width: 16.sp,
            height: 16.sp,
            padding: EdgeInsets.zero,
            margin: EdgeInsets.zero,
            decoration: BoxDecoration(
              border: Border.all(color: ColorConstants.appPrimaryColor),
              shape: BoxShape.circle,
            ),
            child: FittedBox(child: Icon(Icons.remove, color: ColorConstants.appPrimaryColor)),
          ),
        ),
      ],
    );
  }
}
