extends RefCounted

## 输入工具类
## 提供输入检测、按键判断、鼠标操作、手柄支持等常用功能
## 所有方法均为静态方法,无需实例化

## 检查动作是否被按下
## @param action: String - 动作名称
## @return bool - 是否被按下
static func is_action_pressed(action: String) -> bool:
	if action.is_empty():
		return false
	
	return Input.is_action_pressed(action)

## 检查动作是否刚刚按下
## @param action: String - 动作名称
## @param exact_match: bool - 是否精确匹配
## @return bool - 是否刚刚按下
static func is_action_just_pressed(action: String, exact_match: bool = false) -> bool:
	if action.is_empty():
		return false
	
	return Input.is_action_just_pressed(action, exact_match)

## 检查动作是否刚刚释放
## @param action: String - 动作名称
## @return bool - 是否刚刚释放
static func is_action_just_released(action: String) -> bool:
	if action.is_empty():
		return false
	
	return Input.is_action_just_released(action)

## 获取动作的强度（0.0-1.0）
## @param action: String - 动作名称
## @return float - 动作强度
static func get_action_strength(action: String) -> float:
	if action.is_empty():
		return 0.0
	
	return Input.get_action_strength(action)

## 获取动作的原始强度（未应用死区）
## @param action: String - 动作名称
## @return float - 原始强度
static func get_action_raw_strength(action: String) -> float:
	if action.is_empty():
		return 0.0
	
	return Input.get_action_raw_strength(action)

## 检查按键是否被按下
## @param keycode: int - 按键代码
## @return bool - 是否被按下
static func is_key_pressed(keycode: int) -> bool:
	return Input.is_key_pressed(keycode)

## 检查物理按键是否被按下
## @param keycode: int - 物理按键代码
## @return bool - 是否被按下
static func is_physical_key_pressed(keycode: int) -> bool:
	return Input.is_physical_key_pressed(keycode)

## 检查鼠标按钮是否被按下
## @param button: int - 鼠标按钮代码
## @return bool - 是否被按下
static func is_mouse_button_pressed(button: int) -> bool:
	return Input.is_mouse_button_pressed(button)

## 获取鼠标位置
## @return Vector2 - 鼠标位置
static func get_mouse_position() -> Vector2:
	return get_viewport().get_mouse_position() if get_viewport() else Vector2.ZERO

## 获取全局鼠标位置
## @return Vector2 - 全局鼠标位置
static func get_global_mouse_position() -> Vector2:
	return get_viewport().get_screen_transform().inverse() * get_mouse_position() if get_viewport() else Vector2.ZERO

## 获取鼠标移动向量
## @return Vector2 - 鼠标移动向量
static func get_mouse_velocity() -> Vector2:
	return Input.get_last_mouse_velocity()

## 设置鼠标模式
## @param mode: int - 鼠标模式
static func set_mouse_mode(mode: int) -> void:
	Input.mouse_mode = mode

## 获取鼠标模式
## @return int - 鼠标模式
static func get_mouse_mode() -> int:
	return Input.mouse_mode

## 隐藏鼠标光标
static func hide_mouse() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

## 显示鼠标光标
static func show_mouse() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

## 捕获鼠标（锁定到窗口中心）
static func capture_mouse() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

## 限制鼠标（限制在窗口内）
static func confine_mouse() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED

## 获取重力向量（移动设备）
## @return Vector3 - 重力向量
static func get_gravity() -> Vector3:
	return Input.get_gravity()

## 获取加速度计向量（移动设备）
## @return Vector3 - 加速度计向量
static func get_accelerometer() -> Vector3:
	return Input.get_accelerometer()

## 获取磁力计向量（移动设备）
## @return Vector3 - 磁力计向量
static func get_magnetometer() -> Vector3:
	return Input.get_magnetometer()

## 获取陀螺仪向量（移动设备）
## @return Vector3 - 陀螺仪向量
static func get_gyroscope() -> Vector3:
	return Input.get_gyroscope()

## 获取轴向输入值（组合正负动作）
## @param negative_action: String - 负向动作
## @param positive_action: String - 正向动作
## @return float - 轴向值（-1.0到1.0）
static func get_axis(negative_action: String, positive_action: String) -> float:
	if negative_action.is_empty() or positive_action.is_empty():
		return 0.0
	
	return Input.get_axis(negative_action, positive_action)

