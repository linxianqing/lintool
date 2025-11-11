# Godot 工具

Godot 工具是专门为 Godot 引擎设计的功能类，依赖于 Godot 引擎的特定功能。

## 目录

- [节点工具 (NodeUtil)](#节点工具-nodeutil)
- [场景工具 (SceneUtil)](#场景工具-sceneutil)
- [资源工具 (ResourceUtil)](#资源工具-resourceutil)
- [信号工具 (SignalUtil)](#信号工具-signalutil)
- [输入工具 (InputUtil)](#输入工具-inpututil)
- [补间动画工具 (TweenUtil)](#补间动画工具-tweenutil)
- [保存工具 (SaveUtil)](#保存工具-saveutil)
- [UI工具 (UIUtil)](#ui工具-uiutil)
- [相机工具 (CameraUtil)](#相机工具-camerautil)
- [音频工具 (AudioUtil)](#音频工具-audioutil)
- [对话框工具 (DialogUtil)](#对话框工具-dialogutil)
- [物理工具 (PhysicsUtil)](#物理工具-physicsutil)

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