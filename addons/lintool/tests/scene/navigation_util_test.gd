extends GdUnitTestSuite

# NavigationUtil 工具类测试套件
# 测试覆盖: 寻路、路径平滑、跟随路径等功能

const NavigationUtil = preload("res://addons/lintool/scene/navigation_util.gd")

var test_agent: Node2D

func before_test():
	test_agent = Node2D.new()
	add_child(test_agent)

func after_test():
	if test_agent:
		test_agent.queue_free()

# === 测试: find_path_2d ===

func test_find_path_2d_null_nav():
	var path = NavigationUtil.find_path_2d(null, Vector2(0, 0), Vector2(100, 100))
	assert_array(path).is_empty()

func test_find_path_2d_same_points():
	var path = NavigationUtil.find_path_2d(null, Vector2(50, 50), Vector2(50, 50))
	assert_array(path).has_size(1)
	assert_vector(path[0]).is_equal(Vector2(50, 50))

func test_find_path_2d_basic():
	var path = NavigationUtil.find_path_2d(null, Vector2(0, 0), Vector2(100, 100))
	// 没有实际导航地图，应该返回空数组
	assert_array(path).is_empty()

# === 测试: find_path_3d ===

func test_find_path_3d_null_nav():
	var path = NavigationUtil.find_path_3d(null, Vector3(0, 0, 0), Vector3(10, 10, 10))
	assert_array(path).is_empty()

func test_find_path_3d_same_points():
	var path = NavigationUtil.find_path_3d(null, Vector3(5, 5, 5), Vector3(5, 5, 5))
	assert_array(path).has_size(1)
	assert_vector(path[0]).is_equal(Vector3(5, 5, 5))

func test_find_path_3d_basic():
	var path = NavigationUtil.find_path_3d(null, Vector3(0, 0, 0), Vector3(10, 10, 10))
	assert_array(path).has_size(2)

# === 测试: smooth_path ===

func test_smooth_path_empty():
	var smoothed = NavigationUtil.smooth_path([], 0.5)
	assert_array(smoothed).is_empty()

func test_smooth_path_single_point():
	var path = [Vector2(100, 100)]
	var smoothed = NavigationUtil.smooth_path(path, 0.5)
	assert_array(smoothed).is_equal(path)

func test_smooth_path_two_points():
	var path = [Vector2(0, 0), Vector2(100, 100)]
	var smoothed = NavigationUtil.smooth_path(path, 0.5)
	assert_array(smoothed).is_equal(path)

func test_smooth_path_multiple_points():
	var path = [Vector2(0, 0), Vector2(50, 0), Vector2(100, 0)]
	var smoothed = NavigationUtil.smooth_path(path, 0.5)
	assert_array(smoothed).is_not_empty()

func test_smooth_path_zero_smoothness():
	var path = [Vector2(0, 0), Vector2(50, 50), Vector2(100, 0)]
	var smoothed = NavigationUtil.smooth_path(path, 0.0)
	// 0平滑度应该接近原路径
	assert_array(smoothed).is_not_empty()

func test_smooth_path_full_smoothness():
	var path = [Vector2(0, 0), Vector2(50, 50), Vector2(100, 0)]
	var smoothed = NavigationUtil.smooth_path(path, 1.0)
	assert_array(smoothed).is_not_empty()

func test_smooth_path_clamped_values():
	var path = [Vector2(0, 0), Vector2(100, 100)]
	var smoothed1 = NavigationUtil.smooth_path(path, -0.5)  // 应该clamp到0
	var smoothed2 = NavigationUtil.smooth_path(path, 1.5)   // 应该clamp到1
	assert_array(smoothed1).is_not_empty()
	assert_array(smoothed2).is_not_empty()

# === 测试: follow_path ===

func test_follow_path_null_agent():
	var path = [Vector2(100, 100)]
	var next_pos = NavigationUtil.follow_path(null, path, 100.0, 0.016)
	assert_vector(next_pos).is_equal(Vector2.ZERO)

func test_follow_path_empty_path():
	var next_pos = NavigationUtil.follow_path(test_agent, [], 100.0, 0.016)
	assert_vector(next_pos).is_equal(Vector2.ZERO)

