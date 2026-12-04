# Petit Planet FPS Unlocker

解锁《Petit Planet（星布谷地）》PC 端的 60 帧上限，拖动滑条即可把帧率上限改到 1–360。

界面仿 [genshin-fps-unlock](https://github.com/34736384/genshin-fps-unlock)：FPS 数字框 + 滑条 + 自动启动 + 托盘。

![icon](app.ico)

## 下载

到 [Releases](../../releases/latest) 下载 `PetitPlanetFPS-v1.0.0.zip`，解压后只需要这些：

```
PetitPlanetFPS.exe     主程序
免UAC启动.cmd           推荐启动方式（装计划任务，免 UAC / 免 SmartScreen）
创建快捷方式.cmd         在桌面生成带图标的快捷方式
启动.cmd                 直接启动（会弹 UAC）
```

## 使用（两步）

1. 首次双击 **`免UAC启动.cmd`**：自动注册一个最高权限计划任务并启动（会请求一次管理员权限）；
2. 双击 **`创建快捷方式.cmd`**：桌面出现「Petit Planet FPS」图标，以后点它。

工具启动后会在托盘，双击托盘图标打开窗口；拖滑条即改帧率上限，游戏内立刻生效。

| 功能 | 说明 |
|---|---|
| 滑条 / 数字框 | 1–360，实时写入 |
| 启动游戏 | 由工具拉起游戏（反作弊会拦外部句柄） |
| 启动时自动运行游戏 | 可勾选 |
| 最小化 / 关闭到托盘 | 默认开启，继续锁帧 |
| 游戏退出自动退出 | 默认开启 |
| 检查更新 | 启动时自动查 GitHub Releases，`选项 → 检查更新` 手动查 |

## 原理

游戏里「帧率 30/60」最终写到 Unity 引擎的一个 int32 全局变量：

```
UnityPlayer.dll + 0x01E01E60   →   Application.targetFrameRate
```

工具每秒把它重写为目标值。偏移在同一客户端版本内固定（模块基址每次随机，工具用 `基址 + 偏移` 现算）。

| 项 | 值 |
|---|---|
| UnityPlayer.dll SHA256 | `0FEAD3335C0F4041B8919B5432FE4D29805CB246E0546FC8E610F7158CCA0157` |
| 大小 | 33,199,904 字节 |
| Unity | 2022.3.43f1 |

游戏更新后偏移会变，工具会校验（必须落在 PE 可写段、当前值合理）否则拒绝写入，重新校准后改 `PetitPlanetFpsUnlocker.ini` 里的 `offset=` 即可。

## 关于 UAC / SmartScreen

`PetitPlanet.exe` 自身清单是 `requireAdministrator`，所以工具必须管理员权限，未签名的 exe 直接从资源管理器双击会触发 SmartScreen。

`免UAC启动.cmd` 通过计划任务启动（任务计划程序直接 `CreateProcess`），不经过 Shell，因此既没有 UAC 也没有 SmartScreen。

## 自己编译

装 .NET Framework 4.x 后双击 `build.cmd`（调用系统自带 `csc.exe`，需要 `app.manifest`、`app.ico`）。

## 风险声明

本工具通过 `ReadProcessMemory` / `WriteProcessMemory` 修改游戏进程内存，**违反游戏用户协议**；游戏带 `KProtect.sys` / `HoYoKProtect.sys` 内核反作弊，**存在检测与封号风险，后果自负**。

工具只读写 `UnityPlayer.dll + 偏移` 处的单个 int32，不注入 DLL、不修改游戏文件。

## License

MIT
