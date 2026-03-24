# 処刑 / 处刑 / Shosu (Execution) in SwiftUI
## 简介 Intro
本作属于游戏 **《魔法少女的魔女审判》** 的**二次创作**应用程序，基于 SwiftUI 为适配 iOS 操作系统而重写的 [Shosu 安卓应用](https://github.com/PolarisSdesu/shosu) by [GBXIN](https://github.com/PolarisSdesu)。
  
This is a **fan-made** application based on the game *Magical Girl Witch Trials* (「魔法少女ノ魔女裁判」), rewritten in SwiftUI for iOS. The original [shosu Android](https://github.com/PolarisSdesu/shosu) application was created by [GBXIN](https://github.com/PolarisSdesu).

<img src="./introImg.png">

## 运行条件 Requirements
- 最低系统版本支持： **iOS (iPadOS) 15.0**
- 推荐系统版本： **iOS 16.0** 或更高，iPhone 会支持播放 AHAP 震动文件。
<br><br>
- The lowerest OS version supported: **iOS(iPadOS) 15.0**
- The recommended OS version: **iOS 16.0** or higher, iPhone will support playing AHAP haptic files.

## 安装方法 Installation Methods
- 通过 **macOS** 设备上提前准备好 **Xcode** 进行编译安装此应用程序，需要在 [Release](https://github.com/Spelshinoka/shosu_SwiftUI/releases/tag/1.0.0) 页面下载源代码并**使用 Xcode 打开 shosu.xcodeproj**，**登录 Apple Account** 到 Xcode, 在 shosu 工程文件的**工程编辑器**中，更改 Target - shosu - Signing & Capabilities - Team 为你自己的 Apple Account (Personal)，连接 iOS 设备后选择对应的设备进行编译安装本应用程序。**(需要 macOS 设备)**
- 通过 [Release](https://github.com/Spelshinoka/shosu_SwiftUI/releases/tag/1.0.0) 页面**下载 shosu.ipa 文件**，使用第三方工具（如 [AltStore](https://altstore.io/)、[Sideloadly](https://sideloadly.io/)、[iOS App Signer](https://github.com/DanTheMan827/ios-app-signer)）进行安装 shosu.ipa。**（风险自担）**
<br><br>
- Compile and install this application on a **macOS** device with **Xcode**. You need to download the source code from the [Release](https://github.com/Spelshinoka/shosu_SwiftUI/releases/tag/1.0.0) page and **open shosu.xcodeproj with Xcode**. Then **sign in to your Apple Account** in Xcode. Open the **Project Editor** of shosu and change the Team to your own Apple Account (Personal) at Target - shosu - Signing & Capabilities. After connecting your iOS device, select the corresponding device to compile and install this application. **(macOS device required)**
- **Download the shosu.ipa file** from the [Release](https://github.com/Spelshinoka/shosu_SwiftUI/releases/tag/1.0.0) page. Use a third-party tool (such as [AltStore](https://altstore.io/), [Sideloadly](https://sideloadly.io/), [iOS App Signer](https://github.com/DanTheMan827/ios-app-signer)) to install shosu.ipa. **(USE AT YOUR OWN RISK)**

## 声明 Declaration
本作品中使用的 **AHAP 震动文件**由 Github 开源项目 [AHAPpy](https://github.com/samroman3/AHAPpy) 基于 .wav 文件生成。
  
The **AHAP haptic files** used in this product was generated from .wav files based on the open-source Github project [AHAPpy](https://github.com/samroman3/AHAPpy).