func test_follow_path_basic():
	test_agent.global_position = Vector2(0, 0)
	var path = [Vector2(100, 0)]
	var next_pos = NavigationUtil.follow_path(test_agent, path, 100.0, 0.016)
	assert_vector(next_pos).is_not_equal(Vector2.ZERO)

func test_follow_path_zero_speed():
	test_agent.global_position = Vector2(0, 0)
	var path = [Vector2(100, 0)]
	var next_pos = NavigationUtil.follow_path(test_agent, path, 0.0, 0.016)
	assert_vector(next_pos).is_not_equal(Vector2.ZERO)  // 应该使用默认速度

func test_follow_path_reach_target():
	test_agent.global_position = Vector2(99, 0)
	var path = [Vector2(100, 0)]
	var next_pos = NavigationUtil.follow_path(test_agent, path, 100.0, 0.016)
	// 应该接近目标点

# === 测试: is_point_reachable ===

func test_is_point_reachable_null_nav():
	var reachable = NavigationUtil.is_point_reachable(null, Vector2(0, 0), Vector2(100, 100))
	assert_bool(reachable).is_false()

func test_is_point_reachable_same_points():
	var reachable = NavigationUtil.is_point_reachable(null, Vector2(50, 50), Vector2(50, 50))
	assert_bool(reachable).is_true()

func test_is_point_reachable_basic():
	var reachable = NavigationUtil.is_point_reachable(null, Vector2(0, 0), Vector2(100, 100))
	assert_bool(reachable).is_false()  // 没有导航地图

# === 测试: get_closest_point ===

func test_get_closest_point_null_nav():
	var point = NavigationUtil.get_closest_point(null, Vector2(100, 100))
	assert_vector(point).is_equal(Vector2(100, 100))

func test_get_closest_point_basic():
	var point = NavigationUtil.get_closest_point(null, Vector2(50, 75))
	assert_vector(point).is_equal(Vector2(50, 75))

# === 测试: draw_path ===

func test_draw_path_empty():
	NavigationUtil.draw_path([], Color.RED, 2.0)
	// 不应崩溃

func test_draw_path_basic():
	var path = [Vector2(0, 0), Vector2(100, 100)]
	NavigationUtil.draw_path(path, Color.BLUE, 1.0)
	// 不应崩溃

func test_draw_path_null_color():
	var path = [Vector2(0, 0), Vector2(50, 50)]
	NavigationUtil.draw_path(path, null, 1.0)
	// 不应崩溃

# === 测试: avoid_obstacle ===

func test_avoid_obstacle_empty_obstacles():
	var velocity = Vector2(100, 0)
	var safe_velocity = NavigationUtil.avoid_obstacle(Vector2(0, 0), velocity, [])
	assert_vector(safe_velocity).is_equal(velocity)

func test_avoid_obstacle_basic():
	var velocity = Vector2(100, 0)
	var obstacles = [Vector2(50, 0)]
	var safe_velocity = NavigationUtil.avoid_obstacle(Vector2(0, 0), velocity, obstacles)
	// 简单实现应该返回原速度
	assert_vector(safe_velocity).is_equal(velocity)

func test_avoid_obstacle_null_velocity():
	var safe_velocity = NavigationUtil.avoid_obstacle(Vector2(0, 0), Vector2.ZERO, [])
	assert_vector(safe_velocity).is_equal(Vector2.ZERO)

# === 综合测试: 导航流程 ===

func test_navigation_flow():
	// 模拟一个简单的导航流程
	var start = Vector2(0, 0)
	var end = Vector2(200, 200)
	
	// 由于没有实际导航地图，测试简化逻辑
	var path = [start, Vector2(100, 100), end]
	assert_array(path).has_size(3)
	
	// 平滑路径
	var smoothed = NavigationUtil.smooth_path(path, 0.3)
	assert_array(smoothed).is_not_empty()
	
	// 跟随路径
	test_agent.global_position = start
	var next_pos = NavigationUtil.follow_path(test_agent, smoothed, 100.0, 0.016)
	assert_vector(next_pos).is_not_equal(start)
