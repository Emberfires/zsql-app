import 'package:flutter/material.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'webview_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback? onBookService;
  const HomeScreen({super.key, this.onBookService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TDNavBar(
        titleWidget: const Text(
          '智拾清澜',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        useDefaultBack: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          child: Column(
            children: [
              // 顶部轮播图
              _buildCarousel(context),
              // 内容区域
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    // 标题
                    const Text(
                      '智拾清澜',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2196F3),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // 副标题
                    const Text(
                      '低成本、低风险、全水域，让水下打捞不再难',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '深圳市第二高级中学创客团队',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // 立即预约按钮
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: TDButton(
                        text: '立即预约服务',
                        theme: TDButtonTheme.primary,
                        size: TDButtonSize.large,
                        shape: TDButtonShape.round,
                        onTap: () {
                          onBookService?.call();
                        },
                      ),
                    ),
                  ],
                ),
              ),
              // 数据统计
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(
                      value: '10+',
                      label: '景区',
                      subLabel: '服务覆盖',
                    ),
                    _StatItem(
                      value: '15-30',
                      label: '分钟完成',
                      subLabel: '打捞效率',
                    ),
                    _StatItem(
                      value: '0',
                      label: '人员下水',
                      subLabel: '安全保障',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // 推荐案例
              _buildRecommendedCases(context),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendedCases(BuildContext context) {
    final List<Map<String, String>> cases = [
      {
        'title': '深圳湾公园手机打捞',
        'desc': '游客手机不慎落入水中，团队接到预约后30分钟内完成打捞，手机完好无损归还失主。',
        'image': 'https://picsum.photos/120/90?random=4',
        'htmlPath': 'assets/cases/case1_shenzhen_bay.html',
      },
      {
        'title': '欢乐海岸景观池维护',
        'desc': '定期清理景观池底部杂物，保持水域清洁，全程无需人员下水作业。',
        'image': 'https://picsum.photos/120/90?random=5',
        'htmlPath': 'assets/cases/case2_happy_coast.html',
      },
      {
        'title': '大梅沙海滩应急救援',
        'desc': '快速响应游客遗失物品打捞需求，15分钟完成定位打捞，获得游客好评。',
        'image': 'https://picsum.photos/120/90?random=6',
        'htmlPath': 'assets/cases/case3_dameisha.html',
      },
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题
          Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  color: const Color(0xFF2196F3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                '推荐案例',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...cases.map((caseItem) => _buildCaseCard(context, caseItem)),
        ],
      ),
    );
  }

  Widget _buildCaseCard(BuildContext context, Map<String, String> caseItem) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WebViewScreen(
              url: 'file:///android_asset/flutter_assets/${caseItem['htmlPath']}',
              title: caseItem['title'] ?? '案例详情',
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 左侧图片
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.network(
                caseItem['image']!,
                width: 100,
                height: 75,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            // 右侧文字内容
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    caseItem['title']!,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    caseItem['desc']!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarousel(BuildContext context) {
    final List<String> bannerImages = [
      'https://picsum.photos/400/200?random=1',
      'https://picsum.photos/400/200?random=2',
      'https://picsum.photos/400/200?random=3',
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: PageView.builder(
          itemCount: bannerImages.length,
          itemBuilder: (context, index) {
            return Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  bannerImages[index],
                  fit: BoxFit.cover,
                ),
                // 渐变遮罩
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withAlpha((255 * 0.3).round()),
                      ],
                    ),
                  ),
                ),
                // 标签
                if (index == 0)
                  Positioned(
                    left: 12,
                    bottom: 32,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2196F3),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        '团队测试图',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final String subLabel;

  const _StatItem({
    required this.value,
    required this.label,
    required this.subLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2196F3),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subLabel,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
