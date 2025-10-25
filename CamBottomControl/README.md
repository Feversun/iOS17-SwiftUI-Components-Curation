# Camera Bottom Control - 相机底部控制器

一个仿照 iOS 18 相机 App 的底部分段控制器组件，完全兼容 iOS 17+。

![Demo](demo.gif)

## ✨ 特性

- 🎯 **拖动手势** - 流畅的横向拖动切换选项
- 💎 **玻璃效果** - 高度还原的毛玻璃拟态设计
- 🌓 **深色模式** - 完美支持浅色/深色模式
- 📱 **响应式** - 自适应不同屏幕尺寸和方向
- ⚡️ **高性能** - 使用 PreferenceKey 优化性能
- ♿️ **无障碍** - 支持 VoiceOver 和动态字体

## 📋 要求

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## 🚀 安装

### 直接集成

将以下文件复制到你的项目：

```
Helpers/
├── GeometryPreferences.swift    # PreferenceKey 几何追踪
├── GlassEffect.swift            # 玻璃效果实现
└── BackgroundExtension.swift    # 背景扩展

View/
└── CustomSegmnetedControl.swift # 主控件
```

## 📖 使用方法

### 基础用法

```swift
import SwiftUI

struct ContentView: View {
    @State private var tabs: [SegmentedTab] = [
        .init(id: 0, title: "TIME LAPSE"),
        .init(id: 1, title: "SLO-MO"),
        .init(id: 2, title: "PHOTO"),
        .init(id: 3, title: "VIDEO"),
        .init(id: 4, title: "PORTRAIT"),
    ]
    
    var body: some View {
        CustomSegmnetedControl(
            initialIndex: 2,
            horizontalPadding: 70,
            tabs: $tabs
        ) { selectedIndex in
            print("Selected: \(tabs[selectedIndex].title)")
        }
    }
}
```

### 带手势状态回调

```swift
@State private var isGestureActive: Bool = false

CustomSegmnetedControl(
    initialIndex: 2,
    horizontalPadding: 70,
    tabs: $tabs
) { selectedIndex in
    print("Selected: \(selectedIndex)")
} gestureStatus: { isActive in
    isGestureActive = isActive
    // 可以根据手势状态调整其他 UI
}
```

## 🎨 自定义

### 调整选项

```swift
// 定义你的选项
@State private var tabs: [SegmentedTab] = [
    .init(id: 0, title: "选项1"),
    .init(id: 1, title: "选项2"),
    .init(id: 2, title: "选项3"),
]

// 设置初始选中项
initialIndex: 1

// 调整两侧按钮的偏移距离
horizontalPadding: 70
```

### 修改视觉效果

在 `GlassEffect.swift` 中调整参数：

```swift
// 修改玻璃效果的圆角
.clipShape(RoundedRectangle(cornerRadius: 22.5, style: .continuous))

// 修改高光渐变
LinearGradient(
    colors: [
        Color.white.opacity(0.25),  // 增加/减少高光强度
        Color.white.opacity(0.08),
        Color.white.opacity(0.02)
    ],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
)

// 修改阴影
.shadow(color: Color.black.opacity(0.12), radius: 10, x: 0, y: 4)
```

## 🔧 API 参考

### CustomSegmnetedControl

```swift
CustomSegmnetedControl(
    initialIndex: Int,              // 初始选中的索引
    horizontalPadding: CGFloat,     // 手势激活时的水平扩展距离
    tabs: Binding<[SegmentedTab]>,  // 选项数组绑定
    onTabSelection: (Int) -> Void,  // 选项切换回调
    gestureStatus: (Bool) -> Void   // 手势状态回调（可选）
)
```

### SegmentedTab

```swift
struct SegmentedTab: Identifiable {
    var id: Int           // 唯一标识符
    var title: String     // 显示文本
    var size: CGSize      // 自动计算的尺寸（无需手动设置）
}
```

## 🎯 工作原理

### iOS 18+ API 替换

| iOS 18+ API | iOS 17+ 替代方案 | 说明 |
|------------|----------------|------|
| `.onGeometryChange()` | PreferenceKey | 使用 `SizePreferenceKey` 追踪视图尺寸 |
| `.glassEffect()` | 自定义 Material | 组合 `.ultraThinMaterial` + 渐变 + 阴影 |
| `.backgroundExtensionEffect()` | `.ignoresSafeArea()` | 简单的安全区域忽略 |

### 核心技术

1. **PreferenceKey 几何追踪**
   ```swift
   .reportSize(id: tab.id)  // 报告尺寸
   .onPreferenceChange(SizePreferenceKey.self) { sizes in
       // 接收所有尺寸更新
   }
   ```

2. **玻璃效果实现**
   - 基础：`.ultraThinMaterial` 毛玻璃背景
   - 高光：白色渐变叠加
   - 边缘：细微的描边
   - 深度：柔和的阴影

3. **手势控制**
   - 使用 `DragGesture` 实现横向滑动
   - `@GestureState` 追踪手势状态
   - 根据拖动距离计算目标索引

## 📸 效果展示

### 基础效果
- 静止状态：紧凑的分段控制器
- 拖动时：两侧按钮平滑移出
- 选中态：高亮指示器跟随

### 动画细节
- 使用 `.interpolatingSpring` 实现流畅弹性动画
- 支持触觉反馈（`.sensoryFeedback`）
- 侧边渐变蒙层增强深度感

## ⚠️ 注意事项

1. **性能优化**
   - PreferenceKey 会在布局变化时触发
   - 避免在回调中执行耗时操作

2. **手势冲突**
   - 如果父视图也有手势，可能需要手势优先级调整
   - 使用 `.allowsHitTesting(false)` 避免指示器拦截手势

3. **尺寸计算**
   - 首次渲染时尺寸可能为 0
   - 使用 `.task` 在初始化时设置尺寸

## 🐛 问题排查

### 指示器不显示
- 检查 `centerPadding` 是否正确计算
- 确认 `activeIndex` 已正确初始化

### 手势不响应
- 检查是否有视图设置了 `.allowsHitTesting(false)`
- 确认手势识别器的 `minimumDistance` 参数

### 动画卡顿
- 检查是否在主线程执行
- 确认没有复杂的视图层级

## 📚 参考资料

- [iOS 17 兼容性完整文档](../iOS17_COMPATIBILITY.md)
- [SwiftUI PreferenceKey 文档](https://developer.apple.com/documentation/swiftui/preferencekey)
- [Material 视觉效果](https://developer.apple.com/documentation/swiftui/material)

## 📄 许可证

MIT License - 详见 [LICENSE](../LICENSE)

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

如果这个组件对你有帮助，请给仓库点个 ⭐️
