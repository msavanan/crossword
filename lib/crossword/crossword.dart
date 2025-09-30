import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CrossWord extends StatelessWidget {
  const CrossWord({super.key});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width * 0.6;
    final height = MediaQuery.sizeOf(context).height * 0.8;
    final itemCount = 15;
    final itemWidth = width / itemCount;
    final itemHeight = height / itemCount;
    return Container(
        width: width,
        height: height,
        color: Colors.black,
        margin: EdgeInsets.only(left: 16.0, top: 16.0),
        child: GridView.builder(
            itemCount: itemCount * itemCount,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: itemCount, childAspectRatio: width / height),
            itemBuilder: (BuildContext context, int index) {
              final isTextCell = (index % 15 != 0 || index % 3 != 0);
              return Container(
                width: itemWidth,
                height: itemHeight,
                decoration: isTextCell == false
                    ? null
                    : BoxDecoration(
                        color: Colors.red,
                        border: Border.all(color: Colors.black),
                      ),
                child: isTextCell == false
                    ? null
                    : InitialWord(
                        wordIndex: index,
                        child: Center(
                          child: TextCell(character: 'A'),
                        ),
                      ),
                // child: index == 0 || index % 15 == 0
                //     ? Center(
                //         child: Text((index / 15).toString(),
                //             textAlign: TextAlign.center),
                //       )
                //     : null,
              );
            }));
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
        text: newValue.text.toUpperCase(), selection: newValue.selection);
  }
}

// class SetBoxDecoration extends BoxDecoration {
//   final bool isTextCell;

//   SetBoxDecoration({
//     super.boxShadow,
//     super.gradient,
//     required this.isTextCell,
//   }) : super(
//           color: isTextCell ? Colors.red : Colors.black,
//           border: isTextCell ? Border.all(color: Colors.black) : null,
//         );
// }

class TextCell extends StatelessWidget {
  const TextCell({super.key, required this.character});
  final String character;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: TextEditingController(text: character),
      textCapitalization: TextCapitalization.characters,
      textAlign: TextAlign.center,
      textAlignVertical: TextAlignVertical.center,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]")),
        LengthLimitingTextInputFormatter(1),
        UpperCaseTextFormatter()
      ],
      decoration: InputDecoration(isDense: true, border: InputBorder.none),
    );
  }
}

class InitialWord extends StatelessWidget {
  const InitialWord({super.key, required this.child, required this.wordIndex});
  final Widget child;
  final int wordIndex;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Text(wordIndex.toString()),
      child,
    ]);
  }
}
