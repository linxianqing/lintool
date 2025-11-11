# 测试

本项目使用 [gdUnit4](https://github.com/MikeSchulze/gdUnit4) 进行单元测试。

## 运行测试

### 方法 1: 命令行运行（推荐）

```bash
# Windows
godot.exe --headless --path . -s addons/gdUnit4/bin/GdUnitCmdTool.gd --ignoreHeadlessMode

# Linux/macOS
godot --headless --path . -s addons/gdUnit4/bin/GdUnitCmdTool.gd --ignoreHeadlessMode
```

### 方法 2: Godot 编辑器

1. 打开 Godot 编辑器
2. 点击底部的 **gdUnit4** 面板
3. 选择 `addons/lintool/tests/core/` 目录
4. 点击 **Run Tests** 按钮

### 方法 3: Windows 批处理脚本

项目提供了几个 Windows 批处理脚本用于快速运行测试：

- `run_tests.cmd` - 运行核心工具类测试
- `run_godot_tests.cmd` - 运行 Godot 工具类测试
- `run_all_tests.cmd` - 运行所有测试（核心 + Godot）

使用前请确保已设置 `GODOT_BIN` 环境变量指向 Godot 可执行文件，或在脚本中直接设置 `GODOT_PATH` 变量。

## 测试覆盖

所有工具类都有对应的测试文件，总计 **680 个测试用例**，全部通过：

> 💡 **提示**: 除了使用 Godot 编辑器或命令行运行测试外，项目还提供了 Windows 批处理脚本用于快速运行测试：
> - `run_tests.cmd` - 运行核心工具类测试
> - `run_godot_tests.cmd` - 运行 Godot 工具类测试
> - `run_all_tests.cmd` - 运行所有测试（核心 + Godot）

### 核心工具测试：

- `tests/core/string_util_test.gd` - 字符串工具测试 (39 个用例)
- `tests/core/array_util_test.gd` - 数组工具测试 (34 个用例)
- `tests/core/math_util_test.gd` - 数学工具测试 (34 个用例)
- `tests/core/file_util_test.gd` - 文件工具测试 (29 个用例)
- `tests/core/random_util_test.gd` - 随机数工具测试 (24 个用例)
- `tests/core/time_util_test.gd` - 时间工具测试 (24 个用例)
- `tests/core/color_util_test.gd` - 颜色工具测试 (26 个用例)
- `tests/core/crypto_util_test.gd` - 加密工具测试 (29 个用例)
- `tests/core/dictionary_util_test.gd` - 字典工具测试 (26 个用例)
- `tests/core/validation_util_test.gd` - 验证工具测试 (26 个用例)

### Godot 工具测试：

- `tests/godot/node_util_test.gd` - 节点工具测试 (67 个用例)
- `tests/godot/scene_util_test.gd` - 场景工具测试 (42 个用例)
- `tests/godot/resource_util_test.gd` - 资源工具测试 (23 个用例)
- `tests/godot/signal_util_test.gd` - 信号工具测试 (28 个用例)
- `tests/godot/input_util_test.gd` - 输入工具测试 (36 个用例)
- `tests/godot/tween_util_test.gd` - 补间动画工具测试 (36 个用例)
- `tests/godot/save_util_test.gd` - 保存工具测试 (28 个用例)
- `tests/godot/ui_util_test.gd` - UI工具测试 (27 个用例)
- `tests/godot/camera_util_test.gd` - 相机工具测试 (20 个用例)
- `tests/godot/audio_util_test.gd` - 音频工具测试 (25 个用例)
- `tests/godot/dialog_util_test.gd` - 对话框工具测试 (33 个用例)
- `tests/godot/physics_util_test.gd` - 物理工具测试 (24 个用例)