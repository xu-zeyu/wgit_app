import 'package:flutter/material.dart';

import 'model/mySettingItem.dart';

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> with SingleTickerProviderStateMixin {
  bool _notificationsEnabled = false;
  bool _faceIdEnabled = true;
  bool _gestureLoginEnabled = false;

  late List<MySettingItem> settingItems;

  void _initializeSettingItems() {
    settingItems = [
      MySettingItem(
        icon: Icons.notifications_outlined,
        title: '消息通知',
        subtitle: _notificationsEnabled ? '已启用' : '未启用',
        trailing: Switch(
          value: _notificationsEnabled,
          onChanged: (value) {
            setState(() {
              _notificationsEnabled = value;
              _initializeSettingItems(); // 刷新设置项列表
            });
          },
          activeColor: const Color(0xFF1965FB),
        ),
      ),
      MySettingItem(
        icon: Icons.lock_outline,
        title: '修改密码',
        subtitle: '去修改',
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // 跳转到修改密码页面
        },
      ),
      MySettingItem(
        icon: Icons.fingerprint,
        title: '面容ID登录',
        subtitle: _faceIdEnabled ? '已启用' : '未启用',
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle,
              color: _faceIdEnabled ? const Color(0xFF1965FB) : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 4),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
        onTap: () {
          setState(() {
            _faceIdEnabled = !_faceIdEnabled;
            _initializeSettingItems(); // 刷新设置项列表
          });
        },
      ),
      MySettingItem(
        icon: Icons.gesture_outlined,
        title: '手势登录',
        subtitle: _gestureLoginEnabled ? '已启用' : '未启用',
        trailing: Switch(
          value: _gestureLoginEnabled,
          onChanged: (value) {
            setState(() {
              _gestureLoginEnabled = value;
              _initializeSettingItems(); // 刷新设置项列表
            });
          },
          activeColor: const Color(0xFF1965FB),
        ),
      ),
      MySettingItem(
        icon: Icons.feedback_outlined,
        title: '反馈建议',
        subtitle: '去建议',
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // 跳转到反馈建议页面
        },
      ),

      MySettingItem(
        icon: Icons.feedback_outlined,
        title: '反馈建议',
        subtitle: '去建议',
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // 跳转到反馈建议页面
        },
      ),
      MySettingItem(
        icon: Icons.feedback_outlined,
        title: '反馈建议',
        subtitle: '去建议',
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // 跳转到反馈建议页面
        },
      ),
      MySettingItem(
        icon: Icons.feedback_outlined,
        title: '反馈建议',
        subtitle: '去建议',
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // 跳转到反馈建议页面
        },
      ),
      MySettingItem(
        icon: Icons.feedback_outlined,
        title: '反馈建议',
        subtitle: '去建议',
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // 跳转到反馈建议页面
        },
      ),
      MySettingItem(
        icon: Icons.feedback_outlined,
        title: '反馈建议',
        subtitle: '去建议',
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // 跳转到反馈建议页面
        },
      ),
    ];
  }

  late ScrollController _scrollController;
  late AnimationController _rotationController;
  double _scrollOffset = 0.0;
  final double _maxScrollOffset = 200.0; // 最大滚动偏移量

  @override
  void initState() {
    super.initState();
    _initializeSettingItems();
    _scrollController = ScrollController()
      ..addListener(() {
        setState(() {
          // 计算滚动偏移量（0到_maxScrollOffset之间）
          _scrollOffset = _scrollController.offset.clamp(0.0, _maxScrollOffset);
        });
      });

    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  // 计算旋转角度（0到360度）
  double get _rotationAngle => (_scrollOffset / _maxScrollOffset) * 360.0;

  // 计算导航栏标题透明度
  double get _titleOpacity =>
      (_scrollOffset / _maxScrollOffset).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 130,
            backgroundColor: Colors.white,
            floating: false,
            pinned: true,
            snap: false,
            elevation: 0,
            title: AnimatedOpacity(
              opacity: _titleOpacity,
              duration: Duration.zero,
              child: Image.asset(
                'assets/navBar_logo.png',
                width: 85,
                height: 28,
                fit: BoxFit.fill,
              ),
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
            flexibleSpace: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final double avatarTopMargin =
                    (MediaQuery.of(context).padding.top);
                return FlexibleSpaceBar(
                  collapseMode: CollapseMode.pin,
                  stretchModes: [
                    StretchMode.blurBackground,
                    StretchMode.zoomBackground,
                  ],
                  background: Container(
                    color: const Color(0xFFF5F5F5),
                    padding: EdgeInsets.only(top: avatarTopMargin),
                    child: _buildUserInfo(avatarTopMargin),
                  ),
                );
              },
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.only(left: 12, right: 12),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => settingItems[index].buildSettingCard(),
                childCount: settingItems.length,
                addAutomaticKeepAlives: true,
                // 保持状态
                addRepaintBoundaries: true,
                // 添加重绘边界
                addSemanticIndexes: true,
                // 添加语义索引
                // 自定义语义索引回调
                semanticIndexCallback: (Widget widget, int localIndex) {
                  return localIndex;
                },
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Color(0XFFF5F5F5),
    );
  }

  // 构建用户信息区域
  Widget _buildUserInfo(double avatarTopMargin) {
    return Container(
      color: const Color(0xFFF5F5F5),
      padding: EdgeInsets.only(top: avatarTopMargin, left: 16, right: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 用户头像 - 添加旋转效果
          Transform.rotate(
            angle: _rotationAngle * (3.1415926535 / 180), // 角度转弧度
            child: Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: Color(0xFF1965FB),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  'WG',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // 用户名
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '李小虎',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 4),
                Text(
                  '账号: lixiaohu123',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
          ),
          // 编辑按钮
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Color(0xFF1965FB)),
            onPressed: () {
              // 跳转到编辑资料页面
            },
          ),
        ],
      ),
    );
  }
}
