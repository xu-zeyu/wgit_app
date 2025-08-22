// 性能优化：将列表项拆分为独立的Widget
import 'package:flutter/material.dart';

import '../model/infoItem.dart';

class InfoListItem extends StatelessWidget {
  const InfoListItem({super.key, required this.item});

  final InfoItemModel item;


  @override
  Widget build(BuildContext context) {
    Color textColor = const Color(0xFF1A1A1A);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        // borderRadius: BorderRadius.circular(8.0), // 列表项圆角
      ),
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 左侧圆形图标
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: item.iconBgColor,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Center(
              child: Text(
                item.iconText,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
          ),

          SizedBox(width: 12),

          // 右侧文本内容
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 第一行：标题和子标题
                Row(
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color:textColor,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      item.subtitle,
                      style: TextStyle(fontSize: 14, color: Color(0xFF666666)),
                    ),
                    Spacer(),
                    Text(
                      item.time,
                      style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
                    ),
                  ],
                ),

                SizedBox(height: 8),

                // 第二行：订单号或额外信息
                if (item.orderId.isNotEmpty) Text(
                  item.orderId,
                  style: TextStyle(fontSize: 12, color: Color(0xFF999999)),
                ),

                if (item.additionalInfo != null) ...[
                  SizedBox(height: 4),
                  Text(
                    item.additionalInfo!,
                    style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
