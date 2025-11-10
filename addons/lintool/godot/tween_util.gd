extends RefCounted

## 补间动画工具类
## 提供Tween创建、配置、常用动画效果等功能
## 所有方法均为静态方法,无需实例化

## 创建Tween
## @param node: Node - 拥有Tween的节点
## @return Tween - 创建的Tween对象或null
static func create_tween(node: Node) -> Tween:
	if node == null or not is_instance_valid(node):
		push_error("Node is null or invalid")
		return null
	
	return node.create_tween()

## 创建并配置Tween
## @param node: Node - 拥有Tween的节点
## @param parallel: bool - 是否并行执行
## @param loops: int - 循环次数（0表示无限）
## @param speed_scale: float - 速度缩放
## @return Tween - 配置好的Tween对象
static func create_configured_tween(node: Node, parallel: bool = false, loops: int = 1, speed_scale: float = 1.0) -> Tween:
	var tween = create_tween(node)
	if tween == null:
		return null
	
	if parallel:
		tween.set_parallel(true)
	
	if loops != 1:
		tween.set_loops(loops)
	
	if speed_scale != 1.0:
		tween.set_speed_scale(speed_scale)
	
	return tween

## 移动节点（位置插值）
## @param node: Node - 目标节点
## @param target_position: Variant - 目标位置（Vector2或Vector3）
## @param duration: float - 持续时间（秒）
## @param trans_type: int - 过渡类型
## @param ease_type: int - 缓动类型
## @return Tween - Tween对象
static func move_to(node: Node, target_position: Variant, duration: float, trans_type: int = Tween.TRANS_LINEAR, ease_type: int = Tween.EASE_IN_OUT) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	var property = "position"
	if node is Node3D:
		property = "position"
	elif node is Control or node is Node2D:
		property = "position"
	
	tween.tween_property(node, property, target_position, duration).set_trans(trans_type).set_ease(ease_type)
	return tween

## 缩放节点
## @param node: Node - 目标节点
## @param target_scale: Variant - 目标缩放（Vector2或Vector3）
## @param duration: float - 持续时间（秒）
## @param trans_type: int - 过渡类型
## @param ease_type: int - 缓动类型
## @return Tween - Tween对象
static func scale_to(node: Node, target_scale: Variant, duration: float, trans_type: int = Tween.TRANS_LINEAR, ease_type: int = Tween.EASE_IN_OUT) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	tween.tween_property(node, "scale", target_scale, duration).set_trans(trans_type).set_ease(ease_type)
	return tween

## 旋转节点
## @param node: Node - 目标节点
## @param target_rotation: float - 目标旋转（弧度）
## @param duration: float - 持续时间（秒）
## @param trans_type: int - 过渡类型
## @param ease_type: int - 缓动类型
## @return Tween - Tween对象
static func rotate_to(node: Node, target_rotation: float, duration: float, trans_type: int = Tween.TRANS_LINEAR, ease_type: int = Tween.EASE_IN_OUT) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	var property = "rotation"
	if node is Node3D:
		property = "rotation"
	elif node is Node2D:
		property = "rotation"
	
	tween.tween_property(node, property, target_rotation, duration).set_trans(trans_type).set_ease(ease_type)
	return tween

## 淡入节点
## @param node: CanvasItem - 目标节点
## @param duration: float - 持续时间（秒）
## @param trans_type: int - 过渡类型
## @param ease_type: int - 缓动类型
## @return Tween - Tween对象
static func fade_in(node: CanvasItem, duration: float, trans_type: int = Tween.TRANS_LINEAR, ease_type: int = Tween.EASE_IN_OUT) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	node.modulate.a = 0.0
	tween.tween_property(node, "modulate:a", 1.0, duration).set_trans(trans_type).set_ease(ease_type)
	return tween

## 淡出节点
## @param node: CanvasItem - 目标节点
## @param duration: float - 持续时间（秒）
## @param trans_type: int - 过渡类型
## @param ease_type: int - 缓动类型
## @return Tween - Tween对象
static func fade_out(node: CanvasItem, duration: float, trans_type: int = Tween.TRANS_LINEAR, ease_type: int = Tween.EASE_IN_OUT) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	tween.tween_property(node, "modulate:a", 0.0, duration).set_trans(trans_type).set_ease(ease_type)
	return tween

## 颜色渐变
## @param node: CanvasItem - 目标节点
## @param target_color: Color - 目标颜色
## @param duration: float - 持续时间（秒）
## @param trans_type: int - 过渡类型
## @param ease_type: int - 缓动类型
## @return Tween - Tween对象
static func color_to(node: CanvasItem, target_color: Color, duration: float, trans_type: int = Tween.TRANS_LINEAR, ease_type: int = Tween.EASE_IN_OUT) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	tween.tween_property(node, "modulate", target_color, duration).set_trans(trans_type).set_ease(ease_type)
	return tween

