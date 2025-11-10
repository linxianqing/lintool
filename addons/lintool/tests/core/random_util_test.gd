extends GdUnitTestSuite

# RandomUtil 工具类测试套件
# 测试覆盖: 加权随机、随机颜色、随机向量、UUID生成、概率判断等功能

const RandomUtil = preload("res://addons/lintool/core/random_util.gd")

# === 测试: weighted_choice ===

func test_weighted_choice_selects_item():
	var items = ["A", "B", "C"]
	var weights = [1.0, 1.0, 1.0]
	var result = RandomUtil.weighted_choice(items, weights)
	assert_array(items).contains([result])

func test_weighted_choice_with_zero_weights():
	var items = ["A", "B", "C"]
	var weights = [0.0, 1.0, 0.0]
	var result = RandomUtil.weighted_choice(items, weights)
	assert_str(result).is_equal("B")

func test_weighted_choice_mismatched_arrays_returns_null():
	var items = ["A", "B"]
	var weights = [1.0]
	assert_object(RandomUtil.weighted_choice(items, weights)).is_null()

func test_weighted_choice_null_arrays_returns_null():
	assert_object(RandomUtil.weighted_choice(null, null)).is_null()

func test_weighted_choice_empty_arrays_returns_null():
	assert_object(RandomUtil.weighted_choice([], [])).is_null()

# === 测试: random_color ===

func test_random_color_returns_valid_color():
	var color = RandomUtil.random_color(1.0)
	assert_object(color).is_not_null()
	assert_float(color.a).is_equal(1.0)

func test_random_color_with_custom_alpha():
	var color = RandomUtil.random_color(0.5)
	assert_float(color.a).is_equal(0.5)

func test_random_color_components_in_range():
	var color = RandomUtil.random_color(1.0)
	assert_float(color.r).is_between(0.0, 1.0)
	assert_float(color.g).is_between(0.0, 1.0)
	assert_float(color.b).is_between(0.0, 1.0)

# === 测试: random_color_range ===

func test_random_color_range_basic():
	var color = RandomUtil.random_color_range(0.0, 1.0, 1.0, 1.0)
	assert_object(color).is_not_null()

func test_random_color_range_fixed_hue():
	var color = RandomUtil.random_color_range(0.5, 0.5, 1.0, 1.0)
	assert_object(color).is_not_null()

# === 测试: random_vector2 ===

func test_random_vector2_in_range():
	var min_val = Vector2(0, 0)
	var max_val = Vector2(10, 10)
	var result = RandomUtil.random_vector2(min_val, max_val)
	
	assert_float(result.x).is_between(0.0, 10.0)
	assert_float(result.y).is_between(0.0, 10.0)

func test_random_vector2_negative_range():
	var min_val = Vector2(-10, -10)
	var max_val = Vector2(10, 10)
	var result = RandomUtil.random_vector2(min_val, max_val)
	
	assert_float(result.x).is_between(-10.0, 10.0)
	assert_float(result.y).is_between(-10.0, 10.0)

# === 测试: random_vector3 ===

func test_random_vector3_in_range():
	var min_val = Vector3(0, 0, 0)
	var max_val = Vector3(10, 10, 10)
	var result = RandomUtil.random_vector3(min_val, max_val)
	
	assert_float(result.x).is_between(0.0, 10.0)
	assert_float(result.y).is_between(0.0, 10.0)
	assert_float(result.z).is_between(0.0, 10.0)

# === 测试: random_direction2 ===

func test_random_direction2_has_correct_length():
	var direction = RandomUtil.random_direction2(5.0)
	var length = direction.length()
	assert_float(length).is_equal_approx(5.0, 0.01)

func test_random_direction2_default_length():
	var direction = RandomUtil.random_direction2()
	var length = direction.length()
	assert_float(length).is_equal_approx(1.0, 0.01)

# === 测试: random_direction3 ===

func test_random_direction3_has_correct_length():
	var direction = RandomUtil.random_direction3(5.0)
	var length = direction.length()
	assert_float(length).is_equal_approx(5.0, 0.01)

func test_random_direction3_default_length():
	var direction = RandomUtil.random_direction3()
	var length = direction.length()
	assert_float(length).is_equal_approx(1.0, 0.01)

# === 测试: chance ===

func test_chance_always_true():
	assert_bool(RandomUtil.chance(1.0)).is_true()

func test_chance_never_true():
	assert_bool(RandomUtil.chance(0.0)).is_false()

func test_chance_clamped_above_one():
	assert_bool(RandomUtil.chance(1.5)).is_true()

func test_chance_clamped_below_zero():
	assert_bool(RandomUtil.chance(-0.5)).is_false()

# === 测试: uuid_v4 ===

func test_uuid_v4_returns_valid_format():
	var uuid = RandomUtil.uuid_v4()
	assert_int(uuid.length()).is_equal(36)
	assert_str(uuid[8]).is_equal("-")
	assert_str(uuid[13]).is_equal("-")
	assert_str(uuid[18]).is_equal("-")
	assert_str(uuid[23]).is_equal("-")

func test_uuid_v4_generates_unique_values():
	var uuid1 = RandomUtil.uuid_v4()
	var uuid2 = RandomUtil.uuid_v4()
	assert_str(uuid1).is_not_equal(uuid2)

func test_uuid_v4_contains_version_4():
	var uuid = RandomUtil.uuid_v4()
	# 版本号应该在第15位,值为4
	assert_str(uuid[14]).is_equal("4")
