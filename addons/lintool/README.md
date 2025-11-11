# Lintool - GDScript 工具类库

<div align="center">

[![Godot Engine](https://img.shields.io/badge/Godot-4.x-478CBF?logo=godot-engine&logoColor=white)](https://godotengine.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](doc/license.md)
[![Version](https://img.shields.io/badge/Version-1.0.0-blue.svg)](plugin.cfg)

一个为 Godot 4.x 设计的通用工具类库，提供字符串、数组、数学、文件、随机数、时间、节点、场景、资源、信号、输入、补间动画等常用功能封装。

</div>

---

## 📋 文档目录

- [主页](doc/index.md) - 项目介绍、安装和快速开始
- [核心工具](doc/core.md) - 字符串、数组、数学、文件、随机数、时间、颜色、加密、字典、验证工具
- [Godot 工具](doc/godot.md) - 节点、场景、资源、信号、输入、补间动画、保存、UI、相机、音频、对话框、物理工具
- [测试](doc/testing.md) - 测试说明和运行方法
- [贡献指南](doc/contributing.md) - 如何贡献代码
- [许可证](doc/license.md) - MIT 许可证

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

---

请查看 [完整文档](doc/index.md) 了解更多详细信息和使用方法。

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

---

### 颜色工具 (ColorUtil)

颜色转换、混合、调整等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `hex_to_color(hex)` | 十六进制颜色转换为Color | `ColorUtil.hex_to_color("#FF0000")` |
| `color_to_hex(color)` | Color转换为十六进制颜色 | `ColorUtil.color_to_hex(Color.RED)` |
| `blend_colors(color1, color2, ratio)` | 混合两种颜色 | `ColorUtil.blend_colors(Color.RED, Color.BLUE, 0.5)` |
| `adjust_brightness(color, amount)` | 调整颜色亮度 | `ColorUtil.adjust_brightness(Color.BLUE, 0.2)` |
| `adjust_saturation(color, amount)` | 调整颜色饱和度 | `ColorUtil.adjust_saturation(Color.GREEN, -0.3)` |
| `random_color()` | 生成随机颜色 | `ColorUtil.random_color()` |

#### 使用示例

```gdscript
# 颜色转换
var color = ColorUtil.hex_to_color("#FF5733")
var hex = ColorUtil.color_to_hex(Color.RED)

# 颜色混合
var mixed = ColorUtil.blend_colors(Color.RED, Color.BLUE, 0.5)  # 紫色

# 调整亮度
var brighter = ColorUtil.adjust_brightness(Color.BLUE, 0.3)

# 调整饱和度
var desaturated = ColorUtil.adjust_saturation(Color.GREEN, -0.5)
```

---

### 加密工具 (CryptoUtil)

基础加密功能，主要用于游戏存档保护和数据签名。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `md5(data)` | 计算MD5哈希值 | `CryptoUtil.md5("hello")` |
| `sha256(data)` | 计算SHA256哈希值 | `CryptoUtil.sha256("hello")` |
| `base64_encode(data)` | Base64编码 | `CryptoUtil.base64_encode("hello")` |
| `base64_decode(encoded)` | Base64解码 | `CryptoUtil.base64_decode("aGVsbG8=")` |
| `xor_encrypt(data, key)` | XOR加密(简单混淆) | `CryptoUtil.xor_encrypt("hello", "key")` |
| `xor_decrypt(encrypted, key)` | XOR解密 | `CryptoUtil.xor_decrypt("encrypted", "key")` |
| `generate_token(length)` | 生成随机Token | `CryptoUtil.generate_token(16)` |
| `verify_checksum(data, checksum, algorithm)` | 校验数据完整性 | `CryptoUtil.verify_checksum("data", "checksum", "sha256")` |

#### 使用示例

```gdscript
# 计算哈希值
var md5_hash = CryptoUtil.md5("sensitive_data")
var sha256_hash = CryptoUtil.sha256("important_file_content")

# Base64编码/解码
var encoded = CryptoUtil.base64_encode("Hello World")
var decoded = CryptoUtil.base64_decode(encoded)

# 简单加密/解密
var encrypted = CryptoUtil.xor_encrypt("secret_message", "my_key")
var decrypted = CryptoUtil.xor_decrypt(encrypted, "my_key")

# 生成随机Token
var token = CryptoUtil.generate_token(32)

# 验证数据完整性
var data = FileUtil.read_text("user://savegame.dat", "")
var checksum = CryptoUtil.sha256(data)
var is_valid = CryptoUtil.verify_checksum(data, checksum, "sha256")
```

---

## 🧪 测试

# 验证文件完整性
var file_data = FileUtil.read_text("data.txt", "")
var checksum = CryptoUtil.md5(file_data)
var is_valid = CryptoUtil.verify_checksum(file_data, checksum, "md5")
```

---

### 字典工具 (DictionaryUtil)

字典安全访问、合并、过滤、转换等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `safe_get(dict, key, default)` | 安全获取字典值 | `DictionaryUtil.safe_get(user, "name", "Unknown")` |
| `get_nested(dict, path, default)` | 获取嵌套字典值 | `DictionaryUtil.get_nested(config, "database.host", "localhost")` |
| `set_nested(dict, path, value)` | 设置嵌套字典值 | `DictionaryUtil.set_nested(config, "database.port", 3306)` |
| `merge_dicts(dict1, dict2)` | 合并两个字典 | `DictionaryUtil.merge_dicts(base, overrides)` |
| `filter_by_key(dict, predicate)` | 根据键名过滤字典 | `DictionaryUtil.filter_by_key(data, func(k): return k.begins_with("user_"))` |
| `filter_by_value(dict, predicate)` | 根据值过滤字典 | `DictionaryUtil.filter_by_value(scores, func(v): return v > 60)` |
| `map_keys(dict, mapper)` | 映射字典键名 | `DictionaryUtil.map_keys(data, func(k): return k.to_upper())` |
| `map_values(dict, mapper)` | 映射字典值 | `DictionaryUtil.map_values(data, func(v): return str(v))` |
| `invert(dict)` | 翻转字典键值对 | `DictionaryUtil.invert({"a": 1, "b": 2})` |
| `deep_clone(dict)` | 深度克隆字典 | `DictionaryUtil.deep_clone(original)` |

#### 使用示例

```gdscript
# 安全访问
var name = DictionaryUtil.safe_get(user_data, "name", "Anonymous")

# 嵌套字典操作
var db_host = DictionaryUtil.get_nested(config, "database.host", "localhost")
DictionaryUtil.set_nested(config, "database.port", 3306)

# 字典合并
var base_config = {"debug": false, "timeout": 30}
var env_config = {"debug": true}
var final_config = DictionaryUtil.merge_dicts(base_config, env_config)  # {"debug": true, "timeout": 30}

# 字典过滤
var high_scores = DictionaryUtil.filter_by_value(player_scores, func(score): return score > 1000)

# 字典映射
var upper_keys = DictionaryUtil.map_keys(data, func(key): return key.to_upper())

# 翻转字典
var inverted = DictionaryUtil.invert({"a": 1, "b": 2})  # {1: "a", 2: "b"}
```

---

### 字典工具 (DictionaryUtil)

字典深度合并、路径访问、扁平化转换等高级操作。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `deep_merge(dict1, dict2, overwrite)` | 深度合并两个字典 | `DictionaryUtil.deep_merge(base, overrides)` |
| `get_path(dict, path, default)` | 使用点语法访问嵌套字典 | `DictionaryUtil.get_path(config, "database.host", "localhost")` |
| `set_path(dict, path, value)` | 使用点语法设置嵌套值 | `DictionaryUtil.set_path(config, "database.port", 3306)` |
| `flatten(dict, separator)` | 将嵌套字典扁平化为一级键值对 | `DictionaryUtil.flatten(nested_dict)` |
| `unflatten(dict, separator)` | 将扁平化字典还原为嵌套结构 | `DictionaryUtil.unflatten(flat_dict)` |
| `filter_by_value(dict, condition)` | 根据值过滤字典项 | `DictionaryUtil.filter_by_value(scores, func(v): return v > 60)` |
| `map_values(dict, transform)` | 对所有值应用转换函数 | `DictionaryUtil.map_values(data, func(v): return str(v))` |
| `has_path(dict, path)` | 检查路径是否存在 | `DictionaryUtil.has_path(config, "database.host")` |
| `validate_schema(dict, schema)` | 根据模式验证字典结构 | `DictionaryUtil.validate_schema(user_data, schema)` |

#### 使用示例

```gdscript
# 深度合并配置
var base_config = {
    "debug": false,
    "graphics": {
        "resolution": "1920x1080",
        "fullscreen": true
    }
}
var user_config = {
    "debug": true,
    "graphics": {
        "fullscreen": false
    }
}
var final_config = DictionaryUtil.deep_merge(base_config, user_config)

# 嵌套字典操作
var db_host = DictionaryUtil.get_path(config, "database.host", "localhost")
DictionaryUtil.set_path(config, "database.port", 3306)

# 字典扁平化
var nested = {
    "user": {
        "profile": {
            "name": "Alice",
            "age": 25
        }
    }
}
var flat = DictionaryUtil.flatten(nested)  # {"user.profile.name": "Alice", "user.profile.age": 25}
var restored = DictionaryUtil.unflatten(flat)

# 字典过滤和映射
var scores = {"Alice": 95, "Bob": 42, "Carol": 88}
var pass_scores = DictionaryUtil.filter_by_value(scores, func(score): return score >= 60)
var string_scores = DictionaryUtil.map_values(scores, func(score): return str(score))
```

---

### 验证工具 (ValidationUtil)

数据验证、规则检查、格式校验等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `is_email(email)` | 验证邮箱格式 | `ValidationUtil.is_email("test@example.com")` |
| `is_url(url)` | 验证URL格式 | `ValidationUtil.is_url("https://example.com")` |
| `is_ip_address(ip)` | 验证IP地址格式 | `ValidationUtil.is_ip_address("192.168.1.1")` |
| `is_in_range(value, min, max)` | 验证数值范围 | `ValidationUtil.is_in_range(50, 0, 100)` |
| `is_length(str, min, max)` | 验证字符串长度 | `ValidationUtil.is_length("hello", 1, 10)` |
| `matches_pattern(str, pattern)` | 验证正则表达式匹配 | `ValidationUtil.matches_pattern("abc123", "^[a-z]+[0-9]+$")` |
| `create_rule(type, params)` | 创建验证规则 | `ValidationUtil.create_rule("email", {})` |
| `validate(data, rules)` | 执行数据验证 | `ValidationUtil.validate(user_input, rules)` |

#### 使用示例

```gdscript
# 基本验证
var is_valid_email = ValidationUtil.is_email("user@example.com")
var is_valid_url = ValidationUtil.is_url("https://godotengine.org")

# 范围和长度验证
var in_range = ValidationUtil.is_in_range(player_level, 1, 100)
var valid_length = ValidationUtil.is_length(username, 3, 20)

# 正则表达式验证
var is_alphanumeric = ValidationUtil.matches_pattern(input, "^[a-zA-Z0-9]+$")

# 规则验证
var rules = [
    ValidationUtil.create_rule("email", {"field": "email"}),
    ValidationUtil.create_rule("range", {"field": "age", "min": 0, "max": 150}),
    ValidationUtil.create_rule("length", {"field": "username", "min": 3, "max": 20})
]
var result = ValidationUtil.validate(form_data, rules)
if not result.is_valid:
    print("验证失败: ", result.errors)
```

---

---

### 字符串工具 (StringUtil)

字符串判空、格式化、转换、截取、填充等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `is_empty(str)` | 判断字符串是否为空或仅包含空白 | `StringUtil.is_empty("  ")` → `true` |
| `is_not_empty(str)` | 判断字符串非空 | `StringUtil.is_not_empty("hello")` → `true` |
| `trim_all(str)` | 移除所有空白字符 | `StringUtil.trim_all("h e l l o")` → `"hello"` |
| `format_template(template, params)` | 模板字符串替换 | `StringUtil.format_template("Hi {name}", {"name": "Alice"})` → `"Hi Alice"` |
| `to_camel_case(str)` | 转换为驼峰命名 | `StringUtil.to_camel_case("hello_world")` → `"helloWorld"` |
| `to_snake_case(str)` | 转换为下划线命名 | `StringUtil.to_snake_case("helloWorld")` → `"hello_world"` |
| `truncate(str, max_length, suffix)` | 截断字符串并添加后缀 | `StringUtil.truncate("hello", 3)` → `"hel..."` |
| `pad_left(str, length, char)` | 左侧填充字符 | `StringUtil.pad_left("5", 3, "0")` → `"005"` |
| `pad_right(str, length, char)` | 右侧填充字符 | `StringUtil.pad_right("5", 3, "0")` → `"500"` |
| `similarity(str1, str2)` | 计算字符串相似度（Levenshtein） | `StringUtil.similarity("hello", "hallo")` → `0.8` |

#### 使用示例

```gdscript
# 模板字符串
var greeting = StringUtil.format_template(
    "Hello {name}, you have {count} messages",
    {"name": "Alice", "count": 5}
)
print(greeting)  # "Hello Alice, you have 5 messages"

# 命名转换
var snake = StringUtil.to_snake_case("myVariableName")  # "my_variable_name"
var camel = StringUtil.to_camel_case("my_variable_name")  # "myVariableName"

# 字符串相似度
var score = StringUtil.similarity("kitten", "sitting")  # 0.571...
```

字符串判空、格式化、转换、截取、填充等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `is_empty(str)` | 判断字符串是否为空或仅包含空白 | `LintoolString.is_empty("  ")` → `true` |
| `is_not_empty(str)` | 判断字符串非空 | `LintoolString.is_not_empty("hello")` → `true` |
| `trim_all(str)` | 移除所有空白字符 | `LintoolString.trim_all("h e l l o")` → `"hello"` |
| `format_template(template, params)` | 模板字符串替换 | `LintoolString.format_template("Hi {name}", {"name": "Alice"})` → `"Hi Alice"` |
| `to_camel_case(str)` | 转换为驼峰命名 | `LintoolString.to_camel_case("hello_world")` → `"helloWorld"` |
| `to_snake_case(str)` | 转换为下划线命名 | `LintoolString.to_snake_case("helloWorld")` → `"hello_world"` |
| `truncate(str, max_length, suffix)` | 截断字符串并添加后缀 | `LintoolString.truncate("hello", 3)` → `"hel..."` |
| `pad_left(str, length, char)` | 左侧填充字符 | `LintoolString.pad_left("5", 3, "0")` → `"005"` |
| `pad_right(str, length, char)` | 右侧填充字符 | `LintoolString.pad_right("5", 3, "0")` → `"500"` |
| `similarity(str1, str2)` | 计算字符串相似度（Levenshtein） | `LintoolString.similarity("hello", "hallo")` → `0.8` |

#### 使用示例

```gdscript
# 模板字符串
var greeting = LintoolString.format_template(
    "Hello {name}, you have {count} messages",
    {"name": "Alice", "count": 5}
)
print(greeting)  # "Hello Alice, you have 5 messages"

# 命名转换
var snake = LintoolString.to_snake_case("myVariableName")  # "my_variable_name"
var camel = LintoolString.to_camel_case("my_variable_name")  # "myVariableName"

# 字符串相似度
var score = LintoolString.similarity("kitten", "sitting")  # 0.571...
```

---

### 数组工具 (ArrayUtil)

数组安全访问、去重、过滤、分组、查找、排序等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `is_empty(arr)` | 判断数组是否为空 | `ArrayUtil.is_empty([])` → `true` |
| `safe_get(arr, index, default)` | 安全获取元素，越界返回默认值 | `ArrayUtil.safe_get([1,2,3], 5, 0)` → `0` |
| `unique(arr)` | 数组去重（保留原顺序） | `ArrayUtil.unique([1,2,2,3])` → `[1,2,3]` |
| `filter_by(arr, key, value)` | 根据对象属性过滤 | 见下方示例 |
| `group_by(arr, key)` | 根据对象属性分组 | 见下方示例 |
| `chunk(arr, size)` | 将数组分片为子数组 | `ArrayUtil.chunk([1,2,3,4,5], 2)` → `[[1,2],[3,4],[5]]` |
| `find_by(arr, key, value)` | 查找第一个匹配元素 | 见下方示例 |
| `count_by(arr, condition)` | 统计满足条件的元素数量 | 见下方示例 |
| `shuffle(arr)` | 随机打乱数组 | `ArrayUtil.shuffle([1,2,3])` → `[2,3,1]` |
| `random_pick(arr, count)` | 随机抽取指定数量元素 | `ArrayUtil.random_pick([1,2,3,4,5], 2)` → `[3,1]` |

#### 使用示例

```gdscript
# 对象数组过滤
var users = [
    {"name": "Alice", "age": 25},
    {"name": "Bob", "age": 30},
    {"name": "Carol", "age": 25}
]
var age25 = ArrayUtil.filter_by(users, "age", 25)
# [{"name": "Alice", "age": 25}, {"name": "Carol", "age": 25}]

# 对象数组分组
var grouped = ArrayUtil.group_by(users, "age")
# {25: [{"name": "Alice", "age": 25}, {"name": "Carol", "age": 25}], 30: [{"name": "Bob", "age": 30}]}

# 条件统计
var numbers = [1, 2, 3, 4, 5, 6]
var even_count = ArrayUtil.count_by(numbers, func(x): return x % 2 == 0)
print(even_count)  # 3

# 查找元素
var alice = ArrayUtil.find_by(users, "name", "Alice")
print(alice)  # {"name": "Alice", "age": 25}
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `is_empty(arr)` | 判断数组是否为空 | `LintoolArray.is_empty([])` → `true` |
| `safe_get(arr, index, default)` | 安全获取元素，越界返回默认值 | `LintoolArray.safe_get([1,2,3], 5, 0)` → `0` |
| `unique(arr)` | 数组去重（保留原顺序） | `LintoolArray.unique([1,2,2,3])` → `[1,2,3]` |
| `filter_by(arr, key, value)` | 根据对象属性过滤 | 见下方示例 |
| `group_by(arr, key)` | 根据对象属性分组 | 见下方示例 |
| `chunk(arr, size)` | 将数组分片为子数组 | `LintoolArray.chunk([1,2,3,4,5], 2)` → `[[1,2],[3,4],[5]]` |
| `find_by(arr, key, value)` | 查找第一个匹配元素 | 见下方示例 |
| `count_by(arr, condition)` | 统计满足条件的元素数量 | 见下方示例 |
| `shuffle(arr)` | 随机打乱数组 | `LintoolArray.shuffle([1,2,3])` → `[2,3,1]` |
| `random_pick(arr, count)` | 随机抽取指定数量元素 | `LintoolArray.random_pick([1,2,3,4,5], 2)` → `[3,1]` |

#### 使用示例

```gdscript
# 对象数组过滤
var users = [
    {"name": "Alice", "age": 25},
    {"name": "Bob", "age": 30},
    {"name": "Carol", "age": 25}
]
var age25 = LintoolArray.filter_by(users, "age", 25)
# [{"name": "Alice", "age": 25}, {"name": "Carol", "age": 25}]

# 对象数组分组
var grouped = LintoolArray.group_by(users, "age")
# {25: [{"name": "Alice", "age": 25}, {"name": "Carol", "age": 25}], 30: [{"name": "Bob", "age": 30}]}

# 条件统计
var numbers = [1, 2, 3, 4, 5, 6]
var even_count = LintoolArray.count_by(numbers, func(x): return x % 2 == 0)
print(even_count)  # 3

# 查找元素
var alice = LintoolArray.find_by(users, "name", "Alice")
print(alice)  # {"name": "Alice", "age": 25}
```

---

### 数学工具 (MathUtil)

数值范围限制、区间映射、插值计算、循环包裹、数值格式化等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `clamp_int(value, min, max)` | 整数范围限制 | `MathUtil.clamp_int(150, 0, 100)` → `100` |
| `clamp_float(value, min, max)` | 浮点数范围限制 | `MathUtil.clamp_float(1.5, 0.0, 1.0)` → `1.0` |
| `map_range(value, in_min, in_max, out_min, out_max)` | 数值区间映射 | `MathUtil.map_range(5, 0, 10, 0, 100)` → `50.0` |
| `lerp_unclamped(from, to, weight)` | 线性插值（不限制权重） | `MathUtil.lerp_unclamped(0, 10, 1.5)` → `15.0` |
| `inverse_lerp(from, to, value)` | 反向插值，计算权重 | `MathUtil.inverse_lerp(0, 10, 5)` → `0.5` |
| `smooth_step(from, to, weight)` | 平滑插值（S曲线） | `MathUtil.smooth_step(0, 10, 0.5)` → `5.0` |
| `approach(current, target, delta)` | 以固定速度接近目标值 | `MathUtil.approach(0, 10, 3)` → `3.0` |
| `wrap_int(value, min, max)` | 整数循环包裹 | `MathUtil.wrap_int(11, 0, 10)` → `1` |
| `wrap_float(value, min, max)` | 浮点数循环包裹 | `MathUtil.wrap_float(11.5, 0, 10)` → `1.5` |
| `format_number(value, decimal_places)` | 格式化数字为指定小数位 | `MathUtil.format_number(3.14159, 2)` → `"3.14"` |

#### 使用示例

```gdscript
# 区间映射（游戏开发常用）
var health_percent = MathUtil.map_range(player.health, 0, 100, 0, 1)
health_bar.value = health_percent

# 平滑插值
var smooth_pos = MathUtil.smooth_step(start_pos, end_pos, progress)

# 循环包裹（适用于循环索引）
var index = MathUtil.wrap_int(current_index + 1, 0, array.size())

# 接近目标值（平滑移动）
func _process(delta):
    position.x = MathUtil.approach(position.x, target.x, speed * delta)
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `clamp_int(value, min, max)` | 整数范围限制 | `LintoolMath.clamp_int(150, 0, 100)` → `100` |
| `clamp_float(value, min, max)` | 浮点数范围限制 | `LintoolMath.clamp_float(1.5, 0.0, 1.0)` → `1.0` |
| `map_range(value, in_min, in_max, out_min, out_max)` | 数值区间映射 | `LintoolMath.map_range(5, 0, 10, 0, 100)` → `50.0` |
| `lerp_unclamped(from, to, weight)` | 线性插值（不限制权重） | `LintoolMath.lerp_unclamped(0, 10, 1.5)` → `15.0` |
| `inverse_lerp(from, to, value)` | 反向插值，计算权重 | `LintoolMath.inverse_lerp(0, 10, 5)` → `0.5` |
| `smooth_step(from, to, weight)` | 平滑插值（S曲线） | `LintoolMath.smooth_step(0, 10, 0.5)` → `5.0` |
| `approach(current, target, delta)` | 以固定速度接近目标值 | `LintoolMath.approach(0, 10, 3)` → `3.0` |
| `wrap_int(value, min, max)` | 整数循环包裹 | `LintoolMath.wrap_int(11, 0, 10)` → `1` |
| `wrap_float(value, min, max)` | 浮点数循环包裹 | `LintoolMath.wrap_float(11.5, 0, 10)` → `1.5` |
| `format_number(value, decimal_places)` | 格式化数字为指定小数位 | `LintoolMath.format_number(3.14159, 2)` → `"3.14"` |

#### 使用示例

```gdscript
# 区间映射（游戏开发常用）
var health_percent = LintoolMath.map_range(player.health, 0, 100, 0, 1)
health_bar.value = health_percent

# 平滑插值
var smooth_pos = LintoolMath.smooth_step(start_pos, end_pos, progress)

# 循环包裹（适用于循环索引）
var index = LintoolMath.wrap_int(current_index + 1, 0, array.size())

# 接近目标值（平滑移动）
func _process(delta):
    position.x = LintoolMath.approach(position.x, target.x, speed * delta)
```

---

### 文件工具 (FileUtil)

文件/目录存在性检查、安全读写、路径处理等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `exists(path)` | 检查文件或目录是否存在 | `FileUtil.exists("user://save.dat")` |
| `is_file(path)` | 判断路径是否为文件 | `FileUtil.is_file("user://config.json")` |
| `is_dir(path)` | 判断路径是否为目录 | `FileUtil.is_dir("user://saves/")` |
| `read_text(path, default)` | 读取文本文件 | `FileUtil.read_text("user://log.txt", "")` |
| `write_text(path, content)` | 写入文本文件 | `FileUtil.write_text("user://log.txt", "Hello")` |
| `read_json(path, default)` | 读取并解析 JSON 文件 | `FileUtil.read_json("user://config.json", {})` |
| `write_json(path, data)` | 序列化并写入 JSON | `FileUtil.write_json("user://data.json", {"key": "value"})` |
| `normalize_path(path)` | 规范化路径（统一分隔符） | `FileUtil.normalize_path("C:\\User\\Test")` → `"C:/User/Test"` |
| `join_path(paths)` | 安全拼接路径 | `FileUtil.join_path(["res://", "addons", "lintool"])` |
| `get_extension(path)` | 获取文件扩展名 | `FileUtil.get_extension("test.txt")` → `"txt"` |
| `change_extension(path, new_ext)` | 更改文件扩展名 | `FileUtil.change_extension("test.txt", "md")` → `"test.md"` |

#### 使用示例

```gdscript
# 保存/加载游戏配置
var config = {"volume": 0.8, "language": "zh_CN"}
FileUtil.write_json("user://config.json", config)

var loaded_config = FileUtil.read_json("user://config.json", {})
print(loaded_config["volume"])  # 0.8

# 路径处理
var mod_path = FileUtil.join_path(["res://", "mods", "my_mod", "data.json"])
print(mod_path)  # "res://mods/my_mod/data.json"

# 安全读取
var log = FileUtil.read_text("user://game.log", "No log file found")
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `exists(path)` | 检查文件或目录是否存在 | `LintoolFile.exists("user://save.dat")` |
| `is_file(path)` | 判断路径是否为文件 | `LintoolFile.is_file("user://config.json")` |
| `is_dir(path)` | 判断路径是否为目录 | `LintoolFile.is_dir("user://saves/")` |
| `read_text(path, default)` | 读取文本文件 | `LintoolFile.read_text("user://log.txt", "")` |
| `write_text(path, content)` | 写入文本文件 | `LintoolFile.write_text("user://log.txt", "Hello")` |
| `read_json(path, default)` | 读取并解析 JSON 文件 | `LintoolFile.read_json("user://config.json", {})` |
| `write_json(path, data)` | 序列化并写入 JSON | `LintoolFile.write_json("user://data.json", {"key": "value"})` |
| `normalize_path(path)` | 规范化路径（统一分隔符） | `LintoolFile.normalize_path("C:\\User\\Test")` → `"C:/User/Test"` |
| `join_path(paths)` | 安全拼接路径 | `LintoolFile.join_path(["res://", "addons", "lintool"])` |
| `get_extension(path)` | 获取文件扩展名 | `LintoolFile.get_extension("test.txt")` → `"txt"` |
| `change_extension(path, new_ext)` | 更改文件扩展名 | `LintoolFile.change_extension("test.txt", "md")` → `"test.md"` |

#### 使用示例

```gdscript
# 保存/加载游戏配置
var config = {"volume": 0.8, "language": "zh_CN"}
LintoolFile.write_json("user://config.json", config)

var loaded_config = LintoolFile.read_json("user://config.json", {})
print(loaded_config["volume"])  # 0.8

# 路径处理
var mod_path = LintoolFile.join_path(["res://", "mods", "my_mod", "data.json"])
print(mod_path)  # "res://mods/my_mod/data.json"

# 安全读取
var log = LintoolFile.read_text("user://game.log", "No log file found")
```

---

### 随机数工具 (RandomUtil)

加权随机、随机颜色、随机向量、UUID 生成、概率判断等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `weighted_choice(items, weights)` | 根据权重随机选择 | 见下方示例 |
| `random_color(alpha)` | 生成随机颜色 | `RandomUtil.random_color()` |
| `random_color_range(hue_min, hue_max, sat, val)` | 指定色相范围生成颜色 | `RandomUtil.random_color_range(0.0, 0.3)` |
| `random_vector2(min, max)` | 生成随机 2D 向量 | `RandomUtil.random_vector2(Vector2.ZERO, Vector2.ONE)` |
| `random_vector3(min, max)` | 生成随机 3D 向量 | `RandomUtil.random_vector3(Vector3.ZERO, Vector3.ONE)` |
| `random_direction2(length)` | 生成随机 2D 方向向量 | `RandomUtil.random_direction2(10.0)` |
| `random_direction3(length)` | 生成随机 3D 方向向量 | `RandomUtil.random_direction3(1.0)` |
| `chance(probability)` | 概率判断 | `RandomUtil.chance(0.5)` → 50% 返回 `true` |
| `uuid_v4()` | 生成 UUID v4 字符串 | `RandomUtil.uuid_v4()` |

#### 使用示例

```gdscript
# 加权随机（抽卡系统）
var rewards = ["普通", "稀有", "史诗"]
var weights = [70.0, 25.0, 5.0]  # 70%, 25%, 5%
var reward = RandomUtil.weighted_choice(rewards, weights)
print(reward)

# 随机生成敌人颜色
var enemy_color = RandomUtil.random_color_range(0.0, 0.1, 1.0, 0.8)  # 红色系
enemy_sprite.modulate = enemy_color

# 随机方向发射子弹
var bullet_dir = RandomUtil.random_direction2()
bullet.velocity = bullet_dir * bullet_speed

# 概率触发事件
if RandomUtil.chance(0.1):  # 10% 概率
    spawn_rare_item()

# 生成唯一标识符
var session_id = RandomUtil.uuid_v4()
print(session_id)  # "550e8400-e29b-41d4-a716-446655440000"
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `weighted_choice(items, weights)` | 根据权重随机选择 | 见下方示例 |
| `random_color(alpha)` | 生成随机颜色 | `LintoolRandom.random_color()` |
| `random_color_range(hue_min, hue_max, sat, val)` | 指定色相范围生成颜色 | `LintoolRandom.random_color_range(0.0, 0.3)` |
| `random_vector2(min, max)` | 生成随机 2D 向量 | `LintoolRandom.random_vector2(Vector2.ZERO, Vector2.ONE)` |
| `random_vector3(min, max)` | 生成随机 3D 向量 | `LintoolRandom.random_vector3(Vector3.ZERO, Vector3.ONE)` |
| `random_direction2(length)` | 生成随机 2D 方向向量 | `LintoolRandom.random_direction2(10.0)` |
| `random_direction3(length)` | 生成随机 3D 方向向量 | `LintoolRandom.random_direction3(1.0)` |
| `chance(probability)` | 概率判断 | `LintoolRandom.chance(0.5)` → 50% 返回 `true` |
| `uuid_v4()` | 生成 UUID v4 字符串 | `LintoolRandom.uuid_v4()` |

#### 使用示例

```gdscript
# 加权随机（抽卡系统）
var rewards = ["普通", "稀有", "史诗"]
var weights = [70.0, 25.0, 5.0]  # 70%, 25%, 5%
var reward = LintoolRandom.weighted_choice(rewards, weights)
print(reward)

# 随机生成敌人颜色
var enemy_color = LintoolRandom.random_color_range(0.0, 0.1, 1.0, 0.8)  # 红色系
enemy_sprite.modulate = enemy_color

# 随机方向发射子弹
var bullet_dir = LintoolRandom.random_direction2()
bullet.velocity = bullet_dir * bullet_speed

# 概率触发事件
if LintoolRandom.chance(0.1):  # 10% 概率
    spawn_rare_item()

# 生成唯一标识符
var session_id = LintoolRandom.uuid_v4()
print(session_id)  # "550e8400-e29b-41d4-a716-446655440000"
```

---

### 时间工具 (TimeUtil)

时间格式化、时间差计算、倒计时、时间单位转换等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `format_seconds(seconds, format)` | 格式化秒数为时间字符串 | `TimeUtil.format_seconds(3661, "HH:MM:SS")` → `"01:01:01"` |
| `format_timestamp(unix_time, format)` | 格式化 Unix 时间戳 | 见下方示例 |
| `get_time_diff(from_time, to_time)` | 计算时间差 | 见下方示例 |
| `countdown_text(seconds)` | 生成倒计时文本 | `TimeUtil.countdown_text(7200)` → `"2h"` |
| `seconds_to_minutes(seconds)` | 秒转分钟 | `TimeUtil.seconds_to_minutes(120)` → `2.0` |
| `minutes_to_seconds(minutes)` | 分钟转秒 | `TimeUtil.minutes_to_seconds(2)` → `120.0` |
| `hours_to_seconds(hours)` | 小时转秒 | `TimeUtil.hours_to_seconds(1)` → `3600.0` |
| `is_expired(timestamp, duration)` | 判断时间戳是否过期 | `TimeUtil.is_expired(old_time, 3600)` |

#### 使用示例

```gdscript
# 游戏时间显示
var play_time_seconds = 3665
var formatted = TimeUtil.format_seconds(play_time_seconds, "HH:MM:SS")
time_label.text = formatted  # "01:01:05"

# 倒计时UI
var remaining = 125
countdown_label.text = TimeUtil.countdown_text(remaining)  # "2m"

# 时间戳格式化
var timestamp = Time.get_unix_time_from_system()
var date_str = TimeUtil.format_timestamp(timestamp, "YYYY-MM-DD HH:mm:SS")
print(date_str)  # "2025-11-09 14:30:00"

# 时间差计算
var diff = TimeUtil.get_time_diff(start_time, end_time)
print("游戏时长: %d天 %d小时 %d分钟" % [diff.days, diff.hours, diff.minutes])

# 检查会话过期
if TimeUtil.is_expired(session_start, 3600):  # 1小时过期
    print("会话已过期")
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `format_seconds(seconds, format)` | 格式化秒数为时间字符串 | `LintoolTime.format_seconds(3661, "HH:MM:SS")` → `"01:01:01"` |
| `format_timestamp(unix_time, format)` | 格式化 Unix 时间戳 | 见下方示例 |
| `get_time_diff(from_time, to_time)` | 计算时间差 | 见下方示例 |
| `countdown_text(seconds)` | 生成倒计时文本 | `LintoolTime.countdown_text(7200)` → `"2h"` |
| `seconds_to_minutes(seconds)` | 秒转分钟 | `LintoolTime.seconds_to_minutes(120)` → `2.0` |
| `minutes_to_seconds(minutes)` | 分钟转秒 | `LintoolTime.minutes_to_seconds(2)` → `120.0` |
| `hours_to_seconds(hours)` | 小时转秒 | `LintoolTime.hours_to_seconds(1)` → `3600.0` |
| `is_expired(timestamp, duration)` | 判断时间戳是否过期 | `LintoolTime.is_expired(old_time, 3600)` |

#### 使用示例

```gdscript
# 游戏时间显示
var play_time_seconds = 3665
var formatted = LintoolTime.format_seconds(play_time_seconds, "HH:MM:SS")
time_label.text = formatted  # "01:01:05"

# 倒计时UI
var remaining = 125
countdown_label.text = LintoolTime.countdown_text(remaining)  # "2m"

# 时间戳格式化
var timestamp = Time.get_unix_time_from_system()
var date_str = LintoolTime.format_timestamp(timestamp, "YYYY-MM-DD HH:mm:SS")
print(date_str)  # "2025-11-09 14:30:00"

# 时间差计算
var diff = LintoolTime.get_time_diff(start_time, end_time)
print("游戏时长: %d天 %d小时 %d分钟" % [diff.days, diff.hours, diff.minutes])

# 检查会话过期
if LintoolTime.is_expired(session_start, 3600):  # 1小时过期
    print("会话已过期")
```

---

### Godot 工具

---

### 节点工具 (NodeUtil)

节点查找、遍历、安全操作、层级管理等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `safe_node(node)` | 安全获取节点，验证有效性 | `NodeUtil.safe_node(player)` |
| `find_child_by_type(parent, type)` | 按类型查找子节点 | `NodeUtil.find_child_by_type(root, "CharacterBody2D")` |
| `find_children_by_type(parent, type)` | 查找所有指定类型的子节点 | `NodeUtil.find_children_by_type(scene, "Sprite2D")` |
| `find_child_by_name(parent, name)` | 按名称查找子节点 | `NodeUtil.find_child_by_name(parent, "Player")` |
| `find_child_by_group(parent, group)` | 按组名查找子节点 | `NodeUtil.find_child_by_group(scene, "enemies")` |
| `get_ancestors(node)` | 获取节点的所有祖先 | `NodeUtil.get_ancestors(child)` |
| `clone_node(node)` | 克隆节点（包含子节点） | `NodeUtil.clone_node(template)` |
| `remove_all_children(parent)` | 安全移除所有子节点 | `NodeUtil.remove_all_children(container)` |
| `set_visible_recursive(node, visible)` | 递归设置可见性 | `NodeUtil.set_visible_recursive(ui, false)` |
| `get_depth(node)` | 获取节点深度 | `NodeUtil.get_depth(child)` |

#### 使用示例

```gdscript
# 查找特定类型的节点
var player = NodeUtil.find_child_by_type(get_tree().root, "CharacterBody2D")
if player:
    print("找到玩家: ", player.name)

# 获取所有敌人
var enemies = NodeUtil.find_children_by_type(level, "Enemy")
print("敌人数量: ", enemies.size())

# 递归隐藏UI
NodeUtil.set_visible_recursive(menu_container, false)

# 克隆节点
var bullet_template = preload("res://bullet.tscn").instantiate()
var bullet = NodeUtil.clone_node(bullet_template)
add_child(bullet)

# 清空容器
NodeUtil.remove_all_children(inventory_grid)
```

节点查找、遍历、安全操作、层级管理等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `safe_node(node)` | 安全获取节点，验证有效性 | `NodeUtil.safe_node(player)` |
| `find_child_by_type(parent, type)` | 按类型查找子节点 | `NodeUtil.find_child_by_type(root, "CharacterBody2D")` |
| `find_children_by_type(parent, type)` | 查找所有指定类型的子节点 | `NodeUtil.find_children_by_type(scene, "Sprite2D")` |
| `find_child_by_name(parent, name)` | 按名称查找子节点 | `NodeUtil.find_child_by_name(parent, "Player")` |
| `find_child_by_group(parent, group)` | 按组名查找子节点 | `NodeUtil.find_child_by_group(scene, "enemies")` |
| `get_ancestors(node)` | 获取节点的所有祖先 | `NodeUtil.get_ancestors(child)` |
| `clone_node(node)` | 克隆节点（包含子节点） | `NodeUtil.clone_node(template)` |
| `remove_all_children(parent)` | 安全移除所有子节点 | `NodeUtil.remove_all_children(container)` |
| `set_visible_recursive(node, visible)` | 递归设置可见性 | `NodeUtil.set_visible_recursive(ui, false)` |
| `get_depth(node)` | 获取节点深度 | `NodeUtil.get_depth(child)` |

#### 使用示例

```gdscript
# 查找特定类型的节点
var player = NodeUtil.find_child_by_type(get_tree().root, "CharacterBody2D")
if player:
    print("找到玩家: ", player.name)

# 获取所有敌人
var enemies = NodeUtil.find_children_by_type(level, "Enemy")
print("敌人数量: ", enemies.size())

# 递归隐藏UI
NodeUtil.set_visible_recursive(menu_container, false)

# 克隆节点
var bullet_template = preload("res://bullet.tscn").instantiate()
var bullet = NodeUtil.clone_node(bullet_template)
add_child(bullet)

# 清空容器
NodeUtil.remove_all_children(inventory_grid)
```

---

### 场景工具 (SceneUtil)

场景加载、切换、实例化、保存等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `load_scene(path)` | 加载 PackedScene | `SceneUtil.load_scene("res://scenes/main.tscn")` |
| `load_and_instantiate(path)` | 加载并实例化场景 | `SceneUtil.load_and_instantiate("res://enemy.tscn")` |
| `change_scene(tree, path)` | 切换当前场景 | `SceneUtil.change_scene(get_tree(), "res://menu.tscn")` |
| `change_scene_to_packed(tree, scene)` | 切换到 PackedScene | `SceneUtil.change_scene_to_packed(get_tree(), packed)` |
| `reload_current_scene(tree)` | 重新加载当前场景 | `SceneUtil.reload_current_scene(get_tree())` |
| `save_scene(node, path)` | 保存节点为场景 | `SceneUtil.save_scene(level, "user://level.tscn")` |
| `get_current_scene(tree)` | 获取当前场景节点 | `SceneUtil.get_current_scene(get_tree())` |
| `instance_scene_at(scene, parent, position)` | 在指定位置实例化 | `SceneUtil.instance_scene_at(enemy, level, pos)` |

#### 使用示例

```gdscript
# 加载并实例化敌人
var enemy = SceneUtil.load_and_instantiate("res://scenes/enemy.tscn")
if enemy:
    get_tree().current_scene.add_child(enemy)
    enemy.global_position = spawn_point.global_position

# 切换场景
SceneUtil.change_scene(get_tree(), "res://scenes/game_over.tscn")

# 重新加载当前关卡
SceneUtil.reload_current_scene(get_tree())

# 在指定位置生成敌人
var enemy_scene = preload("res://enemy.tscn")
for i in range(10):
    var pos = Vector2(randf() * 800, randf() * 600)
    SceneUtil.instance_scene_at(enemy_scene, self, pos)
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `load_scene(path)` | 加载 PackedScene | `SceneUtil.load_scene("res://scenes/main.tscn")` |
| `load_and_instantiate(path)` | 加载并实例化场景 | `SceneUtil.load_and_instantiate("res://enemy.tscn")` |
| `change_scene(tree, path)` | 切换当前场景 | `SceneUtil.change_scene(get_tree(), "res://menu.tscn")` |
| `change_scene_to_packed(tree, scene)` | 切换到 PackedScene | `SceneUtil.change_scene_to_packed(get_tree(), packed)` |
| `reload_current_scene(tree)` | 重新加载当前场景 | `SceneUtil.reload_current_scene(get_tree())` |
| `save_scene(node, path)` | 保存节点为场景 | `SceneUtil.save_scene(level, "user://level.tscn")` |
| `get_current_scene(tree)` | 获取当前场景节点 | `SceneUtil.get_current_scene(get_tree())` |
| `instance_scene_at(scene, parent, position)` | 在指定位置实例化 | `SceneUtil.instance_scene_at(enemy, level, pos)` |

#### 使用示例

```gdscript
# 加载并实例化敌人
var enemy = SceneUtil.load_and_instantiate("res://scenes/enemy.tscn")
if enemy:
    get_tree().current_scene.add_child(enemy)
    enemy.global_position = spawn_point.global_position

# 切换场景
SceneUtil.change_scene(get_tree(), "res://scenes/game_over.tscn")

# 重新加载当前关卡
SceneUtil.reload_current_scene(get_tree())

# 在指定位置生成敌人
var enemy_scene = preload("res://enemy.tscn")
for i in range(10):
    var pos = Vector2(randf() * 800, randf() * 600)
    SceneUtil.instance_scene_at(enemy_scene, self, pos)
```

---

### 资源工具 (ResourceUtil)

资源加载、保存、管理、预加载等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `load_resource(path)` | 加载资源 | `ResourceUtil.load_resource("res://icon.svg")` |
| `load_resource_async(path)` | 异步加载资源 | `ResourceUtil.load_resource_async("res://large.png")` |
| `get_load_progress(path)` | 获取异步加载进度 | `ResourceUtil.get_load_progress(path)` |
| `save_resource(resource, path)` | 保存资源 | `ResourceUtil.save_resource(data, "user://save.tres")` |
| `resource_exists(path)` | 检查资源是否存在 | `ResourceUtil.resource_exists("res://data.json")` |
| `get_dependencies(path)` | 获取资源依赖列表 | `ResourceUtil.get_dependencies("res://scene.tscn")` |
| `duplicate_resource(resource)` | 复制资源 | `ResourceUtil.duplicate_resource(original)` |
| `batch_load(paths)` | 批量加载资源 | `ResourceUtil.batch_load(resource_paths)` |

#### 使用示例

```gdscript
# 加载资源
var texture = ResourceUtil.load_resource("res://sprites/player.png")
if texture:
    sprite.texture = texture

# 批量加载
var paths = ["res://icon.svg", "res://theme.tres", "res://sound.wav"]
var resources = ResourceUtil.batch_load(paths)
for path in resources:
    print("加载成功: ", path)

# 异步加载大文件
ResourceUtil.load_resource_async("res://large_texture.png")
while true:
    var progress = ResourceUtil.get_load_progress("res://large_texture.png")
    if progress[1] == ResourceLoader.THREAD_LOAD_LOADED:
        var resource = ResourceUtil.get_loaded_resource("res://large_texture.png")
        break
    await get_tree().process_frame

# 保存自定义资源
var save_data = CustomResource.new()
ResourceUtil.save_resource(save_data, "user://save_01.tres")
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `load_resource(path)` | 加载资源 | `ResourceUtil.load_resource("res://icon.svg")` |
| `load_resource_async(path)` | 异步加载资源 | `ResourceUtil.load_resource_async("res://large.png")` |
| `get_load_progress(path)` | 获取异步加载进度 | `ResourceUtil.get_load_progress(path)` |
| `save_resource(resource, path)` | 保存资源 | `ResourceUtil.save_resource(data, "user://save.tres")` |
| `resource_exists(path)` | 检查资源是否存在 | `ResourceUtil.resource_exists("res://data.json")` |
| `get_dependencies(path)` | 获取资源依赖列表 | `ResourceUtil.get_dependencies("res://scene.tscn")` |
| `duplicate_resource(resource)` | 复制资源 | `ResourceUtil.duplicate_resource(original)` |
| `batch_load(paths)` | 批量加载资源 | `ResourceUtil.batch_load(resource_paths)` |

#### 使用示例

```gdscript
# 加载资源
var texture = ResourceUtil.load_resource("res://sprites/player.png")
if texture:
    sprite.texture = texture

# 批量加载
var paths = ["res://icon.svg", "res://theme.tres", "res://sound.wav"]
var resources = ResourceUtil.batch_load(paths)
for path in resources:
    print("加载成功: ", path)

# 异步加载大文件
ResourceUtil.load_resource_async("res://large_texture.png")
while true:
    var progress = ResourceUtil.get_load_progress("res://large_texture.png")
    if progress[1] == ResourceLoader.THREAD_LOAD_LOADED:
        var resource = ResourceUtil.get_loaded_resource("res://large_texture.png")
        break
    await get_tree().process_frame

# 保存自定义资源
var save_data = CustomResource.new()
ResourceUtil.save_resource(save_data, "user://save_01.tres")
```

---

### 信号工具 (SignalUtil)

信号连接、断开、发射、管理等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `safe_connect(source, signal, target)` | 安全连接信号 | `SignalUtil.safe_connect(button, "pressed", on_click)` |
| `safe_disconnect(source, signal, target)` | 安全断开信号 | `SignalUtil.safe_disconnect(button, "pressed", on_click)` |
| `is_signal_connected(source, signal, target)` | 检查信号是否已连接 | `SignalUtil.is_signal_connected(node, "ready", func)` |
| `disconnect_all(obj, signal)` | 断开对象的所有信号 | `SignalUtil.disconnect_all(player)` |
| `get_connection_count(source, signal)` | 获取信号连接数量 | `SignalUtil.get_connection_count(emitter, "fired")` |
| `connect_once(source, signal, target)` | 一次性连接 | `SignalUtil.connect_once(timer, "timeout", func)` |
| `deferred_connect(source, signal, target)` | 延迟连接 | `SignalUtil.deferred_connect(node, "ready", func)` |
| `create_user_signal(obj, signal_name)` | 创建自定义信号 | `SignalUtil.create_user_signal(obj, "custom_event")` |

#### 使用示例

```gdscript
# 安全连接按钮信号
SignalUtil.safe_connect(start_button, "pressed", func(): start_game())

# 一次性连接（触发后自动断开）
SignalUtil.connect_once(animation, "finished", func(): queue_free())

# 批量连接
var buttons = get_tree().get_nodes_in_group("menu_buttons")
for button in buttons:
    SignalUtil.safe_connect(button, "pressed", on_button_click)

# 断开所有连接
SignalUtil.disconnect_all(old_ui)

# 创建自定义信号
SignalUtil.create_user_signal(game_manager, "level_completed")
game_manager.emit_signal("level_completed", level_id)
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `safe_connect(source, signal, target)` | 安全连接信号 | `SignalUtil.safe_connect(button, "pressed", on_click)` |
| `safe_disconnect(source, signal, target)` | 安全断开信号 | `SignalUtil.safe_disconnect(button, "pressed", on_click)` |
| `is_signal_connected(source, signal, target)` | 检查信号是否已连接 | `SignalUtil.is_signal_connected(node, "ready", func)` |
| `disconnect_all(obj, signal)` | 断开对象的所有信号 | `SignalUtil.disconnect_all(player)` |
| `get_connection_count(source, signal)` | 获取信号连接数量 | `SignalUtil.get_connection_count(emitter, "fired")` |
| `connect_once(source, signal, target)` | 一次性连接 | `SignalUtil.connect_once(timer, "timeout", func)` |
| `deferred_connect(source, signal, target)` | 延迟连接 | `SignalUtil.deferred_connect(node, "ready", func)` |
| `create_user_signal(obj, signal_name)` | 创建自定义信号 | `SignalUtil.create_user_signal(obj, "custom_event")` |

#### 使用示例

```gdscript
# 安全连接按钮信号
SignalUtil.safe_connect(start_button, "pressed", func(): start_game())

# 一次性连接（触发后自动断开）
SignalUtil.connect_once(animation, "finished", func(): queue_free())

# 批量连接
var buttons = get_tree().get_nodes_in_group("menu_buttons")
for button in buttons:
    SignalUtil.safe_connect(button, "pressed", on_button_click)

# 断开所有连接
SignalUtil.disconnect_all(old_ui)

# 创建自定义信号
SignalUtil.create_user_signal(game_manager, "level_completed")
game_manager.emit_signal("level_completed", level_id)
```

---

### 输入工具 (InputUtil)

输入检测、按键判断、鼠标操作、手柄支持等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `is_action_pressed(action)` | 检查动作是否被按下 | `InputUtil.is_action_pressed("jump")` |
| `is_action_just_pressed(action)` | 检查动作是否刚按下 | `InputUtil.is_action_just_pressed("fire")` |
| `get_action_strength(action)` | 获取动作强度 | `InputUtil.get_action_strength("accelerate")` |
| `get_axis(negative, positive)` | 获取轴向输入 | `InputUtil.get_axis("move_left", "move_right")` |
| `get_vector(neg_x, pos_x, neg_y, pos_y)` | 获取向量输入 | `InputUtil.get_vector("left", "right", "up", "down")` |
| `get_mouse_position()` | 获取鼠标位置 | `InputUtil.get_mouse_position()` |
| `is_mouse_button_pressed(button)` | 检查鼠标按钮 | `InputUtil.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)` |
| `hide_mouse()` | 隐藏鼠标 | `InputUtil.hide_mouse()` |
| `show_mouse()` | 显示鼠标 | `InputUtil.show_mouse()` |
| `vibrate_controller(weak, strong, duration)` | 震动手柄 | `InputUtil.vibrate_controller(0.5, 1.0, 0.2)` |

#### 使用示例

```gdscript
# 玩家移动输入
func _process(delta):
    var movement = InputUtil.get_vector("move_left", "move_right", "move_up", "move_down")
    velocity = movement * speed
    move_and_slide()

# 跳跃检测
if InputUtil.is_action_just_pressed("jump") and is_on_floor():
    velocity.y = jump_force

# 鼠标点击检测
if InputUtil.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
    var mouse_pos = InputUtil.get_mouse_position()
    shoot_at(mouse_pos)

# 手柄震动
func on_hit():
    InputUtil.vibrate_controller(0.3, 0.7, 0.1)  # 弱、强、时长

# 模拟摇杆输入
var horizontal = InputUtil.get_axis("move_left", "move_right")
var vertical = InputUtil.get_axis("move_up", "move_down")
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `is_action_pressed(action)` | 检查动作是否被按下 | `InputUtil.is_action_pressed("jump")` |
| `is_action_just_pressed(action)` | 检查动作是否刚按下 | `InputUtil.is_action_just_pressed("fire")` |
| `get_action_strength(action)` | 获取动作强度 | `InputUtil.get_action_strength("accelerate")` |
| `get_axis(negative, positive)` | 获取轴向输入 | `InputUtil.get_axis("move_left", "move_right")` |
| `get_vector(neg_x, pos_x, neg_y, pos_y)` | 获取向量输入 | `InputUtil.get_vector("left", "right", "up", "down")` |
| `get_mouse_position()` | 获取鼠标位置 | `InputUtil.get_mouse_position()` |
| `is_mouse_button_pressed(button)` | 检查鼠标按钮 | `InputUtil.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)` |
| `hide_mouse()` | 隐藏鼠标 | `InputUtil.hide_mouse()` |
| `show_mouse()` | 显示鼠标 | `InputUtil.show_mouse()` |
| `vibrate_controller(weak, strong, duration)` | 震动手柄 | `InputUtil.vibrate_controller(0.5, 1.0, 0.2)` |

#### 使用示例

```gdscript
# 玩家移动输入
func _process(delta):
    var movement = InputUtil.get_vector("move_left", "move_right", "move_up", "move_down")
    velocity = movement * speed
    move_and_slide()

# 跳跃检测
if InputUtil.is_action_just_pressed("jump") and is_on_floor():
    velocity.y = jump_force

# 鼠标点击检测
if InputUtil.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
    var mouse_pos = InputUtil.get_mouse_position()
    shoot_at(mouse_pos)

# 手柄震动
func on_hit():
    InputUtil.vibrate_controller(0.3, 0.7, 0.1)  # 弱、强、时长

# 模拟摇杆输入
var horizontal = InputUtil.get_axis("move_left", "move_right")
var vertical = InputUtil.get_axis("move_up", "move_down")
```

---

### 补间动画工具 (TweenUtil)

补间动画创建、配置、常用动画效果等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `create_tween(node)` | 创建 Tween 对象 | `TweenUtil.create_tween(self)` |
| `move_to(node, target, duration)` | 移动到目标位置 | `TweenUtil.move_to(sprite, Vector2(100, 100), 1.0)` |
| `scale_to(node, target, duration)` | 缩放到目标大小 | `TweenUtil.scale_to(node, Vector2(2, 2), 0.5)` |
| `rotate_to(node, target, duration)` | 旋转到目标角度 | `TweenUtil.rotate_to(sprite, PI, 1.0)` |
| `fade_in(node, duration)` | 淡入效果 | `TweenUtil.fade_in(ui_panel, 0.3)` |
| `fade_out(node, duration)` | 淡出效果 | `TweenUtil.fade_out(sprite, 0.5)` |
| `color_to(node, color, duration)` | 颜色渐变 | `TweenUtil.color_to(sprite, Color.RED, 1.0)` |
| `shake(node, strength, duration)` | 震动效果 | `TweenUtil.shake(camera, 10.0, 0.5)` |
| `delay_call(node, delay, callback)` | 延迟执行 | `TweenUtil.delay_call(self, 2.0, func(): print("Done"))` |

#### 使用示例

```gdscript
# 平滑移动
TweenUtil.move_to(player, target_position, 1.0, Tween.TRANS_CUBIC, Tween.EASE_OUT)

# UI 淡入淡出
TweenUtil.fade_in(menu, 0.3)
await get_tree().create_timer(3.0).timeout
TweenUtil.fade_out(menu, 0.3)

# 震动效果（受击、地震）
func on_damage():
    TweenUtil.shake(camera, 15.0, 0.2, 10)

# 延迟执行
TweenUtil.delay_call(self, 2.0, func(): 
    enemy.queue_free()
)

# 序列动画
var actions = [
    {"property": "position:x", "value": 100, "duration": 0.5},
    {"property": "position:y", "value": 200, "duration": 0.5},
    {"property": "scale", "value": Vector2(2, 2), "duration": 0.3}
]
TweenUtil.create_sequence(node, actions)

# 并行动画
var actions = [
    {"property": "position", "value": Vector2(100, 100), "duration": 1.0},
    {"property": "modulate:a", "value": 0.0, "duration": 1.0}
]
TweenUtil.create_parallel(node, actions)  # 同时移动和淡出
```

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `create_tween(node)` | 创建 Tween 对象 | `TweenUtil.create_tween(self)` |
| `move_to(node, target, duration)` | 移动到目标位置 | `TweenUtil.move_to(sprite, Vector2(100, 100), 1.0)` |
| `scale_to(node, target, duration)` | 缩放到目标大小 | `TweenUtil.scale_to(node, Vector2(2, 2), 0.5)` |
| `rotate_to(node, target, duration)` | 旋转到目标角度 | `TweenUtil.rotate_to(sprite, PI, 1.0)` |
| `fade_in(node, duration)` | 淡入效果 | `TweenUtil.fade_in(ui_panel, 0.3)` |
| `fade_out(node, duration)` | 淡出效果 | `TweenUtil.fade_out(sprite, 0.5)` |
| `color_to(node, color, duration)` | 颜色渐变 | `TweenUtil.color_to(sprite, Color.RED, 1.0)` |
| `shake(node, strength, duration)` | 震动效果 | `TweenUtil.shake(camera, 10.0, 0.5)` |
| `delay_call(node, delay, callback)` | 延迟执行 | `TweenUtil.delay_call(self, 2.0, func(): print("Done"))` |

#### 使用示例

```gdscript
# 平滑移动
TweenUtil.move_to(player, target_position, 1.0, Tween.TRANS_CUBIC, Tween.EASE_OUT)

# UI 淡入淡出
TweenUtil.fade_in(menu, 0.3)
await get_tree().create_timer(3.0).timeout
TweenUtil.fade_out(menu, 0.3)

# 震动效果（受击、地震）
func on_damage():
    TweenUtil.shake(camera, 15.0, 0.2, 10)

# 延迟执行
TweenUtil.delay_call(self, 2.0, func(): 
    enemy.queue_free()
)

# 序列动画
var actions = [
    {"property": "position:x", "value": 100, "duration": 0.5},
    {"property": "position:y", "value": 200, "duration": 0.5},
    {"property": "scale", "value": Vector2(2, 2), "duration": 0.3}
]
TweenUtil.create_sequence(node, actions)

# 并行动画
var actions = [
    {"property": "position", "value": Vector2(100, 100), "duration": 1.0},
    {"property": "modulate:a", "value": 0.0, "duration": 1.0}
]
TweenUtil.create_parallel(node, actions)  # 同时移动和淡出
```

---

### 保存工具 (SaveUtil)

保存游戏数据、配置文件、进度管理等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `save_data(data, filename)` | 保存数据到文件 | `SaveUtil.save_data(player_data, "player.sav")` |
| `load_data(filename, default)` | 从文件加载数据 | `SaveUtil.load_data("player.sav", {})` |
| `save_json(data, filename)` | 保存JSON数据 | `SaveUtil.save_json(config, "settings.json")` |
| `load_json(filename, default)` | 加载JSON数据 | `SaveUtil.load_json("settings.json", {})` |
| `save_encrypted(data, filename, key)` | 加密保存数据 | `SaveUtil.save_encrypted(save_data, "secure.sav", "secret_key")` |
| `load_encrypted(filename, key, default)` | 解密加载数据 | `SaveUtil.load_encrypted("secure.sav", "secret_key", {})` |
| `delete_save(filename)` | 删除保存文件 | `SaveUtil.delete_save("old_save.sav")` |
| `save_exists(filename)` | 检查保存文件是否存在 | `SaveUtil.save_exists("player.sav")` |
| `get_save_path(filename)` | 获取保存文件完整路径 | `SaveUtil.get_save_path("config.json")` |
| `list_save_files(pattern)` | 列出匹配的保存文件 | `SaveUtil.list_save_files("*.sav")` |

#### 使用示例

```gdscript
# 保存游戏进度
var player_data = {
    "level": player.level,
    "health": player.health,
    "inventory": player.inventory
}
SaveUtil.save_data(player_data, "player.sav")

# 加载游戏进度
var loaded_data = SaveUtil.load_data("player.sav", {})
if not loaded_data.is_empty():
    player.level = loaded_data["level"]
    player.health = loaded_data["health"]

# 配置文件操作
var settings = {
    "volume": 0.8,
    "language": "zh_CN",
    "fullscreen": false
}
SaveUtil.save_json(settings, "settings.json")

var loaded_settings = SaveUtil.load_json("settings.json", {})

# 安全保存（加密）
var sensitive_data = {"high_score": 10000, "achievements": ["first_win", "speed_run"]}
var encryption_key = "my_secret_key_2025"
SaveUtil.save_encrypted(sensitive_data, "secure.sav", encryption_key)

# 列出所有保存文件
var save_files = SaveUtil.list_save_files("*.sav")
for file in save_files:
    print("找到保存文件: ", file)
```

---

### UI工具 (UIUtil)

UI组件创建、管理、动画效果等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `create_label(text, theme)` | 创建标签 | `UIUtil.create_label("Hello World")` |
| `create_button(text, callback)` | 创建按钮 | `UIUtil.create_button("Click Me", on_click)` |
| `create_panel(style)` | 创建面板 | `UIUtil.create_panel("background")` |
| `add_tooltip(control, text)` | 添加工具提示 | `UIUtil.add_tooltip(button, "点击执行操作")` |
| `flash_control(control, duration)` | 闪烁控件 | `UIUtil.flash_control(label, 0.5)` |
| `shake_control(control, strength, duration)` | 震动控件 | `UIUtil.shake_control(window, 5.0, 0.3)` |
| `fade_in_control(control, duration)` | 淡入控件 | `UIUtil.fade_in_control(panel, 0.3)` |
| `fade_out_control(control, duration)` | 淡出控件 | `UIUtil.fade_out_control(panel, 0.3)` |
| `slide_in_control(control, direction, distance, duration)` | 滑入控件 | `UIUtil.slide_in_control(menu, Vector2.LEFT, 200, 0.5)` |
| `create_progress_bar(value, max_value)` | 创建进度条 | `UIUtil.create_progress_bar(50, 100)` |

#### 使用示例

```gdscript
# 创建UI组件
var label = UIUtil.create_label("欢迎来到游戏!")
var button = UIUtil.create_button("开始游戏", func(): start_game())

# 添加到界面
ui_container.add_child(label)
ui_container.add_child(button)

# 添加工具提示
UIUtil.add_tooltip(button, "点击开始新的游戏")

# 视觉效果
UIUtil.flash_control(achievement_label, 1.0)  # 成就提示闪烁
UIUtil.shake_control(error_window, 10.0, 0.2)  # 错误窗口震动

# 动画效果
UIUtil.fade_in_control(main_menu, 0.5)
UIUtil.slide_in_control(side_panel, Vector2.RIGHT, 300, 0.3)

# 创建进度条
var health_bar = UIUtil.create_progress_bar(player.health, player.max_health)
health_bar.value = player.health
```

---

### 相机工具 (CameraUtil)

相机控制、跟随、震动、边界限制等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `follow_target(camera, target, speed)` | 相机跟随目标 | `CameraUtil.follow_target(camera, player, 5.0)` |
| `set_boundary(camera, min_pos, max_pos)` | 设置相机边界 | `CameraUtil.set_boundary(camera, Vector2.ZERO, level_size)` |
| `shake(camera, strength, duration)` | 相机震动效果 | `CameraUtil.shake(camera, 10.0, 0.5)` |
| `zoom_to(camera, target_zoom, duration)` | 相机缩放 | `CameraUtil.zoom_to(camera, 1.5, 1.0)` |
| `move_to(camera, target_position, duration)` | 相机移动到位置 | `CameraUtil.move_to(camera, boss_room_center, 2.0)` |
| `look_at(camera, target)` | 相机看向目标 | `CameraUtil.look_at(camera, enemy)` |
| `reset(camera, duration)` | 重置相机状态 | `CameraUtil.reset(camera, 1.0)` |
| `get_camera_bounds(camera)` | 获取相机边界 | `CameraUtil.get_camera_bounds(camera)` |

#### 使用示例

```gdscript
# 相机跟随玩家
CameraUtil.follow_target(main_camera, player, 3.0)

# 设置关卡边界
var level_min = Vector2.ZERO
var level_max = Vector2(2000, 1500)
CameraUtil.set_boundary(main_camera, level_min, level_max)

# 受击震动效果
func on_player_hit():
    CameraUtil.shake(main_camera, 15.0, 0.2)

# 战斗镜头缩放
func on_boss_fight_start():
    CameraUtil.zoom_to(main_camera, 1.2, 0.5)

# 移动到特定区域
func focus_on_treasure():
    CameraUtil.move_to(main_camera, treasure_chest.position, 1.0)

# BOSS战视角
func focus_on_boss():
    CameraUtil.look_at(main_camera, boss.position)
```

---

### 音频工具 (AudioUtil)

音频播放、管理、效果处理等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `play_sound(sound_path, volume, pitch)` | 播放音效 | `AudioUtil.play_sound("res://sounds/jump.wav", -10, 1.2)` |
| `play_music(music_path, volume, loop)` | 播放音乐 | `AudioUtil.play_music("res://music/battle.mp3", -5, true)` |
| `stop_music(fade_duration)` | 停止音乐 | `AudioUtil.stop_music(2.0)` |
| `set_volume(category, volume)` | 设置音量 | `AudioUtil.set_volume("sfx", -3)` |
| `get_volume(category)` | 获取音量 | `AudioUtil.get_volume("music")` |
| `crossfade_music(new_music, duration)` | 音乐交叉淡入淡出 | `AudioUtil.crossfade_music("res://music/ambient.mp3", 3.0)` |
| `play_spatial_sound(sound_path, position)` | 播放3D音效 | `AudioUtil.play_spatial_sound("res://sounds/explosion.wav", explosion_pos)` |
| `set_listener_position(position)` | 设置听者位置 | `AudioUtil.set_listener_position(player.position)` |

#### 使用示例

```gdscript
# 播放音效
AudioUtil.play_sound("res://sounds/jump.wav", 0, 1.0)
AudioUtil.play_sound("res://sounds/coin.wav", -5, 1.5)  # 高音调金币声

# 背景音乐管理
func on_game_start():
    AudioUtil.play_music("res://music/menu.mp3", -10, true)

func on_level_start():
    AudioUtil.crossfade_music("res://music/level1.mp3", 2.0)

func on_game_pause():
    AudioUtil.stop_music(1.0)

# 音量控制
AudioUtil.set_volume("music", -5)  # 降低音乐音量
AudioUtil.set_volume("sfx", 0)    # 保持音效音量

# 3D音效
func on_explosion(position):
    AudioUtil.play_spatial_sound("res://sounds/explosion.wav", position)

# 更新听者位置（用于3D音效）
func _process(delta):
    AudioUtil.set_listener_position(player.global_position)
```

---

### 对话框工具 (DialogUtil)

对话系统、文本显示、选项处理等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `show_dialog(text, speaker, portrait)` | 显示对话 | `DialogUtil.show_dialog("你好，冒险者！", "NPC", "res://portraits/npc.png")` |
| `show_choices(choices, callback)` | 显示选择项 | `DialogUtil.show_choices(["是", "否"], on_choice_made)` |
| `type_text(text, speed)` | 打字机效果 | `DialogUtil.type_text("慢慢显示的文字", 0.05)` |
| `clear_dialog()` | 清除对话 | `DialogUtil.clear_dialog()` |
| `set_dialog_theme(theme)` | 设置对话框主题 | `DialogUtil.set_dialog_theme(custom_theme)` |
| `add_dialog_action(action)` | 添加对话动作 | `DialogUtil.add_dialog_action(func(): character.animate("talk"))` |
| `wait_for_input()` | 等待用户输入 | `DialogUtil.wait_for_input()` |
| `close_dialog()` | 关闭对话框 | `DialogUtil.close_dialog()` |

#### 使用示例

```gdscript
# 基本对话
DialogUtil.show_dialog("欢迎来到我的商店，需要什么吗？", "商人", "res://portraits/merchant.png")

# 带选择的对话
func talk_to_npc():
    DialogUtil.show_dialog("你想要什么？", "NPC")
    var choices = ["购买物品", "询问信息", "离开"]
    DialogUtil.show_choices(choices, on_npc_choice)

func on_npc_choice(selected_index):
    match selected_index:
        0:
            open_shop()
        1:
            DialogUtil.show_dialog("这个任务很危险，小心点。", "NPC")
        2:
            DialogUtil.close_dialog()

# 打字机效果
DialogUtil.type_text("这是一段慢慢显示的重要信息...", 0.05)

# 带动作的对话
DialogUtil.show_dialog("看我的技能！")
DialogUtil.add_dialog_action(func(): player.use_skill())
DialogUtil.wait_for_input()
DialogUtil.show_dialog("厉害吧？")

# 自定义主题
var custom_theme = {
    "background_color": Color(0, 0, 0, 0.8),
    "text_color": Color.WHITE,
    "font_size": 16
}
DialogUtil.set_dialog_theme(custom_theme)
```

---

### 物理工具 (PhysicsUtil)

物理检测、碰撞处理、力应用等功能。

#### 方法列表

| 方法 | 说明 | 示例 |
|------|------|------|
| `raycast(from, to, collision_mask)` | 射线检测 | `PhysicsUtil.raycast(player_pos, target_pos, 1)` |
| `overlap_area(center, radius, collision_mask)` | 区域重叠检测 | `PhysicsUtil.overlap_area(explosion_pos, 100, 2)` |
| `apply_impulse(node, impulse, position)` | 应用力冲量 | `PhysicsUtil.apply_impulse(crate, Vector2(0, -100), hit_point)` |
| `apply_force(node, force, position)` | 应用力 | `PhysicsUtil.apply_force(ship, Vector2(100, 0), Vector2.ZERO)` |
| `get_collisions(node)` | 获取碰撞信息 | `PhysicsUtil.get_collisions(player)` |
| `is_on_floor(node)` | 检查是否在地面 | `PhysicsUtil.is_on_floor(player)` |
| `is_on_wall(node)` | 检查是否在墙面 | `PhysicsUtil.is_on_wall(player)` |
| `is_on_ceiling(node)` | 检查是否在天花板 | `PhysicsUtil.is_on_ceiling(player)` |

#### 使用示例

```gdscript
# 射线检测
var from = player.position
var to = from + Vector2(0, 50)
var hit = PhysicsUtil.raycast(from, to, 1)
if hit:
    print("击中: ", hit.collider.name)

# 区域检测（爆炸效果）
var enemies = PhysicsUtil.overlap_area(explosion_position, 150, 2)
for enemy in enemies:
    var distance = enemy.position.distance_to(explosion_position)
    var damage = 100 * (1 - distance / 150)
    enemy.take_damage(damage)

# 物理力应用
func kick_ball(ball, direction):
    var impulse = direction * 500
    PhysicsUtil.apply_impulse(ball, impulse, ball.position)

# 力持续作用
func rocket_boost(ship):
    var force = ship.transform.basis_xform(Vector2(0, -2000))
    PhysicsUtil.apply_force(ship, force, ship.position)

# 平台游戏检测
func _physics_process(delta):
    if PhysicsUtil.is_on_floor(player):
        can_jump = true
    
    if PhysicsUtil.is_on_wall(player):
        wall_sliding = true
```

---

## 🧪 测试

本项目使用 [gdUnit4](https://github.com/MikeSchulze/gdUnit4) 进行单元测试。

### 运行测试

#### 方法 1: 命令行运行（推荐）

```bash
# Windows
godot.exe --headless --path . -s addons/gdUnit4/bin/GdUnitCmdTool.gd --ignoreHeadlessMode

# Linux/macOS
godot --headless --path . -s addons/gdUnit4/bin/GdUnitCmdTool.gd --ignoreHeadlessMode
```

#### 方法 2: Godot 编辑器

1. 打开 Godot 编辑器
2. 点击底部的 **gdUnit4** 面板
3. 选择 `addons/lintool/tests/core/` 目录
4. 点击 **Run Tests** 按钮

#### 方法 3: Windows 批处理脚本

项目提供了几个 Windows 批处理脚本用于快速运行测试：

- `run_tests.cmd` - 运行核心工具类测试
- `run_godot_tests.cmd` - 运行 Godot 工具类测试
- `run_all_tests.cmd` - 运行所有测试（核心 + Godot）

使用前请确保已设置 `GODOT_BIN` 环境变量指向 Godot 可执行文件，或在脚本中直接设置 `GODOT_PATH` 变量。

### 测试覆盖

所有工具类都有对应的测试文件，总计 **680 个测试用例**，全部通过：

> 💡 **提示**: 除了使用 Godot 编辑器或命令行运行测试外，项目还提供了 Windows 批处理脚本用于快速运行测试：
> - `run_tests.cmd` - 运行核心工具类测试
> - `run_godot_tests.cmd` - 运行 Godot 工具类测试
> - `run_all_tests.cmd` - 运行所有测试（核心 + Godot）

**核心工具测试：**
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

**Godot 工具测试：**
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

---

## 🤝 贡献

欢迎贡献代码、报告问题或提出新功能建议！

### 贡献指南

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

### 开发规范

- 所有新功能必须编写单元测试
- 遵循 GDScript 官方代码风格
- 为所有公共方法添加详细的文档注释
- 确保所有测试通过后再提交 PR

---

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

---

## 🙏 致谢

- 感谢 [Godot Engine](https://godotengine.org/) 提供优秀的游戏引擎
- 感谢 [gdUnit4](https://github.com/MikeSchulze/gdUnit4) 提供测试框架
- 感谢所有贡献者和使用者的支持

---

## 📞 联系方式

- 作者: Lin
- 问题反馈: [GitHub Issues](https://github.com/yourusername/lintool/issues)

---

<div align="center">

**如果这个项目对你有帮助，请给一个 ⭐ Star！**

 Made with ❤️ for Godot Community

</div>