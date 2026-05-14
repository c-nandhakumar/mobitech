import 'package:flutter/material.dart';

class ReadMoreText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final int maxLines;

  const ReadMoreText({
    super.key,
    required this.text,
    this.style,
    this.maxLines = 2,
  });

  @override
  State<ReadMoreText> createState() => _ReadMoreTextState();
}

class _ReadMoreTextState extends State<ReadMoreText> {
  bool isExpanded = false;
  bool showToggle = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkOverflow());
  }

  void _checkOverflow() {
    final span = TextSpan(text: widget.text, style: widget.style);

    final tp = TextPainter(
      text: span,
      maxLines: widget.maxLines,
      textDirection: TextDirection.ltr,
    );

    final maxWidth = context.size?.width ?? MediaQuery.of(context).size.width;
    tp.layout(maxWidth: maxWidth);

    if (tp.didExceedMaxLines) {
      setState(() {
        showToggle = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Expanded(
      child: Text(
        widget.text,
        style: widget.style,
        maxLines: isExpanded ? null : widget.maxLines,
        overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
      ),
    );
    var button = TextButton(
      child: Text(isExpanded ? "Less" : "More"),

      onPressed: () => setState(() => isExpanded = !isExpanded),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [text, button],
    );
  }
}