## 数值插值
## @param obj: Object - 目标对象
## @param property: String - 属性名
## @param target_value: Variant - 目标值
## @param duration: float - 持续时间（秒）
## @param trans_type: int - 过渡类型
## @param ease_type: int - 缓动类型
## @return Tween - Tween对象
static func tween_property(obj: Object, property: String, target_value: Variant, duration: float, trans_type: int = Tween.TRANS_LINEAR, ease_type: int = Tween.EASE_IN_OUT) -> Tween:
	if obj == null or not is_instance_valid(obj):
		return null
	
	if not (obj is Node):
		push_error("Object must be a Node to create tween")
		return null
	
	var tween = create_tween(obj as Node)
	if tween == null:
		return null
	
	tween.tween_property(obj, property, target_value, duration).set_trans(trans_type).set_ease(ease_type)
	return tween

## 延迟执行
## @param node: Node - 节点
## @param delay: float - 延迟时间（秒）
## @param callback: Callable - 回调函数
## @return Tween - Tween对象
static func delay_call(node: Node, delay: float, callback: Callable) -> Tween:
	if node == null or not callback.is_valid():
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	tween.tween_interval(delay)
	tween.tween_callback(callback)
	return tween

## 循环执行
## @param node: Node - 节点
## @param callback: Callable - 回调函数
## @param interval: float - 间隔时间（秒）
## @param loops: int - 循环次数（0表示无限）
## @return Tween - Tween对象
static func repeat_call(node: Node, callback: Callable, interval: float, loops: int = 0) -> Tween:
	if node == null or not callback.is_valid():
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	tween.set_loops(loops)
	tween.tween_interval(interval)
	tween.tween_callback(callback)
	return tween

## 震动效果
## @param node: Node - 目标节点
## @param strength: float - 震动强度
## @param duration: float - 持续时间（秒）
## @param frequency: int - 震动次数
## @return Tween - Tween对象
static func shake(node: Node, strength: float, duration: float, frequency: int = 10) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	var original_pos = Vector2.ZERO
	if node is Node2D:
		original_pos = node.position
	elif node is Control:
		original_pos = node.position
	
	var interval = duration / float(frequency)
	
	for i in range(frequency):
		var random_offset = Vector2(randf_range(-strength, strength), randf_range(-strength, strength))
		tween.tween_property(node, "position", original_pos + random_offset, interval)
	
	tween.tween_property(node, "position", original_pos, interval)
	return tween

## 弹跳效果
## @param node: Node - 目标节点
## @param target_position: Variant - 目标位置
## @param duration: float - 持续时间（秒）
## @param bounces: int - 弹跳次数
## @return Tween - Tween对象
static func bounce_to(node: Node, target_position: Variant, duration: float, bounces: int = 3) -> Tween:
	if node == null:
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	var property = "position"
	tween.tween_property(node, property, target_position, duration).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	return tween

## 停止节点的所有Tween
## @param node: Node - 目标节点
static func kill_all_tweens(node: Node) -> void:
	if node == null or not is_instance_valid(node):
		return
	
	# Godot 4.x中没有直接的方法停止所有tween
	# 需要手动跟踪和停止

## 创建序列Tween（多个动作按顺序执行）
## @param node: Node - 节点
## @param actions: Array - 动作数组[{property, value, duration, trans, ease}]
## @return Tween - Tween对象
static func create_sequence(node: Node, actions: Array) -> Tween:
	if node == null or actions.is_empty():
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	for action in actions:
		if not action is Dictionary:
			continue
		
		var property = action.get("property", "")
		var value = action.get("value", null)
		var duration = action.get("duration", 1.0)
		var trans = action.get("trans", Tween.TRANS_LINEAR)
		var ease = action.get("ease", Tween.EASE_IN_OUT)
		
		if property.is_empty() or value == null:
			continue
		
		tween.tween_property(node, property, value, duration).set_trans(trans).set_ease(ease)
	
	return tween

## 创建并行Tween（多个动作同时执行）
## @param node: Node - 节点
## @param actions: Array - 动作数组[{property, value, duration, trans, ease}]
## @return Tween - Tween对象
static func create_parallel(node: Node, actions: Array) -> Tween:
	if node == null or actions.is_empty():
		return null
	
	var tween = create_tween(node)
	if tween == null:
		return null
	
	tween.set_parallel(true)
	
	for action in actions:
		if not action is Dictionary:
			continue
		
		var property = action.get("property", "")
		var value = action.get("value", null)
		var duration = action.get("duration", 1.0)
		var trans = action.get("trans", Tween.TRANS_LINEAR)
		var ease = action.get("ease", Tween.EASE_IN_OUT)
		
		if property.is_empty() or value == null:
			continue
		
		tween.tween_property(node, property, value, duration).set_trans(trans).set_ease(ease)
	
	return tween
