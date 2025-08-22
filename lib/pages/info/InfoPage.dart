import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:wgit_app/pages/info/widget/InfoListItem.dart';
import 'package:wgit_app/pages/info/widget/ScreenRow.dart';

import '../../widgets/CustomRefresher.dart';
import '../../widgets/IEmpty.dart';
import 'model/infoItem.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  // 1. 创建 TextEditingController 实例
  late TextEditingController _textController;
  final FocusNode _searchFocusNode = FocusNode(); // 添加焦点节点控制

  List<InfoItemModel> items = [
    InfoItemModel(
      iconText: "中",
      iconBgColor: Color(0xFFE6F2FF),
      title: "中鑫金",
      subtitle: "交押金审核",
      time: "07-05 12:12:12",
      orderId: "订单号:202507051102154548233442",
    ),
    InfoItemModel(
      iconText: "易",
      iconBgColor: Color(0xFFE6F7FF),
      title: "易点金",
      subtitle: "退押金审核",
      time: "07-05 12:12:12",
      orderId: "订单号:202507051102154548233442",
    ),
    InfoItemModel(
      iconText: "WG",
      iconBgColor: Color(0xFFF0F5FF),
      title: "新增需求",
      subtitle: "07-05 12:12:12",
      time: "",
      orderId: "",
      additionalInfo: "##新发布需求:后台新增...",
    ),
  ];

  final IEmptyStats empty = IEmptyStats.empty();

  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

  void _onRefresh() async {
    await Future.delayed(Duration(milliseconds: 1000));
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    await Future.delayed(Duration(milliseconds: 1000));
    _refreshController.loadComplete();
  }

  // 执行搜索操作
  void _performSearch() {
    final searchText = _textController.text.trim();
    if (searchText.isNotEmpty) {
      print("执行搜索: $searchText");
      // 这里添加实际的搜索逻辑
    }
  }

  @override
  void initState() {
    _textController = TextEditingController();
    _searchFocusNode.addListener(() {
      if (!_searchFocusNode.hasFocus) {
        // 失去焦点时执行搜索
        _performSearch();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _textController.dispose(); // 销毁控制器避免内存泄漏
    _searchFocusNode.dispose(); // 释放焦点节点资源
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image(
          image: AssetImage('assets/navBar_logo.png'),
          width: 85,
          height: 28,
          fit: BoxFit.fill,
        ),
        actions: [
          IconButton(
            icon: Image(
              image: AssetImage('assets/navBar_scan.png'),
              width: 20,
              height: 20,
              fit: BoxFit.fill,
            ),
            onPressed: () {
              print('扫一扫');
            },
          ),
        ],
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          ScreenRow(
            textController: _textController,
            searchFocusNode: _searchFocusNode,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: CustomRefresher(
                refreshController: _refreshController,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                child: items.isNotEmpty
                    ? Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: ListView.builder(
                            shrinkWrap: true,
                            // 自适应高度
                            physics: ClampingScrollPhysics(),
                            // 禁用滚动溢出
                            padding: EdgeInsets.zero,
                            itemCount: items.length,
                            itemBuilder: (context, index) => Column(
                              children: [InfoListItem(item: items[index])],
                            ),
                          ),
                        ),
                      )
                    : IEmptyWidget(
                        image: empty.image,
                        text: empty.text,
                        width: 175,
                        height: 175,
                      ),
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Color(0XFFF5F5F5),
    );
  }
}
