extends GdUnitTestSuite

# ArrayUtil 工具类测试套件
# 测试覆盖: 数组判空、安全访问、去重、过滤、分组、查找等功能

const ArrayUtil = preload("res://addons/lintool/core/array_util.gd")

# === 测试: is_empty ===

func test_is_empty_with_null_returns_true():
	assert_bool(ArrayUtil.is_empty(null)).is_true()

func test_is_empty_with_empty_array_returns_true():
	assert_bool(ArrayUtil.is_empty([])).is_true()

func test_is_empty_with_non_empty_array_returns_false():
	assert_bool(ArrayUtil.is_empty([1, 2, 3])).is_false()

# === 测试: safe_get ===

func test_safe_get_valid_index():
	var arr = ["a", "b", "c"]
	assert_str(ArrayUtil.safe_get(arr, 1, "default")).is_equal("b")

func test_safe_get_negative_index_returns_default():
	var arr = ["a", "b", "c"]
	assert_str(ArrayUtil.safe_get(arr, -1, "default")).is_equal("default")

func test_safe_get_out_of_bounds_returns_default():
	var arr = ["a", "b", "c"]
	assert_str(ArrayUtil.safe_get(arr, 10, "default")).is_equal("default")

func test_safe_get_null_array_returns_default():
	assert_str(ArrayUtil.safe_get(null, 0, "default")).is_equal("default")

# === 测试: unique ===

func test_unique_removes_duplicates():
	var arr = [1, 2, 2, 3, 3, 3, 4]
	var result = ArrayUtil.unique(arr)
	assert_array(result).contains_exactly([1, 2, 3, 4])

func test_unique_with_null_returns_empty():
	assert_array(ArrayUtil.unique(null)).is_empty()

func test_unique_with_no_duplicates():
	var arr = [1, 2, 3]
	var result = ArrayUtil.unique(arr)
	assert_array(result).contains_exactly([1, 2, 3])

func test_unique_preserves_order():
	var arr = [3, 1, 2, 1, 3]
	var result = ArrayUtil.unique(arr)
	assert_that(result[0]).is_equal(3)
	assert_that(result[1]).is_equal(1)
	assert_that(result[2]).is_equal(2)

# === 测试: filter_by ===

func test_filter_by_object_property():
	var arr = [
		{"name": "Alice", "age": 25},
		{"name": "Bob", "age": 30},
		{"name": "Charlie", "age": 25}
	]
	var result = ArrayUtil.filter_by(arr, "age", 25)
	assert_int(result.size()).is_equal(2)
	assert_str(result[0]["name"]).is_equal("Alice")
	assert_str(result[1]["name"]).is_equal("Charlie")

func test_filter_by_with_null_returns_empty():
	assert_array(ArrayUtil.filter_by(null, "key", "value")).is_empty()

func test_filter_by_no_matches():
	var arr = [{"name": "Alice"}, {"name": "Bob"}]
	var result = ArrayUtil.filter_by(arr, "name", "Charlie")
	assert_array(result).is_empty()

# === 测试: group_by ===

func test_group_by_object_property():
	var arr = [
		{"name": "Alice", "age": 25},
		{"name": "Bob", "age": 30},
		{"name": "Charlie", "age": 25}
	]
	var result = ArrayUtil.group_by(arr, "age")
	assert_int(result[25].size()).is_equal(2)
	assert_int(result[30].size()).is_equal(1)

func test_group_by_with_null_returns_empty():
	assert_dict(ArrayUtil.group_by(null, "key")).is_empty()

func test_group_by_empty_array():
	assert_dict(ArrayUtil.group_by([], "key")).is_empty()

# === 测试: chunk ===

func test_chunk_splits_array():
	var arr = [1, 2, 3, 4, 5, 6, 7]
	var result = ArrayUtil.chunk(arr, 3)
	assert_int(result.size()).is_equal(3)
	assert_array(result[0]).contains_exactly([1, 2, 3])
	assert_array(result[1]).contains_exactly([4, 5, 6])
	assert_array(result[2]).contains_exactly([7])

func test_chunk_with_size_larger_than_array():
	var arr = [1, 2]
	var result = ArrayUtil.chunk(arr, 5)
	assert_int(result.size()).is_equal(1)
	assert_array(result[0]).contains_exactly([1, 2])

func test_chunk_with_invalid_size_returns_empty():
	var arr = [1, 2, 3]
	assert_array(ArrayUtil.chunk(arr, 0)).is_empty()
	assert_array(ArrayUtil.chunk(arr, -1)).is_empty()

func test_chunk_with_null_returns_empty():
	assert_array(ArrayUtil.chunk(null, 2)).is_empty()

# === 测试: find_by ===

func test_find_by_finds_first_match():
	var arr = [
		{"name": "Alice", "age": 25},
		{"name": "Bob", "age": 30},
		{"name": "Charlie", "age": 25}
	]
	var result = ArrayUtil.find_by(arr, "age", 25)
	assert_str(result["name"]).is_equal("Alice")

func test_find_by_no_match_returns_null():
	var arr = [{"name": "Alice"}, {"name": "Bob"}]
	assert_object(ArrayUtil.find_by(arr, "name", "Charlie")).is_null()

func test_find_by_with_null_returns_null():
	assert_object(ArrayUtil.find_by(null, "key", "value")).is_null()

# === 测试: count_by ===

func test_count_by_counts_matching_elements():
	var arr = [1, 2, 3, 4, 5, 6]
	var count = ArrayUtil.count_by(arr, func(x): return x % 2 == 0)
	assert_int(count).is_equal(3)

func test_count_by_no_matches():
	var arr = [1, 3, 5]
	var count = ArrayUtil.count_by(arr, func(x): return x % 2 == 0)
	assert_int(count).is_equal(0)

func test_count_by_with_null_returns_zero():
	var count = ArrayUtil.count_by(null, func(x): return true)
	assert_int(count).is_equal(0)

# === 测试: shuffle ===

func test_shuffle_returns_same_elements():
	var arr = [1, 2, 3, 4, 5]
	var result = ArrayUtil.shuffle(arr)
	assert_int(result.size()).is_equal(5)
	for item in arr:
		assert_array(result).contains([item])

func test_shuffle_does_not_modify_original():
	var arr = [1, 2, 3]
	var original = arr.duplicate()
	ArrayUtil.shuffle(arr)
	assert_array(arr).is_equal(original)

func test_shuffle_with_null_returns_empty():
	assert_array(ArrayUtil.shuffle(null)).is_empty()

# === 测试: random_pick ===

func test_random_pick_returns_correct_count():
	var arr = [1, 2, 3, 4, 5]
	var result = ArrayUtil.random_pick(arr, 3)
	assert_int(result.size()).is_equal(3)

func test_random_pick_count_exceeds_array_size():
	var arr = [1, 2]
	var result = ArrayUtil.random_pick(arr, 5)
	assert_int(result.size()).is_equal(2)

func test_random_pick_zero_count():
	var arr = [1, 2, 3]
	var result = ArrayUtil.random_pick(arr, 0)
	assert_array(result).is_empty()

func test_random_pick_with_null_returns_empty():
	assert_array(ArrayUtil.random_pick(null, 3)).is_empty()
