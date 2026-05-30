import 'package:flutter/material.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'service_price_detail_screen.dart';

class ServicePriceListScreen extends StatelessWidget {
  const ServicePriceListScreen({super.key});

  final List<Map<String, String>> _priceList = const [
    {'title': '贵重物品打捞', 'price': '699元'},
    {'title': '普通物品打捞', 'price': '499元'},
    {'title': '水下环境检测', 'price': '面议'},
    {'title': '水面清洁服务', 'price': '面议'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TDNavBar(
        title: '服务价格',
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(16),
          children: [
            // 价格列表
            TDCellGroup(
              cells: _priceList.map((item) {
                return TDCell(
                  title: item['title']!,
                  note: item['price']!,
                  arrow: true,
                  onClick: (cell) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ServicePriceDetailScreen(
                          title: item['title']!,
                          price: item['price']!,
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
