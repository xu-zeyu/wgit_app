import 'package:flutter/cupertino.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class CustomRefresher extends StatelessWidget {
  const CustomRefresher({
    super.key,
    required this.refreshController,
    this.child,
    this.onRefresh,
    this.onLoading,
    this.enablePullDown = true,
    this.enablePullUp = true,
    this.FootColor = const Color(0xFFF5F5F5),
  });

  // 下拉刷新控制器
  final RefreshController refreshController;

  //是否允许下拉
  final bool enablePullDown;

  //是否允许上拉
  final bool enablePullUp;

  // 进入下拉刷新时的回调
  final void Function()? onRefresh;
  final void Function()? onLoading;

  final Color FootColor;

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return RefreshConfiguration(
      maxOverScrollExtent: 26,
      //头部最大可以拖动的范围,如果发生冲出视图范围区域,请设置这个属性
      maxUnderScrollExtent: 20,
      // 底部最大可以拖动的范围
      enableScrollWhenRefreshCompleted: true,
      //这个属性不兼容PageView和TabBarView,如果你特别需要TabBarView左右滑动,你需要把它设置为true
      enableLoadingWhenFailed: false,
      child: SmartRefresher(
        controller: refreshController,
        enablePullDown: enablePullDown,
        enablePullUp: enablePullUp,
        onRefresh: onRefresh,
        onLoading: onLoading,
        header: CustomHeader(
          builder: (context, mode) {
            String refreshText = '下拉刷新';
            String refresh = 'assets/navBar_logo.png';
            if (mode == RefreshStatus.idle) {
              refreshText = "下拉刷新";
            } else if (mode == RefreshStatus.refreshing) {
              refresh = 'assets/refresh.gif';
              refreshText = "刷新中";
            } else if (mode == RefreshStatus.canRefresh) {
              refreshText = "松开刷新";
            } else if (mode == RefreshStatus.completed) {
              refreshText = "刷新完成";
            } else if (mode == RefreshStatus.failed) {
              refreshText = "刷新失败";
            }
            return SizedBox(
              height: 60.0,
              child: Center(
                child: Image.asset(
                  refresh,
                  fit: BoxFit.cover,
                  width: 85,
                  height: 28,
                ),
              ),
            );
          },
        ),
        footer: CustomFooter(
          builder: (context, mode) {
            Widget body;
            if (mode == LoadStatus.idle) {
              body = Text("继续加载看看吧!");
            } else if (mode == LoadStatus.loading) {
              body = CupertinoActivityIndicator();
            } else if (mode == LoadStatus.failed) {
              body = Text("加载失败,点击重试!");
            } else if (mode == LoadStatus.canLoading) {
              body = Text("松手,加载更多");
            } else {
              body = Text("-- 我们是有底线的 --");
            }
            return Container(
              height: 55.0,
              decoration: BoxDecoration(color: FootColor),
              child: Center(child: body),
            );
          },
        ),
        child: child,
      ),
    );
  }
}
