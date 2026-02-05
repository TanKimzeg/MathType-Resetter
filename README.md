# MathType Resetter

重置 MathType 方程编辑器相关设置，解决异常或**重置试用信息**。

## 适用版本

已在 MathType 7.x 验证。如你在其他版本测试可用，欢迎反馈。

## 使用方法

1. 打开 PowerShell。
2. 进入脚本所在目录并执行 `./MathType-Reset.ps1`

## 脚本执行内容

- 清理 `计算机\HKEY_CURRENT_USER\Software\Install Options` 下的所有值与子项，但保留该键本身。
- 删除 `计算机\HKEY_CURRENT_USER\Software\JavaSoft\Prefs\com\wiris\editor\license` 子项（WIRIS 编辑器许可）。

## 启用 TeX 语言

由于删除了所有设置，如需重新启用 TeX 输入：在 MathType 中依次选择“预制” -> “工作区预制” -> “允许从键盘输入 TeX 语言”。
