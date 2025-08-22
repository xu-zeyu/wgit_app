import 'package:flutter/cupertino.dart';

class TabBarIcon extends StatelessWidget {
  const TabBarIcon({
    super.key,
    required this.assetsPath
  });

  final String assetsPath;

  @override
  Widget build(BuildContext context) {
    return Image(
      image: AssetImage('assets/tabBar/tabBar_$assetsPath.png'),
      fit: BoxFit.fill,
      width: 26,
      height: 26,
    );
  }
}
