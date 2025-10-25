# iOS 17+ 兼容组件库

一个专门收集和维护 iOS 17+ 兼容的 SwiftUI 组件库。将 iOS 18+ 的新特性和效果移植到 iOS 17，让更多用户能够使用最新的视觉效果。

## 📱 支持版本

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## 🎯 项目目标

- ✅ 将 iOS 18+ 的新 API 移植到 iOS 17
- ✅ 保持与原生效果的视觉一致性
- ✅ 提供易用的组件接口
- ✅ 保持良好的性能表现

## 📦 组件列表

### 1. Camera Bottom Control (相机底部控制器)

一个仿 iOS 18 相机 App 底部分段控制器的组件，支持拖动切换、玻璃效果等。

**替换的 iOS 18+ API:**
- `.onGeometryChange()` → PreferenceKey 模式
- `.glassEffect()` → 自定义 Material 效果
- `.backgroundExtensionEffect()` → `.ignoresSafeArea()`

**特性:**
- ✨ 流畅的拖动手势切换
- 🎨 玻璃拟态效果
- 📱 支持横竖屏
- ♿️ 支持无障碍
- ⚡️ 高性能渲染

[查看详细文档](./CamBottomControl/README.md) | [查看兼容性说明](./iOS17_COMPATIBILITY.md)

---

## 🚀 使用方法

### 方式一：直接复制

1. 浏览组件目录
2. 复制所需的 Swift 文件到你的项目
3. 确保项目的 iOS 部署目标设置为 17.0+

### 方式二：源码参考

克隆仓库并在 Xcode 中打开对应组件的项目文件，查看完整实现。

```bash
git clone https://github.com/你的用户名/iOS17-Compatible-Components.git
cd iOS17-Compatible-Components
open CamBottomControl/CamBottomControl.xcodeproj
```

## 📖 组件目录结构

```
iOS17-Compatible-Components/
├── README.md                          # 主说明文档
├── LICENSE                            # 许可证
├── CamBottomControl/                  # 组件1：相机底部控制器
│   ├── CamBottomControl.xcodeproj/
│   ├── CamBottomControl/
│   │   ├── Helpers/                   # iOS 17 兼容层
│   │   │   ├── GeometryPreferences.swift
│   │   │   ├── GlassEffect.swift
│   │   │   └── BackgroundExtension.swift
│   │   ├── View/
│   │   │   └── CustomSegmnetedControl.swift
│   │   └── ...
│   ├── README.md                      # 组件详细说明
│   └── iOS17_COMPATIBILITY.md         # 兼容性技术文档
└── [更多组件...]
```

## 🛠 技术实现

所有组件都遵循以下原则：

1. **PreferenceKey 替代几何监听**
   - 使用 PreferenceKey 实现跨视图的尺寸和位置追踪
   - 替代 iOS 18+ 的 `.onGeometryChange()`

2. **Material + 渐变实现玻璃效果**
   - 使用 `.ultraThinMaterial` 作为基础
   - 叠加渐变和混合模式模拟玻璃反射
   - 替代 iOS 18+ 的 `.glassEffect()`

3. **传统 API 实现现代效果**
   - 充分利用 iOS 17 已有的 API
   - 通过组合实现新效果
   - 保持代码简洁和性能

## 🤝 贡献

欢迎贡献新的 iOS 17 兼容组件！

### 贡献指南

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingComponent`)
3. 提交你的修改 (`git commit -m 'Add some AmazingComponent'`)
4. 推送到分支 (`git push origin feature/AmazingComponent`)
5. 创建一个 Pull Request

### 组件要求

- ✅ 必须支持 iOS 17.0+
- ✅ 必须包含详细的 README 和技术文档
- ✅ 代码注释清晰（中英文均可）
- ✅ 提供使用示例
- ✅ 性能测试通过

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 🙏 致谢

- 感谢所有贡献者
- 灵感来源于 Apple 的设计语言
- 部分组件参考了社区的优秀实现

## 📮 联系方式

如有问题或建议，欢迎：
- 提交 Issue
- 发起 Discussion
- 提交 Pull Request

---

**Star ⭐️ 这个仓库如果它对你有帮助！**
