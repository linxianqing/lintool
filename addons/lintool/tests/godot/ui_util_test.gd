extends GdUnitTestSuite

# UIUtil 工具类测试套件
# 测试覆盖: UI布局、动画、导航等功能

const UIUtil = preload("res://addons/lintool/godot/ui_util.gd")

var container: Control
var children: Array

func before_test():
	container = Control.new()
	add_child(container)
	container.size = Vector2(800, 600)
	
	children = []
	for i in range(5):
		var child = Control.new()
		child.size = Vector2(50, 50)
		children.append(child)
		container.add_child(child)

func after_test():
	if container:
		container.queue_free()

# === 测试: layout_grid ===

func test_layout_grid_basic():
	UIUtil.layout_grid(container, children, 3, Vector2(10, 10))
	# 第一个元素应该在原点
	assert_vector(children[0].position).is_equal(Vector2(0, 0))

func test_layout_grid_null_container():
	UIUtil.layout_grid(null, children, 3, Vector2(10, 10))
	# 不应崩溃

func test_layout_grid_empty_children():
	UIUtil.layout_grid(container, [], 3, Vector2(10, 10))
	# 不应崩溃

func test_layout_grid_zero_columns():
	UIUtil.layout_grid(container, children, 0, Vector2(10, 10))
	# 应使用默认值1

func test_layout_grid_negative_columns():
	UIUtil.layout_grid(container, children, -5, Vector2(10, 10))
	# 应使用默认值1

# === 测试: layout_circle ===

func test_layout_circle_basic():
	UIUtil.layout_circle(container, children, 100.0, 0.0)
	# 子元素应该分布在圆形上
	assert_vector(children[0].position).is_not_equal(Vector2.ZERO)

func test_layout_circle_null_container():
	UIUtil.layout_circle(null, children, 100.0, 0.0)
	# 不应崩溃

func test_layout_circle_zero_radius():
	UIUtil.layout_circle(container, children, 0.0, 0.0)
	# 无效半径,不应执行布局

func test_layout_circle_negative_radius():
	UIUtil.layout_circle(container, children, -100.0, 0.0)
	# 无效半径,不应执行布局

# === 测试: animate_popup ===

func test_animate_popup_basic():
	var control = Control.new()
	container.add_child(control)
	
	var tween = UIUtil.animate_popup(control, 0.3, Tween.EASE_OUT)
	assert_object(tween).is_not_null()
	
	control.queue_free()

func test_animate_popup_null_control():
	var tween = UIUtil.animate_popup(null, 0.3, Tween.EASE_OUT)
	assert_object(tween).is_null()

func test_animate_popup_negative_duration():
	var control = Control.new()
	container.add_child(control)
	
	var tween = UIUtil.animate_popup(control, -0.5, Tween.EASE_OUT)
	assert_object(tween).is_not_null()
	
	control.queue_free()

# === 测试: animate_slide_in ===

func test_animate_slide_in_basic():
	var control = Control.new()
	container.add_child(control)
	
	var tween = UIUtil.animate_slide_in(control, Vector2.RIGHT, 0.5)
	assert_object(tween).is_not_null()
	
	control.queue_free()

func test_animate_slide_in_null_control():
	var tween = UIUtil.animate_slide_in(null, Vector2.RIGHT, 0.5)
	assert_object(tween).is_null()

# === 测试: set_enabled_recursive ===

func test_set_enabled_recursive_disable():
	UIUtil.set_enabled_recursive(container, false)
	assert_bool(container.is_processing_input()).is_false()

func test_set_enabled_recursive_enable():
	UIUtil.set_enabled_recursive(container, true)
	assert_bool(container.is_processing_input()).is_true()

func test_set_enabled_recursive_null_control():
	UIUtil.set_enabled_recursive(null, true)
	# 不应崩溃

# === 测试: focus_first ===

func test_focus_first_basic():
	var button = Button.new()
	container.add_child(button)
	
	UIUtil.focus_first(container)
	# Button应该获得焦点
	
	button.queue_free()

func test_focus_first_null_container():
	UIUtil.focus_first(null)
	# 不应崩溃

func test_focus_first_no_focusable():
	var panel = Panel.new()
	container.add_child(panel)
	
	UIUtil.focus_first(container)
	# 不应崩溃
	
	panel.queue_free()

# === 测试: setup_navigation ===

func test_setup_navigation_vertical():
	var buttons = []
	for i in range(3):
		var btn = Button.new()
		container.add_child(btn)
		buttons.append(btn)
	
	UIUtil.setup_navigation(buttons, UIUtil.NAV_VERTICAL)
	# 导航应该设置完成
	
	for btn in buttons:
		btn.queue_free()

func test_setup_navigation_horizontal():
	var buttons = []
	for i in range(3):
		var btn = Button.new()
		container.add_child(btn)
		buttons.append(btn)
	
	UIUtil.setup_navigation(buttons, UIUtil.NAV_HORIZONTAL)
	
	for btn in buttons:
		btn.queue_free()

func test_setup_navigation_empty_array():
	UIUtil.setup_navigation([], UIUtil.NAV_VERTICAL)
	# 不应崩溃

# === 测试: scale_to_fit ===

func test_scale_to_fit_keep_aspect():
	var control = Control.new()
	control.size = Vector2(100, 100)
	container.add_child(control)
	
	UIUtil.scale_to_fit(control, Vector2(200, 200), true)
	assert_vector(control.scale).is_equal(Vector2(2, 2))
	
	control.queue_free()

func test_scale_to_fit_no_aspect():
	var control = Control.new()
	control.size = Vector2(100, 100)
	container.add_child(control)
	
	UIUtil.scale_to_fit(control, Vector2(200, 100), false)
	assert_vector(control.scale).is_equal(Vector2(2, 1))
	
	control.queue_free()

func test_scale_to_fit_null_control():
	UIUtil.scale_to_fit(null, Vector2(200, 200), true)
	# 不应崩溃

func test_scale_to_fit_invalid_target():
	var control = Control.new()
	control.size = Vector2(100, 100)
	container.add_child(control)
	
	UIUtil.scale_to_fit(control, Vector2(-100, 200), true)
	# 无效目标,不应修改scale
	
	control.queue_free()
