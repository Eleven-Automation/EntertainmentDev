# EmpireFrontier (Godot 4 MVP)

受经典三国策略玩法启发的原创策略游戏 MVP，使用 Godot 4 + GDScript，界面与逻辑尽量纯代码实现。

## Local Run

1. 安装 Godot 4.2+。
2. 打开该目录，运行主场景 `scenes/Bootstrap.tscn`。

## Local Build (Windows EXE)

```powershell
powershell -ExecutionPolicy Bypass -File scripts/build_windows.ps1
```

- 成功后产物位于 `build/windows/EntertainmentDev.exe`。
- 如果提示找不到 Godot CLI，请安装 Godot 并把 `godot` 或 `godot4` 放到 PATH。

## CI Build (Fallback)

- 推送到 `main` 或手动触发 GitHub Actions `build-windows`。
- 构建产物在 workflow artifacts 的 `windows-build`。

## Smoke Tests

可用 headless 方式运行：

```powershell
godot --headless --path . --script tests/rules_smoke.gd
godot --headless --path . --script tests/save_smoke.gd
```
