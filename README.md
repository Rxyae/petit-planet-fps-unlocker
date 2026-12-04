# Petit Planet FPS Unlocker

解锁《Petit Planet（星布谷地）》PC 端的 60 帧上限：拖动滑条即可把帧率上限调到 1–360。

![icon](app.ico)

## 下载

到 [Releases](../../releases/latest) 下载 `PetitPlanetFPS-v1.0.0.zip`：

```
PetitPlanetFPS.exe        主程序
创建桌面快捷方式.cmd       在桌面生成带图标的快捷方式
app.ico                   图标
README.txt                说明
```

## 使用

1. 双击 `创建桌面快捷方式.cmd`，桌面出现「Petit Planet FPS」；
2. 双击快捷方式启动（游戏本体是管理员进程，工具需要管理员权限）；
3. 工具自动拉起游戏并接管，拖滑条即可改帧率上限；
4. 默认收在托盘，双击托盘图标展开；游戏退出时工具自动退出。

> 首次运行如果遇到「Windows 已保护你的电脑」，点「更多信息 → 仍要运行」。

## 功能

| 功能 | 说明 |
|---|---|
| 滑条 / 数字框 | 1–360，实时写入 |
| 启动游戏 | 由工具拉起游戏（反作弊会拦外部句柄） |
| 启动时自动运行游戏 | 可勾选 |
| 最小化 / 关闭到托盘 | 默认开启，继续锁帧 |
| 游戏退出自动退出 | 默认开启 |
| 检查更新 | 启动时自动查 GitHub Releases；`选项 → 检查更新` 手动查 |

## 原理

```
UnityPlayer.dll + 0x01E01E60   →   Application.targetFrameRate (int32)
```

工具每秒把它重写为目标值。偏移在同一客户端版本内固定，模块基址每次随机，工具用 `基址 + 偏移` 现算。

| 项 | 值 |
|---|---|
| UnityPlayer.dll SHA256 | `0FEAD3335C0F4041B8919B5432FE4D29805CB246E0546FC8E610F7158CCA0157` |
| 大小 | 33,199,904 字节 |
| Unity | 2022.3.43f1 |

游戏更新后偏移可能失效，工具会校验（PE 可写段 + 当前值合理）并拒绝写入，重新校准后改 `PetitPlanetFpsUnlocker.ini` 的 `offset=`。

## 编译

装 .NET Framework 4.x 后双击 `build.cmd`（调用系统自带 `csc.exe`）。

## 风险

通过 `ReadProcessMemory` / `WriteProcessMemory` 修改游戏进程内存，**违反用户协议**；游戏带 `KProtect.sys` / `HoYoKProtect.sys` 内核反作弊，**封号风险自负**。工具只读写一个 int32，不注入 DLL、不改游戏文件。

## License

MIT
