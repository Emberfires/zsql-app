import 'package:flutter/material.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'service_price_list_screen.dart';
import 'booking_form_screen.dart';
import 'customer_service_screen.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TDNavBar(
        title: '服务',
        centerTitle: true,
        useDefaultBack: false,
      ),
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(16),
          children: [
            // 产品图片
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=A professional underwater salvage drone with yellow and black color scheme, modern industrial design, floating on clear blue water, product photography style, clean background, high quality 3D render&image_size=landscape_16_9',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.image,
                      size: 64,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // 预约服务按钮
            SizedBox(
              width: double.infinity,
              height: 48,
              child: TDButton(
                text: '预约服务',
                theme: TDButtonTheme.primary,
                size: TDButtonSize.large,
                shape: TDButtonShape.round,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BookingFormScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // 三个入口
            TDCellGroup(
              cells: [
                TDCell(
                  title: '服务价格',
                  leftIcon: TDIcons.wallet,
                  arrow: true,
                  onClick: (cell) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ServicePriceListScreen(),
                      ),
                    );
                  },
                ),
                TDCell(
                  title: '预约记录',
                  leftIcon: TDIcons.calendar,
                  arrow: true,
                  onClick: (cell) {
                    // TODO: 跳转到预约记录页面
                  },
                ),
                TDCell(
                  title: '客户服务',
                  leftIcon: TDIcons.service,
                  arrow: true,
                  onClick: (cell) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CustomerServiceScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
