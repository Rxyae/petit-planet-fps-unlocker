# Petit Planet FPS Unlocker

解锁《Petit Planet（星布谷地）》PC 端的 60 帧上限：拖动滑条把帧率上限调到 1–360。

## 下载

到 [Releases](../../releases/latest) 下载 `PetitPlanetFPS-v1.0.0.zip`：

```
PetitPlanetFPS.exe        主程序（自签名，本机有效）
创建桌面快捷方式.cmd       生成桌面快捷方式
create-shortcut.ps1       快捷方式脚本
launch.vbs                静默启动器（走计划任务，无 SmartScreen / 无黑框）
install-task.ps1          首次自动注册计划任务
README.txt                说明
```

## 使用

1. 双击 `创建桌面快捷方式.cmd`，桌面出现「Petit Planet FPS」；
2. 双击桌面图标启动：`wscript -> launch.vbs -> 计划任务 -> PetitPlanetFPS.exe`；
3. 工具自动拉起游戏，拖滑条改帧率上限；默认收在托盘，游戏退出自动退出。

首次点击会自动注册计划任务（一次提权），之后完全静默、无弹窗无黑框。

## 为什么要走计划任务

`PetitPlanet.exe` 自身清单是 `requireAdministrator`，工具必须同级权限才能读写它的内存。未签名/低声誉的 exe 直接从资源管理器启动会被 SmartScreen 拦截。通过计划任务以最高权限启动，既不需要每次提权，也不经过 Shell，所以没有 SmartScreen，也没有控制台窗口闪一下就消失的问题。

## 签名说明

exe 用自签名证书 `CN=VanDark2001` 签过，证书已装进**本机**的受信任根与受信任发布者，因此本机签名有效。分发到别人机器上时对方没有该证书，会显示未知发布者——这是自签名的固有限制，要跨机器信任必须用正规 OV/EV 代码签名证书。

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

## 编译

装 .NET Framework 4.x 后双击 `build.cmd`。

## 风险

通过 `ReadProcessMemory` / `WriteProcessMemory` 修改游戏进程内存，**违反用户协议**；游戏带 `KProtect.sys` / `HoYoKProtect.sys` 内核反作弊，**封号风险自负**。工具只读写一个 int32，不注入 DLL、不改游戏文件。

## License

MIT
