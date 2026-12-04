@echo off
rem 用 cmd.exe（系统签名程序）启动 exe：不经过资源管理器的 SmartScreen 检查。
rem 但 exe 要求管理员，所以还会有 UAC；想连 UAC 也去掉请用「免UAC启动.cmd」。
start "" "%~dp0PetitPlanetFPS.exe"
