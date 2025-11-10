extends GdUnitTestSuite

# MathUtil 工具类测试套件
# 测试覆盖: 数值限制、区间映射、插值、循环包裹、数值格式化等功能

const MathUtil = preload("res://addons/lintool/core/math_util.gd")

# === 测试: clamp_int ===

func test_clamp_int_within_range():
	assert_int(MathUtil.clamp_int(5, 0, 10)).is_equal(5)

func test_clamp_int_below_min():
	assert_int(MathUtil.clamp_int(-5, 0, 10)).is_equal(0)

func test_clamp_int_above_max():
	assert_int(MathUtil.clamp_int(15, 0, 10)).is_equal(10)

func test_clamp_int_min_greater_than_max_swaps():
	assert_int(MathUtil.clamp_int(5, 10, 0)).is_equal(5)

# === 测试: clamp_float ===

func test_clamp_float_within_range():
	assert_float(MathUtil.clamp_float(5.5, 0.0, 10.0)).is_equal(5.5)

func test_clamp_float_below_min():
	assert_float(MathUtil.clamp_float(-2.5, 0.0, 10.0)).is_equal(0.0)

func test_clamp_float_above_max():
	assert_float(MathUtil.clamp_float(12.5, 0.0, 10.0)).is_equal(10.0)

# === 测试: map_range ===

func test_map_range_basic_mapping():
	var result = MathUtil.map_range(5.0, 0.0, 10.0, 0.0, 100.0)
	assert_float(result).is_equal(50.0)

func test_map_range_negative_range():
	var result = MathUtil.map_range(0.0, -10.0, 10.0, 0.0, 100.0)
	assert_float(result).is_equal(50.0)

func test_map_range_reverse_output():
	var result = MathUtil.map_range(5.0, 0.0, 10.0, 100.0, 0.0)
	assert_float(result).is_equal(50.0)

# === 测试: lerp_unclamped ===

func test_lerp_unclamped_half_way():
	assert_float(MathUtil.lerp_unclamped(0.0, 10.0, 0.5)).is_equal(5.0)

func test_lerp_unclamped_beyond_one():
	assert_float(MathUtil.lerp_unclamped(0.0, 10.0, 1.5)).is_equal(15.0)

func test_lerp_unclamped_negative_weight():
	assert_float(MathUtil.lerp_unclamped(0.0, 10.0, -0.5)).is_equal(-5.0)

# === 测试: inverse_lerp ===

func test_inverse_lerp_half_way():
	assert_float(MathUtil.inverse_lerp(0.0, 10.0, 5.0)).is_equal(0.5)

func test_inverse_lerp_at_start():
	assert_float(MathUtil.inverse_lerp(0.0, 10.0, 0.0)).is_equal(0.0)

func test_inverse_lerp_at_end():
	assert_float(MathUtil.inverse_lerp(0.0, 10.0, 10.0)).is_equal(1.0)

func test_inverse_lerp_beyond_range():
	assert_float(MathUtil.inverse_lerp(0.0, 10.0, 15.0)).is_equal(1.5)

# === 测试: smooth_step ===

func test_smooth_step_at_boundaries():
	assert_float(MathUtil.smooth_step(0.0, 10.0, 0.0)).is_equal(0.0)
	assert_float(MathUtil.smooth_step(0.0, 10.0, 1.0)).is_equal(10.0)

func test_smooth_step_middle_is_smooth():
	var result = MathUtil.smooth_step(0.0, 10.0, 0.5)
	assert_float(result).is_greater(4.0)
	assert_float(result).is_less(6.0)

# === 测试: approach ===

func test_approach_reaches_target():
	assert_float(MathUtil.approach(0.0, 10.0, 5.0)).is_equal(5.0)

func test_approach_overshoots_returns_target():
	assert_float(MathUtil.approach(0.0, 10.0, 15.0)).is_equal(10.0)

func test_approach_from_above():
	assert_float(MathUtil.approach(10.0, 0.0, 5.0)).is_equal(5.0)

func test_approach_negative_delta_treated_as_positive():
	assert_float(MathUtil.approach(0.0, 10.0, -5.0)).is_equal(5.0)

# === 测试: wrap_int ===

func test_wrap_int_within_range():
	assert_int(MathUtil.wrap_int(5, 0, 10)).is_equal(5)

func test_wrap_int_below_min():
	assert_int(MathUtil.wrap_int(-1, 0, 10)).is_equal(9)

func test_wrap_int_above_max():
	assert_int(MathUtil.wrap_int(11, 0, 10)).is_equal(1)

func test_wrap_int_multiple_wraps():
	assert_int(MathUtil.wrap_int(25, 0, 10)).is_equal(5)

# === 测试: wrap_float ===

func test_wrap_float_within_range():
	assert_float(MathUtil.wrap_float(5.5, 0.0, 10.0)).is_equal(5.5)

func test_wrap_float_below_min():
	var result = MathUtil.wrap_float(-1.5, 0.0, 10.0)
	assert_float(result).is_equal_approx(8.5, 0.01)

func test_wrap_float_above_max():
	var result = MathUtil.wrap_float(11.5, 0.0, 10.0)
	assert_float(result).is_equal_approx(1.5, 0.01)

# === 测试: format_number ===

func test_format_number_rounds_to_decimal_places():
	assert_str(MathUtil.format_number(3.14159, 2)).is_equal("3.14")

func test_format_number_zero_decimal_places():
	assert_str(MathUtil.format_number(3.7, 0)).is_equal("4")

func test_format_number_negative_decimal_places_treated_as_zero():
	assert_str(MathUtil.format_number(3.7, -1)).is_equal("4")

func test_format_number_pads_zeros():
	assert_str(MathUtil.format_number(3.1, 3)).is_equal("3.100")
