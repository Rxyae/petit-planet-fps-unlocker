Petit Planet FPS Unlocker v1.0.0
================================

【文件】
  PetitPlanetFPS.exe        主程序（已自签名，本机显示发布者 VanDark2001）
  创建桌面快捷方式.cmd       在桌面生成「Petit Planet FPS」快捷方式
  create-shortcut.ps1       快捷方式创建脚本（被上面的 cmd 调用）
  launch.vbs                静默启动器：通过计划任务启动，无 SmartScreen、无黑框
  install-task.ps1          首次自动安装计划任务（仅一次提权）
  README.txt                本说明

【用法】
  1. 双击「创建桌面快捷方式.cmd」，桌面出现「Petit Planet FPS」。
  2. 双击桌面图标即可启动：
     wscript -> launch.vbs -> 计划任务 -> PetitPlanetFPS.exe
     全程不经过资源管理器，所以没有 SmartScreen；提权由计划任务完成。
  3. 工具自动拉起游戏；拖动滑条调整帧率上限（1-360），即时生效。
  4. 工具默认收在托盘，双击托盘图标展开；游戏退出时工具自动退出。

【首次运行】
  第一次点桌面图标时，launch.vbs 会发现计划任务不存在，
  自动调用 install-task.ps1 注册任务（这一次会提权，你的 UAC 设置下不弹框）。
  之后每次点都直接启动，无任何弹窗、无黑框。

【签名说明】
  exe 使用自签名证书（CN=VanDark2001），证书已装进当前用户的
  「受信任的根证书颁发机构」和「受信任的发布者」，所以本机签名有效。
  把 exe 发给别人时，别人机器上没有这个证书，会显示未知发布者——
  这是自签名的限制，需要正规代码签名证书才能在别人机器上被信任。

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
