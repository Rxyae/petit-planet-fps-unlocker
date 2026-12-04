Petit Planet FPS Unlocker v1.0.1
================================

【文件】
  PetitPlanetFPS.exe   主程序（已自签名，本机签名有效）
  初始化.cmd           首次运行：注册计划任务 + 创建桌面快捷方式（单文件搞定）
  icon.ico             桌面快捷方式图标
  README.txt           本说明

【用法（只需初始化一次）】
  1. 双击「初始化.cmd」：
     - 自动提权（你的 UAC 设置下不弹框）
     - 用 schtasks 注册计划任务 PetitPlanetFPSUnlocker（最高权限）
     - 内联 PowerShell 创建桌面「Petit Planet FPS」快捷方式
     - 顺便启动一次工具
  2. 以后双击桌面快捷方式即可。

【启动原理】
  桌面快捷方式 = schtasks.exe /run /tn "PetitPlanetFPSUnlocker"
  由任务计划程序直接拉起 exe（最高权限），
  不经过资源管理器，所以没有 SmartScreen；
  工具启动后直接缩到托盘，不显示窗口，所以也没有白框闪烁。

  注意：初始化脚本不再生成任何 .vbs / .ps1 临时文件
        （旧版曾用临时 VBS 建快捷方式，会被 Defender 误报 HEUR:Trojan/VBS.StartPage.b，
        现在已改成内联 PowerShell，不会再触发）。

【托盘】
  双击托盘里的星布谷地图标 -> 打开滑条窗口
  右键托盘图标 -> 显示 / 退出
  关窗口 = 收进托盘继续锁帧；游戏退出时工具自动退出

【功能】
  - 滑条调整帧率上限（1-360），实时生效
  - 自动启动游戏、托盘运行、游戏退出自动退出
  - 启动时自动检查 GitHub 更新；选项菜单里可手动检查
    （需要能访问 api.github.com；失败时会提示具体错误）

【签名说明】
  exe 使用自签名证书 CN=VanDark2001，证书已装进本机
  「受信任的根证书颁发机构」和「受信任的发布者」。
  本机签名有效；发给别人时对方没有该证书，会显示未知发布者。

【参数】
  适用：Petit Planet 1.0.0 / Unity 2022.3.43
  偏移：UnityPlayer.dll + 0x01E01E60（int32 = Application.targetFrameRate）

【风险声明】
  本工具通过 ReadProcessMemory / WriteProcessMemory 修改游戏进程内存，
  违反游戏用户协议；游戏带 KProtect / HoYoKProtect 内核反作弊，
  存在检测与封号风险，后果自负。
  工具只读写一个 int32，不注入 DLL、不修改游戏文件。

项目主页：https://github.com/VanDark2001/petit-planet-fps-unlocker
