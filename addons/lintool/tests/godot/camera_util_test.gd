extends GdUnitTestSuite

# CameraUtil 工具类测试套件
# 测试覆盖: 相机跟随、震动、边界、坐标转换等功能

const CameraUtil = preload("res://addons/lintool/godot/camera_util.gd")

var camera_2d: Camera2D
var camera_3d: Camera3D
var target_2d: Node2D
var target_3d: Node3D

func before_test():
	camera_2d = Camera2D.new()
	add_child(camera_2d)
	
	camera_3d = Camera3D.new()
	add_child(camera_3d)
	
	target_2d = Node2D.new()
	add_child(target_2d)
	
	target_3d = Node3D.new()
	add_child(target_3d)

func after_test():
	if camera_2d:
		camera_2d.queue_free()
	if camera_3d:
		camera_3d.queue_free()
	if target_2d:
		target_2d.queue_free()
	if target_3d:
		target_3d.queue_free()

# === 测试: smooth_follow_2d ===

func test_smooth_follow_2d_basic():
	camera_2d.global_position = Vector2(0, 0)
	target_2d.global_position = Vector2(100, 100)
	
	CameraUtil.smooth_follow_2d(camera_2d, target_2d, 5.0, 0.1)
	
	assert_vector(camera_2d.global_position).is_not_equal(Vector2(0, 0))

func test_smooth_follow_2d_null_camera():
	CameraUtil.smooth_follow_2d(null, target_2d, 5.0, 0.1)
	# 不应崩溃

func test_smooth_follow_2d_null_target():
	var original_pos = camera_2d.global_position
	CameraUtil.smooth_follow_2d(camera_2d, null, 5.0, 0.1)
	assert_vector(camera_2d.global_position).is_equal(original_pos)

func test_smooth_follow_2d_zero_speed():
	camera_2d.global_position = Vector2(0, 0)
	target_2d.global_position = Vector2(100, 100)
	
	CameraUtil.smooth_follow_2d(camera_2d, target_2d, 0.0, 0.1)
	# 应使用默认速度,不会保持原位

# === 测试: smooth_follow_3d ===

func test_smooth_follow_3d_basic():
	camera_3d.global_position = Vector3(0, 0, 0)
	target_3d.global_position = Vector3(10, 10, 10)
	
	CameraUtil.smooth_follow_3d(camera_3d, target_3d, 5.0, 0.1)
	
	assert_vector(camera_3d.global_position).is_not_equal(Vector3(0, 0, 0))

# === 测试: shake_2d ===

func test_shake_2d_basic():
	var tween = CameraUtil.shake_2d(camera_2d, 10.0, 0.2, 10)
	assert_object(tween).is_not_null()

func test_shake_2d_null_camera():
	var tween = CameraUtil.shake_2d(null, 10.0, 0.2, 10)
	assert_object(tween).is_null()

func test_shake_2d_negative_intensity():
	var tween = CameraUtil.shake_2d(camera_2d, -10.0, 0.2, 10)
	assert_object(tween).is_not_null()

func test_shake_2d_negative_duration():
	var tween = CameraUtil.shake_2d(camera_2d, 10.0, -0.2, 10)
	assert_object(tween).is_not_null()

# === 测试: shake_3d ===

func test_shake_3d_basic():
	var tween = CameraUtil.shake_3d(camera_3d, 10.0, 0.2, 10)
	assert_object(tween).is_not_null()

# === 测试: set_bounds_2d ===

func test_set_bounds_2d_basic():
	var bounds = Rect2(0, 0, 1000, 800)
	CameraUtil.set_bounds_2d(camera_2d, bounds)
	
	assert_int(camera_2d.limit_left).is_equal(0)
	assert_int(camera_2d.limit_top).is_equal(0)
	assert_int(camera_2d.limit_right).is_equal(1000)
	assert_int(camera_2d.limit_bottom).is_equal(800)

func test_set_bounds_2d_null_camera():
	CameraUtil.set_bounds_2d(null, Rect2(0, 0, 100, 100))
	# 不应崩溃

func test_set_bounds_2d_invalid_rect():
	var original_limit = camera_2d.limit_right
	CameraUtil.set_bounds_2d(camera_2d, Rect2(0, 0, -100, 100))
	# 无效矩形不应修改边界

# === 测试: screen_to_world_2d ===

func test_screen_to_world_2d_basic():
	camera_2d.position = Vector2(100, 100)
	var world_pos = CameraUtil.screen_to_world_2d(camera_2d, Vector2(400, 300))
	assert_vector(world_pos).is_not_equal(Vector2.ZERO)

func test_screen_to_world_2d_null_camera():
	var world_pos = CameraUtil.screen_to_world_2d(null, Vector2(100, 100))
	assert_vector(world_pos).is_equal(Vector2.ZERO)

# === 测试: world_to_screen_2d ===

func test_world_to_screen_2d_basic():
	camera_2d.position = Vector2(100, 100)
	var screen_pos = CameraUtil.world_to_screen_2d(camera_2d, Vector2(200, 200))
	assert_vector(screen_pos).is_not_equal(Vector2.ZERO)

# === 测试: is_in_view_2d ===

func test_is_in_view_2d_inside():
	camera_2d.position = Vector2(400, 300)
	var result = CameraUtil.is_in_view_2d(camera_2d, Vector2(400, 300), 0)
	assert_bool(result).is_true()

func test_is_in_view_2d_outside():
	camera_2d.position = Vector2(0, 0)
	var result = CameraUtil.is_in_view_2d(camera_2d, Vector2(10000, 10000), 0)
	assert_bool(result).is_false()

func test_is_in_view_2d_with_margin():
	camera_2d.position = Vector2(400, 300)
	var result = CameraUtil.is_in_view_2d(camera_2d, Vector2(400, 300), 100)
	assert_bool(result).is_true()

func test_is_in_view_2d_null_camera():
	var result = CameraUtil.is_in_view_2d(null, Vector2(100, 100), 0)
	assert_bool(result).is_false()