## 获取向量输入（组合四个方向动作）
## @param negative_x: String - X负向动作
## @param positive_x: String - X正向动作
## @param negative_y: String - Y负向动作
## @param positive_y: String - Y正向动作
## @return Vector2 - 输入向量
static func get_vector(negative_x: String, positive_x: String, negative_y: String, positive_y: String) -> Vector2:
	if negative_x.is_empty() or positive_x.is_empty() or negative_y.is_empty() or positive_y.is_empty():
		return Vector2.ZERO
	
	return Input.get_vector(negative_x, positive_x, negative_y, positive_y)

## 震动手柄
## @param weak_magnitude: float - 弱马达强度（0.0-1.0）
## @param strong_magnitude: float - 强马达强度（0.0-1.0）
## @param duration: float - 持续时间（秒）
## @param device: int - 设备ID（-1表示所有设备）
static func vibrate_controller(weak_magnitude: float, strong_magnitude: float, duration: float, device: int = 0) -> void:
	Input.start_joy_vibration(device, weak_magnitude, strong_magnitude, duration)

## 停止手柄震动
## @param device: int - 设备ID（-1表示所有设备）
static func stop_vibration(device: int = 0) -> void:
	Input.stop_joy_vibration(device)

## 获取连接的手柄列表
## @return Array[int] - 手柄设备ID数组
static func get_connected_joypads() -> Array[int]:
	var result: Array[int] = []
	var joypads = Input.get_connected_joypads()
	result.assign(joypads)
	return result

## 获取手柄名称
## @param device: int - 设备ID
## @return String - 手柄名称
static func get_joypad_name(device: int) -> String:
	return Input.get_joy_name(device)

## 获取手柄GUID
## @param device: int - 设备ID
## @return String - 手柄GUID
static func get_joypad_guid(device: int) -> String:
	return Input.get_joy_guid(device)

## 检查手柄按钮是否按下
## @param device: int - 设备ID
## @param button: int - 按钮索引
## @return bool - 是否按下
static func is_joy_button_pressed(device: int, button: int) -> bool:
	return Input.is_joy_button_pressed(device, button)

## 获取手柄轴值
## @param device: int - 设备ID
## @param axis: int - 轴索引
## @return float - 轴值（-1.0到1.0）
static func get_joy_axis(device: int, axis: int) -> float:
	return Input.get_joy_axis(device, axis)

## 解析字符串为按键
## @param text: String - 按键文本
## @return int - 按键代码
static func key_from_string(text: String) -> int:
	if text.is_empty():
		return 0
	
	return OS.find_keycode_from_string(text)

## 获取按键字符串表示
## @param keycode: int - 按键代码
## @return String - 按键字符串
static func key_to_string(keycode: int) -> String:
	return OS.get_keycode_string(keycode)

## 刷新输入事件（处理累积的输入）
static func flush_buffered_events() -> void:
	Input.flush_buffered_events()

## 设置默认光标形状
## @param shape: int - 光标形状
static func set_default_cursor_shape(shape: int) -> void:
	Input.set_default_cursor_shape(shape)

## 设置自定义鼠标光标
## @param image: Resource - 光标图像
## @param hotspot: Vector2 - 热点位置
static func set_custom_mouse_cursor(image: Resource, hotspot: Vector2 = Vector2.ZERO) -> void:
	Input.set_custom_mouse_cursor(image, Input.CURSOR_ARROW, hotspot)

## 获取当前光标形状
## @return int - 光标形状
static func get_current_cursor_shape() -> int:
	return Input.get_current_cursor_shape()

## 应用死区到值
## @param value: float - 原始值
## @param deadzone: float - 死区大小（0.0-1.0）
## @return float - 应用死区后的值
static func apply_deadzone(value: float, deadzone: float) -> float:
	if abs(value) < deadzone:
		return 0.0
	
	# 重新映射值，使其在死区外平滑过渡
	var sign = sign(value)
	return sign * ((abs(value) - deadzone) / (1.0 - deadzone))

## 辅助方法：获取viewport
static func get_viewport() -> Viewport:
	var tree = Engine.get_main_loop() as SceneTree
	if tree:
		return tree.root
	return null
