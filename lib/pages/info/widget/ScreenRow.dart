import 'package:flutter/material.dart';

class ScreenRow extends StatelessWidget {
  const ScreenRow({
    super.key,
    required this.textController,
    required this.searchFocusNode,
  });

  final TextEditingController textController;
  final FocusNode searchFocusNode;

  // 筛选模块 通用样式
  BoxDecoration screenBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 12,bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 16,
        children: [
          Container(
            width: 98,
            height: 36,
            decoration: screenBoxDecoration(),
            alignment: Alignment.center,
            child: Text(
              '通知来源',
              style: TextStyle(fontSize: 14, color: Color(0XFF1A1A1A)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              height: 36,
              decoration: screenBoxDecoration(),
              alignment: Alignment.center,
              child: TextField(
                controller: textController,
                focusNode: searchFocusNode,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  // 完全去除边框
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                  // 自定义内边距
                  hintText: '输入搜索内容',
                  hintStyle: TextStyle(fontSize: 14, color: Color(0XFF999999)),
                  isCollapsed: true,
                ),
                style: TextStyle(fontSize: 14, color: Color(0XFF1A1A1A)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
