import 'package:flutter/cupertino.dart';

class IEmptyStats {
  final ImageProvider image;
  final String text;

  IEmptyStats({required this.image, required this.text});

  static IEmptyStats empty({String text = '暂无数据~'}) =>
      IEmptyStats(image: AssetImage('assets/empty/no_data.png'), text: text);
}

class IEmptyWidget extends StatefulWidget {
  const IEmptyWidget({
    super.key,
    required this.image,
    required this.text,
    this.width,
    this.height,
  });

  final ImageProvider image;

  final String text;

  final double? width;

  final double? height;

  @override
  State<IEmptyWidget> createState() => _IEmptyWidgetState();
}

class _IEmptyWidgetState extends State<IEmptyWidget> {
  bool _isOnline = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image(image: widget.image, width: widget.width, height: widget.height),
        Text(widget.text),
      ],
    );
  }
}
