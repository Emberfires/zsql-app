# ZSQL 项目规则

## 项目概述
- **项目名称**: 智拾清澜 (ZSQL)
- **项目类型**: Flutter 跨平台移动应用
- **Dart SDK**: ^3.11.5
- **主要平台**: Android, iOS

## 代码规范

### Dart/Flutter 规范
1. **命名规范**
   - 文件名使用小写下划线命名法 (snake_case): `home_screen.dart`
   - 类名使用大驼峰命名法 (PascalCase): `HomeScreen`
   - 变量和函数使用小驼峰命名法 (camelCase): `selectedIndex`
   - 常量使用小写下划线命名法: `defaultPadding`

2. **导入规范**
   - 使用相对路径导入项目内部文件: `import 'screens/home_screen.dart';`
   - 包导入放在项目导入之前
   - 按字母顺序排序导入

3. **Widget 构建规范**
   - 优先使用 `const` 构造函数
   - 使用 `super.key` 传递 key 参数
   - 复杂 UI 拆分为独立方法或 Widget

4. **状态管理**
   - 当前使用 StatefulWidget 进行状态管理
   - 状态变量以下划线开头: `_selectedIndex`

## 项目结构

```
lib/
├── main.dart              # 应用入口
├── screens/               # 页面
│   ├── home_screen.dart   # 首页
│   ├── discover_screen.dart # 发现页
│   └── profile_screen.dart  # 个人中心
├── widgets/               # 可复用组件 (待创建)
├── models/                # 数据模型 (待创建)
├── services/              # 业务服务 (待创建)
└── utils/                 # 工具函数 (待创建)
```

## 开发规范

### UI 设计
- **使用 TDesign Flutter 组件库** (`tdesign_flutter`)
- **禁止使用 Material Design 3 组件**
- 主题色: `#2196F3` (蓝色)
- 字体: PingFang SC
- 支持亮色/暗色主题

### TDesign 组件使用规范
1. **按钮**: 使用 `TDButton` 替代 `ElevatedButton`/`TextButton`
2. **输入框**: 使用 `TDInput` 替代 `TextField`
3. **卡片**: 使用 `TDCard` 替代 `Card`
4. **导航栏**: 使用 `TDNavBar` 替代 `AppBar`
5. **标签栏**: 使用 `TDBottomTabBar` 替代 `BottomNavigationBar`
6. **对话框**: 使用 `TDDialog` 替代 `AlertDialog`
7. **列表**: 使用 `TDCell` 替代 `ListTile`
8. **加载**: 使用 `TDLoading` 替代 `CircularProgressIndicator`

### 安装 TDesign
```bash
flutter pub add tdesign_flutter
```

### 导入方式
```dart
import 'package:tdesign_flutter/tdesign_flutter.dart';
```

### 依赖管理
- 使用 `flutter pub add` 添加依赖
- 定期运行 `flutter pub upgrade` 更新依赖
- 避免使用未维护的包

## 常用命令

```bash
# 运行应用
flutter run

# 代码分析
flutter analyze

# 格式化代码
dart format .

# 运行测试
flutter test

# 构建 APK
flutter build apk

# 构建 iOS
flutter build ios
```

## 代码分析配置

项目使用 `analysis_options.yaml` 配置代码分析规则：
- 基础规则来自 `package:flutter_lints/flutter.yaml`
- 可根据需要自定义规则

## 注意事项

1. 提交代码前务必运行 `flutter analyze` 确保无错误
2. 使用 `dart format .` 格式化代码
3. 保持代码简洁，避免过度工程化
4. 添加必要的注释说明复杂逻辑
