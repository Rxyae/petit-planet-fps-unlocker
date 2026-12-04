Petit Planet FPS Unlocker v1.0.0
================================

【文件】
  PetitPlanetFPS.exe   主程序（已自签名，本机签名有效）
  初始化.cmd           首次运行：注册计划任务 + 创建桌面快捷方式
  setup.ps1            初始化脚本（被 初始化.cmd 调用）
  icon.ico             桌面快捷方式图标
  README.txt           本说明

【用法（只需初始化一次）】
  1. 双击「初始化.cmd」：
     - 注册计划任务 PetitPlanetFPSUnlocker（最高权限）
     - 在桌面创建「Petit Planet FPS」快捷方式
     - 这一步会提权一次（你的 UAC 设置下不弹框）
  2. 以后双击桌面「Petit Planet FPS」即可启动（工具直接缩到托盘，无窗口闪烁）。

【启动原理】
  桌面快捷方式 = schtasks.exe /run /tn "PetitPlanetFPSUnlocker"
  由任务计划程序直接拉起 exe（最高权限），
  不经过资源管理器，所以没有 SmartScreen；
  也没有额外的脚本宿主（不需要 .vbs / .ps1 常驻）。

  快捷方式窗口样式设为「最小化」，schtasks 执行完立刻退出，
  最多在任务栏闪一下，不会出现黑框/白框窗口。

【签名说明】
  exe 使用自签名证书 CN=VanDark2001，证书已装进本机
  「受信任的根证书颁发机构」和「受信任的发布者」。
  所以本机签名有效；把 exe 发给别人时对方没有该证书，
  仍会显示未知发布者——这是自签名的固有限制。

【功能】
  - 滑条调整帧率上限（1-360），实时生效
  - 自动启动游戏、托盘运行、游戏退出自动退出
  - 启动时自动检查 GitHub 更新；选项菜单里可手动检查

【参数】
  适用：Petit Planet 1.0.0 / Unity 2022.3.43
  偏移：UnityPlayer.dll + 0x01E01E60（int32 = Application.targetFrameRate）
  游戏更新后偏移可能失效，工具会校验并拒绝写入，等新版本更新即可。

【风险声明】
  本工具通过 ReadProcessMemory / WriteProcessMemory 修改游戏进程内存，
  违反游戏用户协议；游戏带 KProtect / HoYoKProtect 内核反作弊，
  存在检测与封号风险，后果自负。
  工具只读写一个 int32，不注入 DLL、不修改游戏文件。

项目主页：https://github.com/VanDark2001/petit-planet-fps-unlocker
