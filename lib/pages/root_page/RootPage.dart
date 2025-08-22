import 'package:flutter/material.dart';
import 'package:wgit_app/pages/root_page/widget/TabBarIcon.dart';

import '../info/InfoPage.dart';
import '../my/MyPage.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  //pageView 构造器
  PageController? _controller;

  int _currentIndex = 0; // 当前选中的底部导航索引

  // 定义上一次选中 item的索引
  int lastIndex = 0;

  // 定义底部导航对应的页面
  List<Widget> pageList = const [
    InfoPage(),
    MyPage()
  ];

  @override
  void initState() {
    _controller = PageController();
    super.initState();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        physics: NeverScrollableScrollPhysics(),
        children:  pageList.map((page) {
          return AnimatedBuilder(
            animation: _controller!,
            builder: (context, child) {
              // 获取当前页面位置
              final pagePosition = _controller!.position.hasContentDimensions
                  ? (_controller!.page! - _currentIndex).abs()
                  : 0.0;

              // 动态计算缩放和透明度
              final scale = 1.0 - pagePosition * 0.1;
              final opacity = 1.0 - pagePosition * 0.5;

              return Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: child,
                ),
              );
            },
            child: page, // 静态子树不重建
          );
        }).toList(),
      ),
      // 2. 底部导航栏
      bottomNavigationBar: Theme(
        data: ThemeData(
          //点击时的背景色设置为透明色
          splashColor: Colors.transparent,
          // 长按时的背景色设置为透明色
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          //选中字体大小
          selectedFontSize: 12.0,
          //未选中字体大小
          unselectedFontSize: 11.0,
          selectedItemColor: Color(0xFF1965FB),
          unselectedItemColor: Color(0xFF1A1A1A),
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          // 监听底部导航点击事件
          onTap: (int index) {
            // 解决同一个item点击时一直重置帧动画
            if (lastIndex == index) return;
            _controller?.jumpToPage(index);
            lastIndex = index;
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: TabBarIcon(assetsPath: 'info'),
              activeIcon: TabBarIcon(assetsPath: 'info_active'),
              label: '消息',
            ),
            BottomNavigationBarItem(
              icon: TabBarIcon(assetsPath: 'my'),
              activeIcon: TabBarIcon(assetsPath: 'my_active'),
              label: '我的',
            ),
          ],
        ),
      ),
    );
  }
}
