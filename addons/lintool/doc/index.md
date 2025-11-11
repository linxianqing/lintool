# Lintool - GDScript 工具类库

<div align="center">

[![Godot Engine](https://img.shields.io/badge/Godot-4.x-478CBF?logo=godot-engine&logoColor=white)](https://godotengine.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](license.md)
[![Version](https://img.shields.io/badge/Version-1.0.0-blue.svg)](../plugin.cfg)

一个为 Godot 4.x 设计的通用工具类库，提供字符串、数组、数学、文件、随机数、时间、节点、场景、资源、信号、输入、补间动画等常用功能封装。

</div>

---

## 📋 目录

- [简介](#-简介)
- [特性](#-特性)
- [安装](#-安装)
- [快速开始](#-快速开始)

---

## 📖 简介

**Lintool** 是一个专为 Godot 4.x 开发的 GDScript 工具类库，旨在简化日常开发中的常见任务。所有工具类采用静态方法设计，可以在项目的任何地方直接调用，无需实例化。

该库包含两大类工具：
- **核心工具**：字符串、数组、数学、文件、随机数、时间等通用功能
- **Godot 工具**：节点、场景、资源、信号、输入、补间动画等 Godot 专用功能

该库采用插件形式集成，易于安装和维护，并通过 gdUnit4 进行全面的单元测试（680 个测试用例），确保代码质量和稳定性。

---

## ✨ 特性

- **🔧 开箱即用** - 静态方法设计，直接调用无需实例化
- **📦 模块化设计** - 12 大工具类，涵盖核心和 Godot 专用功能
- **🛡️ 高质量代码** - 680 个单元测试覆盖（基于 gdUnit4）
- **📚 详细文档** - 每个方法都有清晰的注释和示例
- **⚡ 高性能** - 所有方法均为静态方法，零开销调用
- **🎯 类型安全** - 完整的类型注解，减少运行时错误

---

## 🚀 安装

### 方法 1: 手动安装

1. 下载或克隆本仓库
2. 将 `addons/lintool` 文件夹复制到你的 Godot 项目的 `addons/` 目录下
3. 在 Godot 编辑器中，打开 **项目 → 项目设置 → 插件**
4. 找到 **Lintool** 并勾选启用

### 方法 2: Git Submodule（推荐）

```bash
cd your-godot-project
git submodule add https://github.com/yourusername/lintool.git addons/lintool
```

### 验证安装

启用插件后，工具类即可直接使用。所有工具类都是静态类，无需通过 AutoLoad 注册。

**核心工具类：**
- `StringUtil` - 字符串处理
- `ArrayUtil` - 数组操作
- `MathUtil` - 数学计算
- `FileUtil` - 文件操作
- `RandomUtil` - 随机数生成
- `TimeUtil` - 时间处理
- `ColorUtil` - 颜色处理
- `CryptoUtil` - 加密处理
- `DictionaryUtil` - 字典操作
- `ValidationUtil` - 数据验证

**Godot 工具类：**
- `NodeUtil` - 节点操作
- `SceneUtil` - 场景管理
- `ResourceUtil` - 资源加载
- `SignalUtil` - 信号管理
- `InputUtil` - 输入处理
- `TweenUtil` - 补间动画
- `SaveUtil` - 数据保存
- `UIUtil` - UI工具
- `CameraUtil` - 相机控制
- `AudioUtil` - 音频处理
- `DialogUtil` - 对话框
- `PhysicsUtil` - 物理工具

---

## 🎮 快速开始

插件启用后，所有工具类可直接通过类名调用静态方法：

### 核心工具示例

```gdscript
# 字符串工具
var name = "  hello world  "
if StringUtil.is_not_empty(name):
    print(StringUtil.to_camel_case(name))  # 输出: helloWorld

# 数组工具
var items = [1, 2, 2, 3, 3, 3]
var unique_items = ArrayUtil.unique(items)  # [1, 2, 3]

# 数学工具
var health = MathUtil.clamp_int(150, 0, 100)  # 100
var mapped = MathUtil.map_range(5.0, 0.0, 10.0, 0.0, 100.0)  # 50.0

# 文件工具
var config = FileUtil.read_json("user://config.json", {})
FileUtil.write_text("user://log.txt", "Hello, Godot!")

# 随机数工具
var color = RandomUtil.random_color()
var uuid = RandomUtil.uuid_v4()  # "550e8400-e29b-41d4-a716-446655440000"

# 时间工具
var formatted = TimeUtil.format_seconds(3661, "HH:MM:SS")  # "01:01:01"
var countdown = TimeUtil.countdown_text(7200)  # "2h"
```

### Godot 工具示例

```gdscript
# 节点工具
var player = NodeUtil.find_child_by_type(get_tree().root, "CharacterBody2D")
NodeUtil.set_visible_recursive(player, false)

# 场景工具
var enemy = SceneUtil.load_and_instantiate("res://scenes/enemy.tscn")
get_tree().current_scene.add_child(enemy)

# 资源工具
var texture = ResourceUtil.load_resource("res://sprites/player.png")
var resources = ResourceUtil.batch_load(["res://icon.svg", "res://theme.tres"])

# 信号工具
SignalUtil.safe_connect(button, "pressed", func(): print("Clicked!"))
SignalUtil.disconnect_all(node, "ready")

# 输入工具
if InputUtil.is_action_just_pressed("jump"):
    player.jump()
var movement = InputUtil.get_vector("move_left", "move_right", "move_up", "move_down")

# 补间动画工具
var tween = TweenUtil.fade_in(sprite, 1.0)
TweenUtil.move_to(node, Vector2(100, 100), 0.5, Tween.TRANS_CUBIC, Tween.EASE_OUT)

# 并行补间
var actions = {
    "move": TweenUtil.move_to(node, Vector2(200, 200), 1.0),
    "fade": TweenUtil.fade_out(sprite, 1.0)
}
TweenUtil.create_parallel(node, actions)  # 同时移动和淡出
```