# Petit Planet FPS Unlocker

Unlocks the 60 FPS cap in the PC version of *Petit Planet* (星布谷地): drag the slider to set the frame rate cap anywhere from 1 to 360.

Current version: **v1.1.0** (English UI, automatic game detection, bug fixes; fork of [VanDark2001/petit-planet-fps-unlocker](https://github.com/VanDark2001/petit-planet-fps-unlocker))

## Download

Download `PetitPlanetFPS-v1.1.0.zip` from [Releases](../../releases/latest):

```
PetitPlanetFPS.exe   Main program (self-signed, valid only on the signing machine)
初始化.cmd           First run: registers a scheduled task + creates a desktop shortcut (single file)
icon.ico             Shortcut icon
README.txt           Instructions
```

## Usage

1. Double-click `初始化.cmd` (one elevation prompt): registers a scheduled task and creates a desktop shortcut.
2. From then on, launch with the "Petit Planet FPS" desktop shortcut: `schtasks -> scheduled task -> PetitPlanetFPS.exe`.
3. The tool launches the game automatically; drag the slider to change the frame rate cap. By default it sits in the system tray and exits when the game exits.

The shortcut calls `schtasks.exe` directly, so there's no resident VBS/PowerShell and no SmartScreen prompt.

## Why a scheduled task

`PetitPlanet.exe` has a `requireAdministrator` manifest, so the tool needs the same privilege level to read and write its memory. An unsigned or low-reputation exe launched directly from Explorer gets blocked by SmartScreen. Launching through a scheduled task at highest privileges avoids an elevation prompt every time and bypasses the Shell, so there's no SmartScreen and no console window flashing open and closed.

## Signing

The exe is signed with the self-signed certificate `CN=VanDark2001`, which is installed in the Trusted Root and Trusted Publisher stores on **the author's own machine**, so the signature is only valid there. On other machines the certificate isn't present and the exe shows as an unknown publisher. This is an inherent limitation of self-signing; trust across machines requires a proper OV/EV code signing certificate. Releases from this fork are unsigned; check the SHA256 published with each release.

## How it works

```
UnityPlayer.dll + 0x01E01E60   →   Application.targetFrameRate (int32)
```

The tool rewrites this value to the target once per second. The offset is fixed within a given client version; the module base address is randomized on each launch, so the tool computes `base + offset` at runtime.

| Item | Value |
|---|---|
| UnityPlayer.dll SHA256 | `0FEAD3335C0F4041B8919B5432FE4D29805CB246E0546FC8E610F7158CCA0157` |
| Size | 33,199,904 bytes |
| Unity | 2022.3.43f1 |

## Building

With .NET Framework 4.x installed, double-click `build.cmd`.

## Risks

The tool modifies the game process's memory via `ReadProcessMemory` / `WriteProcessMemory`, which **violates the user agreement**. The game ships with the `KProtect.sys` / `HoYoKProtect.sys` kernel anti-cheat drivers; **use at your own risk of a ban**. The tool only reads and writes a single int32: it does not inject DLLs or modify game files.

## License

MIT
