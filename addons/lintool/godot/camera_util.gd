extends RefCounted

## 相机工具类
## 提供相机控制的常用功能,包括平滑跟随、震动效果、边界限制等
## 所有方法均为静态方法,无需实例化

## 2D相机平滑跟随
## @param camera: Camera2D - 相机节点
## @param target: Node2D - 跟随目标
## @param speed: float - 跟随速度(越大越快)
## @param delta: float - 帧间隔时间
static func smooth_follow_2d(camera: Camera2D, target: Node2D, speed: float, delta: float) -> void:
	if camera == null or target == null:
		return
	
	if speed <= 0:
		speed = 5.0
	
	camera.global_position = camera.global_position.lerp(target.global_position, speed * delta)

## 3D相机平滑跟随
## @param camera: Camera3D - 相机节点
## @param target: Node3D - 跟随目标
## @param speed: float - 跟随速度
## @param delta: float - 帧间隔时间
static func smooth_follow_3d(camera: Camera3D, target: Node3D, speed: float, delta: float) -> void:
	if camera == null or target == null:
		return
	
	if speed <= 0:
		speed = 5.0
	
	camera.global_position = camera.global_position.lerp(target.global_position, speed * delta)

## 2D相机震动效果
## @param camera: Camera2D - 相机节点
## @param intensity: float - 震动强度
## @param duration: float - 震动时长(秒)
## @param frequency: int - 震动频率
## @return Tween - 补间动画对象
static func shake_2d(camera: Camera2D, intensity: float, duration: float, frequency: int = 15) -> Tween:
	if camera == null:
		return null
	
	if intensity < 0:
		intensity = 10.0
	if duration < 0:
		duration = 0.3
	if frequency < 1:
		frequency = 15
	
	var original_offset = camera.offset
	var tween = camera.create_tween()
	
	var shake_time = 0.0
	var shake_interval = 1.0 / float(frequency)
	
	while shake_time < duration:
		var random_offset = Vector2(
			randf_range(-intensity, intensity),
			randf_range(-intensity, intensity)
		)
		tween.tween_property(camera, "offset", random_offset, shake_interval)
		shake_time += shake_interval
	
	tween.tween_property(camera, "offset", original_offset, shake_interval)
	return tween

## 3D相机震动效果
## @param camera: Camera3D - 相机节点
## @param intensity: float - 震动强度
## @param duration: float - 震动时长(秒)
## @param frequency: int - 震动频率
## @return Tween - 补间动画对象
static func shake_3d(camera: Camera3D, intensity: float, duration: float, frequency: int = 15) -> Tween:
	if camera == null:
		return null
	
	if intensity < 0:
		intensity = 10.0
	if duration < 0:
		duration = 0.3
	if frequency < 1:
		frequency = 15
	
	var original_position = camera.position
	var tween = camera.create_tween()
	
	var shake_time = 0.0
	var shake_interval = 1.0 / float(frequency)
	
	while shake_time < duration:
		var random_offset = Vector3(
			randf_range(-intensity, intensity),
			randf_range(-intensity, intensity),
			randf_range(-intensity, intensity)
		)
		tween.tween_property(camera, "position", original_position + random_offset, shake_interval)
		shake_time += shake_interval
	
	tween.tween_property(camera, "position", original_position, shake_interval)
	return tween

## 设置2D相机边界
## @param camera: Camera2D - 相机节点
## @param rect: Rect2 - 边界矩形
static func set_bounds_2d(camera: Camera2D, rect: Rect2) -> void:
	if camera == null:
		return
	
	if rect.size.x <= 0 or rect.size.y <= 0:
		return
	
	camera.limit_left = int(rect.position.x)
	camera.limit_top = int(rect.position.y)
	camera.limit_right = int(rect.position.x + rect.size.x)
	camera.limit_bottom = int(rect.position.y + rect.size.y)

## 屏幕坐标转世界坐标
## @param camera: Camera2D - 相机节点
## @param screen_pos: Vector2 - 屏幕坐标
## @return Vector2 - 世界坐标
static func screen_to_world_2d(camera: Camera2D, screen_pos: Vector2) -> Vector2:
	if camera == null:
		return Vector2.ZERO
	
	return camera.get_screen_center_position() + (screen_pos - camera.get_viewport_rect().size / 2) / camera.zoom

## 世界坐标转屏幕坐标
## @param camera: Camera2D - 相机节点
## @param world_pos: Vector2 - 世界坐标
## @return Vector2 - 屏幕坐标
static func world_to_screen_2d(camera: Camera2D, world_pos: Vector2) -> Vector2:
	if camera == null:
		return Vector2.ZERO
	
	return (world_pos - camera.get_screen_center_position()) * camera.zoom + camera.get_viewport_rect().size / 2

## 检查位置是否在视野内
## @param camera: Camera2D - 相机节点
## @param position: Vector2 - 世界位置
## @param margin: float - 边距(像素)
## @return bool - 是否在视野内
static func is_in_view_2d(camera: Camera2D, position: Vector2, margin: float = 0.0) -> bool:
	if camera == null:
		return false
	
	var viewport_size = camera.get_viewport_rect().size
	var camera_center = camera.get_screen_center_position()
	var half_size = viewport_size / (2 * camera.zoom)
	
	var min_pos = camera_center - half_size - Vector2(margin, margin)
	var max_pos = camera_center + half_size + Vector2(margin, margin)
	
	return position.x >= min_pos.x and position.x <= max_pos.x and \
		   position.y >= min_pos.y and position.y <= max_pos.y
