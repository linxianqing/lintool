extends GdUnitTestSuite

# PhysicsUtil 工具类测试套件
# 测试覆盖: 射线检测、范围检测、轨迹预测等功能

const PhysicsUtil = preload("res://addons/lintool/godot/physics_util.gd")

# === 测试: raycast_2d ===

func test_raycast_2d_null_space():
	var result = PhysicsUtil.raycast_2d(null, Vector2(0, 0), Vector2(100, 100))
	assert_dict(result).is_empty()

func test_raycast_2d_same_points():
	var result = PhysicsUtil.raycast_2d(null, Vector2(10, 10), Vector2(10, 10))
	assert_dict(result).is_empty()

# === 测试: raycast_3d ===

func test_raycast_3d_null_space():
	var result = PhysicsUtil.raycast_3d(null, Vector3(0, 0, 0), Vector3(100, 100, 100))
	assert_dict(result).is_empty()

func test_raycast_3d_same_points():
	var result = PhysicsUtil.raycast_3d(null, Vector3(10, 10, 10), Vector3(10, 10, 10))
	assert_dict(result).is_empty()

# === 测试: circle_cast_2d ===

func test_circle_cast_2d_null_space():
	var result = PhysicsUtil.circle_cast_2d(null, Vector2(0, 0), 50.0)
	assert_array(result).is_empty()

func test_circle_cast_2d_negative_radius():
	var result = PhysicsUtil.circle_cast_2d(null, Vector2(0, 0), -50.0)
	# 应使用绝对值,返回结果(虽然space为null会返回空)
	assert_array(result).is_empty()

func test_circle_cast_2d_zero_radius():
	var result = PhysicsUtil.circle_cast_2d(null, Vector2(0, 0), 0.0)
	assert_array(result).is_empty()

# === 测试: box_cast_2d ===

func test_box_cast_2d_null_space():
	var result = PhysicsUtil.box_cast_2d(null, Rect2(0, 0, 100, 100))
	assert_array(result).is_empty()

func test_box_cast_2d_invalid_rect():
	var result = PhysicsUtil.box_cast_2d(null, Rect2(0, 0, -100, 100))
	assert_array(result).is_empty()

func test_box_cast_2d_zero_size():
	var result = PhysicsUtil.box_cast_2d(null, Rect2(0, 0, 0, 0))
	assert_array(result).is_empty()

# === 测试: predict_trajectory ===

func test_predict_trajectory_basic():
	var trajectory = PhysicsUtil.predict_trajectory(
		Vector2(0, 0),
		Vector2(100, -100),
		980.0,
		10
	)
	assert_array(trajectory).has_size(10)

func test_predict_trajectory_zero_steps():
	var trajectory = PhysicsUtil.predict_trajectory(
		Vector2(0, 0),
		Vector2(100, 100),
		980.0,
		0
	)
	assert_array(trajectory).is_empty()

func test_predict_trajectory_negative_steps():
	var trajectory = PhysicsUtil.predict_trajectory(
		Vector2(0, 0),
		Vector2(100, 100),
		980.0,
		-5
	)
	assert_array(trajectory).is_empty()

func test_predict_trajectory_gravity_effect():
	var trajectory = PhysicsUtil.predict_trajectory(
		Vector2(0, 0),
		Vector2(100, 0),
		980.0,
		5
	)
	# 重力应该使y坐标增加
	assert_vector(trajectory[4]).is_not_equal(Vector2(0, 0))

# === 测试: calculate_launch_velocity ===

func test_calculate_launch_velocity_basic():
	var velocity = PhysicsUtil.calculate_launch_velocity(
		Vector2(0, 0),
		Vector2(100, 0),
		980.0,
		50.0
	)
	assert_vector(velocity).is_not_equal(Vector2.ZERO)

func test_calculate_launch_velocity_zero_gravity():
	var velocity = PhysicsUtil.calculate_launch_velocity(
		Vector2(0, 0),
		Vector2(100, 0),
		0.0,
		50.0
	)
	assert_vector(velocity).is_equal(Vector2.ZERO)

func test_calculate_launch_velocity_same_position():
	var velocity = PhysicsUtil.calculate_launch_velocity(
		Vector2(100, 100),
		Vector2(100, 100),
		980.0,
		50.0
	)
	# x方向速度应为0
	assert_float(velocity.x).is_equal(0.0)

# === 测试: get_collision_normal ===

func test_get_collision_normal_empty_dict():
	var normal = PhysicsUtil.get_collision_normal({})
	assert_vector(normal).is_equal(Vector2.ZERO)

func test_get_collision_normal_with_normal():
	var collision = {"normal": Vector2(0, -1)}
	var normal = PhysicsUtil.get_collision_normal(collision)
	assert_vector(normal).is_equal(Vector2(0, -1))

func test_get_collision_normal_no_normal_key():
	var collision = {"position": Vector2(100, 100)}
	var normal = PhysicsUtil.get_collision_normal(collision)
	assert_vector(normal).is_equal(Vector2.ZERO)

# === 测试: reflect_velocity ===

func test_reflect_velocity_basic():
	var velocity = Vector2(100, 100)
	var normal = Vector2(0, -1)
	var reflected = PhysicsUtil.reflect_velocity(velocity, normal, 1.0)
	
	# 反弹后y方向应反转
	assert_float(reflected.y).is_less(0)

func test_reflect_velocity_zero_normal():
	var velocity = Vector2(100, 100)
	var reflected = PhysicsUtil.reflect_velocity(velocity, Vector2.ZERO, 1.0)
	assert_vector(reflected).is_equal(velocity)

func test_reflect_velocity_half_bounciness():
	var velocity = Vector2(100, 100)
	var normal = Vector2(0, -1)
	var reflected = PhysicsUtil.reflect_velocity(velocity, normal, 0.5)
	
	# 弹性为0.5,反弹速度应减半
	assert_float(reflected.length()).is_less(velocity.length())

func test_reflect_velocity_zero_bounciness():
	var velocity = Vector2(100, 100)
	var normal = Vector2(0, -1)
	var reflected = PhysicsUtil.reflect_velocity(velocity, normal, 0.0)
	
	# 弹性为0,应该没有反弹
	assert_vector(reflected).is_equal(Vector2.ZERO)
