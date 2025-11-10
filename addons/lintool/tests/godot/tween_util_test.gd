extends GdUnitTestSuite

# TweenUtil 工具类测试套件
# 测试覆盖: Tween创建、配置、动画效果等功能

const TweenUtil = preload("res://addons/lintool/godot/tween_util.gd")

var test_node: Node2D
var test_canvas: Control

func before_test():
	test_node = Node2D.new()
	test_canvas = Control.new()

func after_test():
	if is_instance_valid(test_node):
		test_node.free()
	if is_instance_valid(test_canvas):
		test_canvas.free()

# === 测试: create_tween ===

func test_create_tween_creates_tween():
	var tween = TweenUtil.create_tween(test_node)
	assert_object(tween).is_not_null()

func test_create_tween_with_null_returns_null():
	var tween = TweenUtil.create_tween(null)
	assert_object(tween).is_null()

# === 测试: create_configured_tween ===

func test_create_configured_tween_creates_tween():
	var tween = TweenUtil.create_configured_tween(test_node)
	assert_object(tween).is_not_null()

func test_create_configured_tween_with_parallel():
	var tween = TweenUtil.create_configured_tween(test_node, true)
	assert_object(tween).is_not_null()

func test_create_configured_tween_with_loops():
	var tween = TweenUtil.create_configured_tween(test_node, false, 3)
	assert_object(tween).is_not_null()

func test_create_configured_tween_with_speed():
	var tween = TweenUtil.create_configured_tween(test_node, false, 1, 2.0)
	assert_object(tween).is_not_null()

# === 测试: move_to ===

func test_move_to_creates_tween():
	var tween = TweenUtil.move_to(test_node, Vector2(100, 100), 1.0)
	assert_object(tween).is_not_null()

func test_move_to_with_null_returns_null():
	var tween = TweenUtil.move_to(null, Vector2(100, 100), 1.0)
	assert_object(tween).is_null()

# === 测试: scale_to ===

func test_scale_to_creates_tween():
	var tween = TweenUtil.scale_to(test_node, Vector2(2, 2), 1.0)
	assert_object(tween).is_not_null()

func test_scale_to_with_null_returns_null():
	var tween = TweenUtil.scale_to(null, Vector2(2, 2), 1.0)
	assert_object(tween).is_null()

# === 测试: rotate_to ===

func test_rotate_to_creates_tween():
	var tween = TweenUtil.rotate_to(test_node, PI, 1.0)
	assert_object(tween).is_not_null()

func test_rotate_to_with_null_returns_null():
	var tween = TweenUtil.rotate_to(null, PI, 1.0)
	assert_object(tween).is_null()

# === 测试: fade_in ===

func test_fade_in_creates_tween():
	var tween = TweenUtil.fade_in(test_canvas, 1.0)
	assert_object(tween).is_not_null()

func test_fade_in_with_null_returns_null():
	var tween = TweenUtil.fade_in(null, 1.0)
	assert_object(tween).is_null()

# === 测试: fade_out ===

func test_fade_out_creates_tween():
	var tween = TweenUtil.fade_out(test_canvas, 1.0)
	assert_object(tween).is_not_null()

func test_fade_out_with_null_returns_null():
	var tween = TweenUtil.fade_out(null, 1.0)
	assert_object(tween).is_null()

# === 测试: color_to ===

func test_color_to_creates_tween():
	var tween = TweenUtil.color_to(test_canvas, Color.RED, 1.0)
	assert_object(tween).is_not_null()

func test_color_to_with_null_returns_null():
	var tween = TweenUtil.color_to(null, Color.RED, 1.0)
	assert_object(tween).is_null()

# === 测试: tween_property ===

func test_tween_property_creates_tween():
	var tween = TweenUtil.tween_property(test_node, "position", Vector2(100, 100), 1.0)
	assert_object(tween).is_not_null()

func test_tween_property_with_null_returns_null():
	var tween = TweenUtil.tween_property(null, "position", Vector2(100, 100), 1.0)
	assert_object(tween).is_null()

# === 测试: delay_call ===

func test_delay_call_creates_tween():
	var callable = Callable(self, "_test_callback")
	var tween = TweenUtil.delay_call(test_node, 1.0, callable)
	assert_object(tween).is_not_null()

func test_delay_call_with_null_node_returns_null():
	var callable = Callable(self, "_test_callback")
	var tween = TweenUtil.delay_call(null, 1.0, callable)
	assert_object(tween).is_null()

func _test_callback():
	pass

# === 测试: repeat_call ===

func test_repeat_call_creates_tween():
	var callable = Callable(self, "_test_callback")
	var tween = TweenUtil.repeat_call(test_node, callable, 1.0)
	assert_object(tween).is_not_null()

func test_repeat_call_with_null_returns_null():
	var callable = Callable(self, "_test_callback")
	var tween = TweenUtil.repeat_call(null, callable, 1.0)
	assert_object(tween).is_null()

# === 测试: shake ===

func test_shake_creates_tween():
	var tween = TweenUtil.shake(test_node, 10.0, 1.0)
	assert_object(tween).is_not_null()

func test_shake_with_null_returns_null():
	var tween = TweenUtil.shake(null, 10.0, 1.0)
	assert_object(tween).is_null()

# === 测试: bounce_to ===

func test_bounce_to_creates_tween():
	var tween = TweenUtil.bounce_to(test_node, Vector2(100, 100), 1.0)
	assert_object(tween).is_not_null()

func test_bounce_to_with_null_returns_null():
	var tween = TweenUtil.bounce_to(null, Vector2(100, 100), 1.0)
	assert_object(tween).is_null()

# === 测试: kill_all_tweens ===

func test_kill_all_tweens_does_not_crash():
	TweenUtil.kill_all_tweens(test_node)
	# 不崩溃即通过

func test_kill_all_tweens_with_null_does_not_crash():
	TweenUtil.kill_all_tweens(null)
	# 不崩溃即通过

# === 测试: create_sequence ===

func test_create_sequence_creates_tween():
	var actions = [
		{"property": "position", "value": Vector2(100, 100), "duration": 1.0},
		{"property": "scale", "value": Vector2(2, 2), "duration": 0.5}
	]
	var tween = TweenUtil.create_sequence(test_node, actions)
	assert_object(tween).is_not_null()

func test_create_sequence_with_empty_actions_returns_null():
	var tween = TweenUtil.create_sequence(test_node, [])
	assert_object(tween).is_null()

func test_create_sequence_with_null_returns_null():
	var tween = TweenUtil.create_sequence(null, [])
	assert_object(tween).is_null()

# === 测试: create_parallel ===

func test_create_parallel_creates_tween():
	var actions = [
		{"property": "position", "value": Vector2(100, 100), "duration": 1.0},
		{"property": "scale", "value": Vector2(2, 2), "duration": 0.5}
	]
	var tween = TweenUtil.create_parallel(test_node, actions)
	assert_object(tween).is_not_null()

func test_create_parallel_with_empty_actions_returns_null():
	var tween = TweenUtil.create_parallel(test_node, [])
	assert_object(tween).is_null()

func test_create_parallel_with_null_returns_null():
	var tween = TweenUtil.create_parallel(null, [])
	assert_object(tween).is_null()
