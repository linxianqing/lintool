# 核心工具

核心工具是通用功能类，不依赖于 Godot 引擎特定功能，可以在任何 GDScript 项目中使用。

## 目录

- [字符串工具 (StringUtil)](#字符串工具-stringutil)
- [数组工具 (ArrayUtil)](#数组工具-arrayutil)
- [数学工具 (MathUtil)](#数学工具-mathutil)
- [文件工具 (FileUtil)](#文件工具-fileutil)
- [随机数工具 (RandomUtil)](#随机数工具-randomutil)
- [时间工具 (TimeUtil)](#时间工具-timeutil)
- [颜色工具 (ColorUtil)](#颜色工具-colorutil)
- [加密工具 (CryptoUtil)](#加密工具-cryptoutil)
- [字典工具 (DictionaryUtil)](#字典工具-dictionaryutil)
- [验证工具 (ValidationUtil)](#验证工具-validationutil)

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

### 字典工具 (DictionaryUtil) - 高级功能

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