# DSH Reminds

DSH Always On 是一只住在 macOS 桌面边缘的小桌宠。DeepSeek Harness 的任务跑完了，或正等你确认，它会用动作和气泡提醒你。点一下气泡，就能回到对应会话。

<p align="center"><img src="macos/Resources/characters/idle.png" width="180" alt="DS 娘桌宠和小鲸鱼"></p>

## 下载试用

[下载 v0.2.1 试用版](https://github.com/cfyofjackie/dsh-reminds/releases/tag/v0.2.1) · [所有版本](https://github.com/cfyofjackie/dsh-reminds/releases) · [安装与使用说明](docs/使用说明.md)

1. 在 Release 中下载 Apple Silicon 版 DMG，将 App 拖入「应用程序」。支持 macOS 14+ 和 M 系列 Mac。
2. 打开 App，在顶部菜单栏进入设置，选择「纯桌宠陪伴」或「任务通知伙伴」。
3. 选择任务通知伙伴后，点击「启用集成」。已启用旧集成的用户可点击「更新集成」，在方便时重新打开 DSH。

v0.2.1 支持 **DeepSeek Harness 0.2.2-rc.5** 和 **0.2.0-rc.2**。在 0.2.2-rc.5 上已实测单个任务完成后在其他 App 上收到气泡，并点击回到原会话。纯桌宠模式无需安装 DSH 或 Node.js。试装包采用临时签名，尚未通过 Apple 公证。

## 两种玩法

- **任务通知伙伴**：完成、失败、提问、批准和计划审阅会触发动作或气泡，点击可回到对应 DSH 会话。可设置气泡保留 5 秒、10 秒或直到打开，并选择全屏时的显示方式。
- **纯桌宠陪伴**：让它在九种动作中随机切换，也可固定播放喜欢的动作，例如吃饭、扔小鲸鱼和摸头。两个模式均从菜单栏管理。

<p align="center"><img src="docs/validation/smart-reminders-2026-10-04/chibi-planReview-light.png" width="300" alt="计划审阅气泡样例"> <img src="docs/validation/smart-reminders-2026-10-04/glass-success-dark.png" width="300" alt="任务完成气泡样例"></p>

v0.2.1 增加了多会话完成提示：一个任务完成时，气泡会显示仍在工作的会话数量，桌宠可以继续播放工作动画。真实 DSH 多会话、前台、全屏和锁屏恢复的验证进度见 [验证记录](docs/VALIDATION.md)。

任务提醒在本机处理，保存会话标题、状态和简短摘要。提问、批准和审阅均由你在 DSH 中完成。

## 从源码构建

开发需要 Xcode 27 / Swift 6.4+ 和 Node.js 24+。制作带自定义安装窗口的 DMG 还需要在当前 Python 环境中安装 `dmgbuild`。运行素材和插件构建源码均随仓库提供。

```sh
bash scripts/build-dmg.sh
```

脚本会从当前源码构建签名的试用 App，再生成 DMG，产物在 `dist/`。仅需 App 时运行 `bash scripts/build-app.sh`。也可运行 `npm --prefix plugin ci` 后打开 `macos/DSHAlwaysOn.xcodeproj`，选择 **DSH Always On / My Mac** 调试。

```sh
swift test --package-path macos
npm --prefix plugin run check
npm --prefix plugin test
```

- `macos/` 包含原生客户端、共享状态逻辑、素材及测试。
- `plugin/` 包含 DSH host、client 和本地桥接。
- `scripts/` 包含 App、DMG 构建和素材同步脚本。

[技术架构](docs/ARCHITECTURE.md) · [事件协议](docs/EVENTS.md) · [Xcode 开发](docs/Xcode开发.md)

欢迎在 [Issues](https://github.com/cfyofjackie/dsh-reminds/issues) 反馈。请附上 macOS 版本、芯片、DSH 版本和复现步骤，并遮住截图里的私人信息。DSH Always On 是独立桌面伴侣项目。
