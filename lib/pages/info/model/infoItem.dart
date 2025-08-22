import 'dart:ui';

class InfoItemModel {
  final String iconText; // 图标内的文字（如"中"、"易"、"WG"）
  final Color iconBgColor; // 图标背景色
  final String title; // 主要标题（如"中鑫金"）
  final String subtitle; // 子标题（如"交押金审核"）
  final String time; // 时间（如"07-05 12:12:12"）
  final String orderId; // 订单号
  final String? additionalInfo; // 额外信息（如"##新发布需求:后台新增..."）

   InfoItemModel({
    required this.iconText,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.orderId,
    this.additionalInfo,
  });
}