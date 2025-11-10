extends GdUnitTestSuite

# DebugUtil 工具类测试套件
# 测试覆盖: 性能分析、内存监控、调试绘制等功能

const DebugUtil = preload("res://addons/lintool/advanced/debug_util.gd")

# === 测试: show_fps ===

func test_show_fps_enable():
	DebugUtil.show_fps(true)
	# 不应崩溃

func test_show_fps_disable():
	DebugUtil.show_fps(false)
	# 不应崩溃

# === 测试: draw_line ===

func test_draw_line_basic():
	DebugUtil.draw_line(Vector2(0, 0), Vector2(100, 100), Color.RED, 1.0)
	# 不应崩溃

func test_draw_line_zero_duration():
	DebugUtil.draw_line(Vector2(0, 0), Vector2(50, 50), Color.WHITE, 0.0)
	# 不应崩溃

func test_draw_line_permanent():
	DebugUtil.draw_line(Vector2(0, 0), Vector2(100, 100), Color.BLUE, -1.0)
	# 不应崩溃

# === 测试: draw_circle ===

func test_draw_circle_basic():
	DebugUtil.draw_circle(Vector2(100, 100), 50.0, Color.GREEN, 1.0)
	# 不应崩溃

func test_draw_circle_zero_radius():
	DebugUtil.draw_circle(Vector2(0, 0), 0.0, Color.WHITE, 1.0)
	# 不应崩溃

# === 测试: draw_rect ===

func test_draw_rect_basic():
	DebugUtil.draw_rect(Rect2(0, 0, 100, 100), Color.YELLOW, false, 1.0)
	# 不应崩溃

func test_draw_rect_filled():
	DebugUtil.draw_rect(Rect2(10, 10, 50, 50), Color.RED, true, 1.0)
	# 不应崩溃

# === 测试: log_performance ===

func test_log_performance_basic():
	DebugUtil.log_performance("fps", 60)
	# 不应崩溃

func test_log_performance_empty_label():
	DebugUtil.log_performance("", 100)
	# 不应崩溃

func test_log_performance_various_types():
	DebugUtil.log_performance("int_value", 42)
	DebugUtil.log_performance("float_value", 3.14)
	DebugUtil.log_performance("string_value", "test")
	# 不应崩溃

# === 测试: start_profiler / stop_profiler ===

func test_profiler_basic():
	DebugUtil.start_profiler("test")
	await get_tree().create_timer(0.1).timeout
	var elapsed = DebugUtil.stop_profiler("test")
	
	assert_float(elapsed).is_greater_equal(0.0)

func test_profiler_not_started():
	var elapsed = DebugUtil.stop_profiler("nonexistent")
	assert_float(elapsed).is_equal(0.0)

func test_profiler_empty_label():
	DebugUtil.start_profiler("")
	var elapsed = DebugUtil.stop_profiler("")
	assert_float(elapsed).is_equal(0.0)

func test_profiler_multiple():
	DebugUtil.start_profiler("task1")
	DebugUtil.start_profiler("task2")
	
	await get_tree().create_timer(0.05).timeout
	
	var elapsed1 = DebugUtil.stop_profiler("task1")
	var elapsed2 = DebugUtil.stop_profiler("task2")
	
	assert_float(elapsed1).is_greater(0.0)
	assert_float(elapsed2).is_greater(0.0)

# === 测试: get_memory_usage ===

func test_get_memory_usage_basic():
	var mem = DebugUtil.get_memory_usage()
	
	assert_dict(mem).is_not_empty()
	assert_dict(mem).contains_keys(["static", "dynamic", "max"])

func test_get_memory_usage_values():
	var mem = DebugUtil.get_memory_usage()
	
	assert_int(mem.get("static", 0)).is_greater_equal(0)
	assert_int(mem.get("dynamic", 0)).is_greater_equal(0)
	assert_int(mem.get("max", 0)).is_greater_equal(0)

# === 测试: toggle_debug_hud ===

func test_toggle_debug_hud_basic():
	DebugUtil.toggle_debug_hud()
	# 不应崩溃

func test_toggle_debug_hud_multiple():
	DebugUtil.toggle_debug_hud()
	DebugUtil.toggle_debug_hud()
	DebugUtil.toggle_debug_hud()
	# 不应崩溃

# === 综合测试: 性能分析场景 ===

func test_performance_profiling_scenario():
	# 开始分析
	DebugUtil.start_profiler("computation")
	
	# 模拟计算
	var sum = 0
	for i in range(1000):
		sum += i
	
	# 停止分析
	var elapsed = DebugUtil.stop_profiler("computation")
	
	assert_float(elapsed).is_greater_equal(0.0)
	assert_int(sum).is_equal(499500)
