extends RefCounted

## 调试工具类
## 提供开发调试辅助功能,包括性能监控、几何绘制等
## 所有方法均为静态方法,无需实例化

## 性能分析器存储
static var _profilers: Dictionary = {}

## 性能数据记录
static var _performance_logs: Dictionary = {}

## FPS计数器节点
static var _fps_label: Label = null

## 调试HUD节点
static var _debug_hud: Control = null

## 调试绘制节点
static var _debug_draw_node: Node2D = null

## 显示/隐藏FPS计数器
## @param enabled: bool - 是否显示
static func show_fps(enabled: bool) -> void:
	if not OS.is_debug_build():
		return
	
	if enabled and _fps_label == null:
		_fps_label = Label.new()
		_fps_label.position = Vector2(10, 10)
		_fps_label.add_theme_font_size_override("font_size", 20)
		
		var scene_tree = Engine.get_main_loop() as SceneTree
		if scene_tree and scene_tree.root:
			scene_tree.root.add_child(_fps_label)
			_fps_label.process_mode = Node.PROCESS_MODE_ALWAYS
	elif not enabled and _fps_label != null:
		_fps_label.queue_free()
		_fps_label = null
	
	if _fps_label:
		_fps_label.visible = enabled
		if enabled:
			_update_fps_display()

## 更新FPS显示
static func _update_fps_display() -> void:
	if _fps_label:
		_fps_label.text = "FPS: %d" % Engine.get_frames_per_second()
		
		var scene_tree = Engine.get_main_loop() as SceneTree
		if scene_tree:
			scene_tree.create_timer(0.5).timeout.connect(_update_fps_display)

## 绘制调试线条
## @param from: Vector2 - 起点
## @param to: Vector2 - 终点
## @param color: Color - 颜色
## @param duration: float - 持续时间(秒),0为一帧,-1为永久
static func draw_line(from: Vector2, to: Vector2, color: Color = Color.WHITE, duration: float = 0.0) -> void:
	if not OS.is_debug_build():
		return
	
	_ensure_debug_draw_node()
	
	if _debug_draw_node:
		var line_data = {
			"type": "line",
			"from": from,
			"to": to,
			"color": color,
			"duration": duration,
			"time": Time.get_ticks_msec() / 1000.0
		}
		_debug_draw_node.set_meta("draw_commands", _get_draw_commands() + [line_data])

## 绘制调试圆形
## @param center: Vector2 - 圆心
## @param radius: float - 半径
## @param color: Color - 颜色
## @param duration: float - 持续时间
static func draw_circle(center: Vector2, radius: float, color: Color = Color.WHITE, duration: float = 0.0) -> void:
	if not OS.is_debug_build():
		return
	
	_ensure_debug_draw_node()
	
	if _debug_draw_node:
		var circle_data = {
			"type": "circle",
			"center": center,
			"radius": radius,
			"color": color,
			"duration": duration,
			"time": Time.get_ticks_msec() / 1000.0
		}
		_debug_draw_node.set_meta("draw_commands", _get_draw_commands() + [circle_data])

## 绘制调试矩形
## @param rect: Rect2 - 矩形
## @param color: Color - 颜色
## @param filled: bool - 是否填充
## @param duration: float - 持续时间
static func draw_rect(rect: Rect2, color: Color = Color.WHITE, filled: bool = false, duration: float = 0.0) -> void:
	if not OS.is_debug_build():
		return
	
	_ensure_debug_draw_node()
	
	if _debug_draw_node:
		var rect_data = {
			"type": "rect",
			"rect": rect,
			"color": color,
			"filled": filled,
			"duration": duration,
			"time": Time.get_ticks_msec() / 1000.0
		}
		_debug_draw_node.set_meta("draw_commands", _get_draw_commands() + [rect_data])

## 记录性能数据
## @param label: String - 数据标签
## @param value: Variant - 数据值
static func log_performance(label: String, value: Variant) -> void:
	if label.is_empty():
		return
	
	_performance_logs[label] = {
		"value": value,
		"timestamp": Time.get_ticks_msec() / 1000.0
	}

## 开始性能分析
## @param label: String - 分析器标签
static func start_profiler(label: String) -> void:
	if label.is_empty():
		return
	
	_profilers[label] = Time.get_ticks_usec()

## 停止性能分析并返回耗时
## @param label: String - 分析器标签
## @return float - 耗时(秒)
static func stop_profiler(label: String) -> float:
	if label.is_empty() or not _profilers.has(label):
		return 0.0
	
	var start_time = _profilers[label]
	var elapsed = (Time.get_ticks_usec() - start_time) / 1000000.0
	_profilers.erase(label)
	
	return elapsed

## 获取内存使用情况
## @return Dictionary - 内存信息{static, dynamic, max}
static func get_memory_usage() -> Dictionary:
	return {
		"static": OS.get_static_memory_usage(),
		"dynamic": OS.get_static_memory_usage(),
		"max": OS.get_static_memory_peak_usage()
	}

## 切换调试HUD
static func toggle_debug_hud() -> void:
	if not OS.is_debug_build():
		return
	
	if _debug_hud == null:
		_create_debug_hud()
	
	if _debug_hud:
		_debug_hud.visible = not _debug_hud.visible

## 创建调试HUD
static func _create_debug_hud() -> void:
	_debug_hud = Control.new()
	_debug_hud.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	
	var panel = Panel.new()
	panel.custom_minimum_size = Vector2(200, 100)
	_debug_hud.add_child(panel)
	
	var scene_tree = Engine.get_main_loop() as SceneTree
	if scene_tree and scene_tree.root:
		scene_tree.root.add_child(_debug_hud)
		_debug_hud.process_mode = Node.PROCESS_MODE_ALWAYS

## 确保调试绘制节点存在
static func _ensure_debug_draw_node() -> void:
	if _debug_draw_node != null:
		return
	
	_debug_draw_node = Node2D.new()
	_debug_draw_node.name = "DebugDrawNode"
	_debug_draw_node.z_index = 100
	
	var scene_tree = Engine.get_main_loop() as SceneTree
	if scene_tree and scene_tree.root:
		scene_tree.root.add_child(_debug_draw_node)
		_debug_draw_node.process_mode = Node.PROCESS_MODE_ALWAYS
		_debug_draw_node.set_meta("draw_commands", [])

## 获取绘制命令列表
static func _get_draw_commands() -> Array:
	if _debug_draw_node and _debug_draw_node.has_meta("draw_commands"):
		return _debug_draw_node.get_meta("draw_commands")
	return []

## 清理过期的绘制命令
static func _cleanup_draw_commands() -> void:
	if not _debug_draw_node:
		return
	
	var commands = _get_draw_commands()
	var current_time = Time.get_ticks_msec() / 1000.0
	var filtered_commands = []
	
	for cmd in commands:
		if cmd.duration < 0:  # 永久绘制
			filtered_commands.append(cmd)
		elif cmd.duration == 0:  # 单帧绘制
			if current_time - cmd.time < 0.1:
				filtered_commands.append(cmd)
		else:  # 限时绘制
			if current_time - cmd.time < cmd.duration:
				filtered_commands.append(cmd)
	
	_debug_draw_node.set_meta("draw_commands", filtered_commands)
