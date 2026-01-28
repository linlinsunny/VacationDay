# vday

## 项目简介 | Project Introduction

vday 是一个用于管理和展示节日信息的 macOS/iOS 应用。它支持节日的添加、编辑、删除，并以美观的界面展示节日列表。

vday is a macOS/iOS app for managing and displaying holiday information. It supports adding, editing, and deleting holidays, and presents the holiday list with a beautiful UI.

## 主要功能 | Main Features

- 节日列表展示
- 节日添加、编辑、删除
- 节日详情查看
- 设置界面
數據源
https://github.com/NateScarlet/holiday-cn

- Holiday list display
- Add, edit, and delete holidays
- View holiday details
- Settings view

holiday data source
https://github.com/NateScarlet/holiday-cn


## 文件结构 | File Structure

- `vadyApp.swift`：应用入口 | App entry point
- `MenuContentView.swift`：主菜单视图 | Main menu view
- `HolidayService.swift`：节日数据服务 | Holiday data service
- `Holiday.swift`：节日模型 | Holiday model
- `HolidayEvent.swift`：节日事件模型 | Holiday event model
- `SettingsView.swift`：设置界面 | Settings view
- `Assets.xcassets/`：资源文件 | Asset files
- `Info.plist`：配置信息 | Configuration info

## 如何运行 | How to Run

1. 使用 Xcode 打开 `vday.xcodeproj`。
2. 选择目标设备（Mac 或 iOS 模拟器）。
3. 点击运行按钮（▶️）启动应用。

1. Open `vday.xcodeproj` with Xcode.
2. Select the target device (Mac or iOS simulator).
3. Click the Run button (▶️) to launch the app.

## 环境要求 | Requirements

- macOS 12.0 及以上 / iOS 15.0 及以上
- Xcode 13 及以上

- macOS 12.0+ / iOS 15.0+
- Xcode 13+

## 许可证 | License

本项目采用 MIT 许可证。

This project is licensed under the MIT License.
