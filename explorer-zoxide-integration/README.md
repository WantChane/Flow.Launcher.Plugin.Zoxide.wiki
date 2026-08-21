# 资源管理器右键菜单集成 zoxide

给 Windows 资源管理器右键菜单（文件夹背景）添加 **Add to zoxide database** 。

## 方案对比

为了隐藏 zoxide.exe 的控制台窗口，提供两种方案：

| 方案    | 前置依赖                   |
| ------- | -------------------------- |
| **VBS** | 无（Windows 自带 WScript） |
| **AHK** | AutoHotkey                 |

## 目录结构

```
explorer-zoxide-integration/
├── vbs/
│   ├── zoxide-add.vbs             # VBS 脚本
│   ├── Install - VBS.reg          # 安装菜单
│   └── Uninstall - VBS.reg        # 移除菜单
└── ahk/
    ├── zoxide-add.ahk             # AHK 脚本（V2）
    ├── Install - AHK.reg          # 安装菜单
    └── Uninstall - AHK.reg        # 移除菜单
```

## 占位符说明

| 占位符                 | 含义                                      | 出现位置                                    | 示例                                        |
| ---------------------- | ----------------------------------------- | ------------------------------------------- | ------------------------------------------- |
| `__ZOXIDE_EXE__`       | `zoxide.exe` 绝对路径                     | `vbs/zoxide-add.vbs` / `ahk/zoxide-add.ahk` | `C:\path\to\zoxide.exe`                     |
| `__VBS_SCRIPT_PATH__`  | `zoxide-add.vbs` 绝对路径                 | `vbs/Install - VBS.reg`                     | `C:\\path\\to\\zoxide\\vbs\\zoxide-add.vbs` |
| `__AHK_SCRIPT_PATH__`  | `zoxide-add.ahk` 绝对路径                 | `ahk/Install - AHK.reg`                     | `C:\\path\\to\\zoxide\\ahk\\zoxide-add.ahk` |
| `__AUTOHOTKEY64_EXE__` | AutoHotkey 的 `AutoHotkey64.exe` 绝对路径 | `ahk/Install - AHK.reg`                     | `C:\\path\\to\\AutoHotkey64.exe`            |
