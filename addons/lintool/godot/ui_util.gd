extends RefCounted

## UI工具类
## 提供UI布局、动画、状态管理等常用功能
## 所有方法均为静态方法,无需实例化

## 导航模式常量
enum {
	NAV_HORIZONTAL = 0,  ## 水平导航
	NAV_VERTICAL = 1,    ## 垂直导航
	NAV_GRID = 2         ## 网格导航
}

## 网格布局
## @param container: Control - 容器节点
## @param children: Array - 子节点数组
## @param columns: int - 列数
## @param spacing: Vector2 - 间距
static func layout_grid(container: Control, children: Array, columns: int, spacing: Vector2) -> void:
	if container == null or children.is_empty():
		return
	
	if columns < 1:
		columns = 1
	
	var x = 0
	var y = 0
	var row_height = 0
	
	for i in range(children.size()):
		var child = children[i]
		if not child is Control:
			continue
		
		child.position = Vector2(x, y)
		
		row_height = max(row_height, child.size.y)
		x += child.size.x + spacing.x
		
		if (i + 1) % columns == 0:
			x = 0
			y += row_height + spacing.y
			row_height = 0

## 圆形布局
## @param container: Control - 容器节点
## @param children: Array - 子节点数组
## @param radius: float - 半径
## @param start_angle: float - 起始角度(度)
static func layout_circle(container: Control, children: Array, radius: float, start_angle: float = 0.0) -> void:
	if container == null or children.is_empty():
		return
	
	if radius <= 0:
		return
	
	var count = children.size()
	var angle_step = 360.0 / count
	var center = container.size / 2
	
	for i in range(count):
		var child = children[i]
		if not child is Control:
			continue
		
		var angle = deg_to_rad(start_angle + i * angle_step)
		var offset = Vector2(cos(angle), sin(angle)) * radius
		child.position = center + offset - child.size / 2

## 弹出动画
## @param control: Control - 控件节点
## @param duration: float - 动画时长
## @param ease: int - 缓动类型
## @return Tween - 补间动画对象
static func animate_popup(control: Control, duration: float = 0.3, ease: int = Tween.EASE_OUT) -> Tween:
	if control == null:
		return null
	
	if duration < 0:
		duration = 0.3
	
	var original_scale = control.scale
	control.scale = Vector2.ZERO
	
	var tween = control.create_tween()
	tween.set_ease(ease)
	tween.set_trans(Tween.TRANS_BACK)
	tween.tween_property(control, "scale", original_scale, duration)
	
	return tween

## 滑入动画
## @param control: Control - 控件节点
## @param direction: Vector2 - 滑入方向
## @param duration: float - 动画时长
## @return Tween - 补间动画对象
static func animate_slide_in(control: Control, direction: Vector2, duration: float = 0.5) -> Tween:
	if control == null:
		return null
	
	if duration < 0:
		duration = 0.5
	
	var viewport_size = control.get_viewport_rect().size
	var original_pos = control.position
	var offset = direction.normalized() * viewport_size.length()
	
	control.position = original_pos + offset
	
	var tween = control.create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(control, "position", original_pos, duration)
	
	return tween

## 递归设置启用状态
## @param control: Control - 控件节点
## @param enabled: bool - 是否启用
static func set_enabled_recursive(control: Control, enabled: bool) -> void:
	if control == null:
		return
	
	control.set_process_input(enabled)
	control.set_process(enabled)
	
	if control is Button or control is LineEdit or control is TextEdit:
		control.disabled = not enabled
	
	for child in control.get_children():
		if child is Control:
			set_enabled_recursive(child, enabled)

## 焦点第一个可聚焦控件
## @param container: Control - 容器节点
static func focus_first(container: Control) -> void:
	if container == null:
		return
	
	for child in container.get_children():
		if child is Control and child.focus_mode != Control.FOCUS_NONE:
			child.grab_focus()
			return
		
		if child is Control and child.get_child_count() > 0:
			focus_first(child)

## 设置导航链
## @param controls: Array - 控件数组
## @param mode: int - 导航模式
static func setup_navigation(controls: Array, mode: int = NAV_VERTICAL) -> void:
	if controls.is_empty():
		return
	
	for i in range(controls.size()):
		var current = controls[i]
		if not current is Control:
			continue
		
		match mode:
			NAV_HORIZONTAL:
				if i > 0:
					current.focus_neighbor_left = controls[i - 1].get_path()
				if i < controls.size() - 1:
					current.focus_neighbor_right = controls[i + 1].get_path()
			
			NAV_VERTICAL:
				if i > 0:
					current.focus_neighbor_top = controls[i - 1].get_path()
				if i < controls.size() - 1:
					current.focus_neighbor_bottom = controls[i + 1].get_path()

## 缩放适配
## @param control: Control - 控件节点
## @param target_size: Vector2 - 目标尺寸
## @param keep_aspect: bool - 保持宽高比
static func scale_to_fit(control: Control, target_size: Vector2, keep_aspect: bool = true) -> void:
	if control == null:
		return
	
	if target_size.x <= 0 or target_size.y <= 0:
		return
	
	var current_size = control.size
	if current_size.x == 0 or current_size.y == 0:
		return
	
	if keep_aspect:
		var scale_x = target_size.x / current_size.x
		var scale_y = target_size.y / current_size.y
		var scale = min(scale_x, scale_y)
		control.scale = Vector2(scale, scale)
	else:
		control.scale = target_size / current_size
