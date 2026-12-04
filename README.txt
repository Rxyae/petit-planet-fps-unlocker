Petit Planet FPS Unlocker v1.0.0
================================

【文件】
  PetitPlanetFPS.exe        主程序（带星布谷地图标）
  创建桌面快捷方式.cmd       在桌面生成「Petit Planet FPS」快捷方式
  app.ico                   快捷方式图标
  README.txt                本说明

【用法】
  1. 双击「创建桌面快捷方式.cmd」，桌面会出现带图标的快捷方式。
  2. 双击快捷方式启动工具；工具会自动拉起游戏并接管进程。
  3. 拖动滑条调整帧率上限（1-360），即时生效。
  4. 工具默认收在托盘，双击托盘图标可展开窗口；
     游戏退出时工具会自动退出。

【首次运行提示】
  - 游戏本体是管理员进程，工具也需要管理员权限：
    如果双击没反应，右键「以管理员身份运行」。
  - 若弹出「Windows 已保护你的电脑」（SmartScreen），
    点「更多信息」→「仍要运行」即可，之后一般不再提示。

【参数】
  适用：Petit Planet 1.0.0 / Unity 2022.3.43
  偏移：UnityPlayer.dll + 0x01E01E60（int32 = Application.targetFrameRate）
  游戏更新后偏移可能失效，工具会拒绝写入并提示；
  用配套的 pp-fps-mem.cmd 重新校准后，改
  PetitPlanetFpsUnlocker.ini 里的 offset= 即可。

【风险声明】
  本工具通过 ReadProcessMemory / WriteProcessMemory 修改游戏进程内存，
  违反游戏用户协议；游戏带 KProtect / HoYoKProtect 内核反作弊，
  存在检测与封号风险，后果自负。
  工具只读写一个 int32，不注入 DLL、不修改游戏文件。

项目主页：https://github.com/VanDark2001/petit-planet-fps-unlocker
