import 'package:flutter/material.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class ServicePriceDetailScreen extends StatelessWidget {
  final String title;
  final String price;

  const ServicePriceDetailScreen({
    super.key,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TDNavBar(
        title: title,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 价格卡片
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: TDTheme.of(context).brandNormalColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      '服务价格',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 服务详情
              TDCellGroup(
                title: '服务详情',
                cells: [
                  TDCell(
                    title: '服务类型',
                    note: title,
                  ),
                  TDCell(
                    title: '基础价格',
                    note: price,
                  ),
                  TDCell(
                    title: '服务时长',
                    note: '约30-60分钟',
                  ),
                  TDCell(
                    title: '服务范围',
                    note: '深圳市内',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 服务说明
              TDCellGroup(
                title: '服务说明',
                cells: [
                  TDCell(
                    title: '价格说明',
                    description: _getPriceDescription(),
                  ),
                  TDCell(
                    title: '注意事项',
                    description: _getNotice(),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 立即预约按钮
              SizedBox(
                width: double.infinity,
                height: 48,
                child: TDButton(
                  text: '立即预约',
                  size: TDButtonSize.large,
                  type: TDButtonType.fill,
                  shape: TDButtonShape.round,
                  onTap: () {
                    // TODO: 跳转到预约页面
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getPriceDescription() {
    switch (title) {
      case '贵重物品打捞':
        return '适用于手机、相机、首饰等贵重物品的打捞服务。价格包含设备使用费、人工费，不含物品修复费用。';
      case '普通物品打捞':
        return '适用于钥匙、钱包、衣物等普通物品的打捞服务。价格包含基础打捞费用。';
      case '水下环境检测':
        return '使用专业设备对水下环境进行检测，包括水质、能见度、深度等参数测量。具体价格根据检测范围而定。';
      case '水面清洁服务':
        return '提供水面漂浮物清理、水域保洁等服务。具体价格根据清洁面积和工作量而定。';
      default:
        return '具体服务价格可能根据实际情况有所调整，请以实际报价为准。';
    }
  }

  String _getNotice() {
    return '1. 服务前请确认打捞位置和大致深度\n2. 恶劣天气可能延期服务\n3. 打捞成功率受环境因素影响\n4. 预约后请保持电话畅通';
  }
}
