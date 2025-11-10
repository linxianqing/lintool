extends GdUnitTestSuite

# DictionaryUtil 工具类测试套件
# 测试覆盖: 深度合并、路径访问、扁平化转换等功能

const DictionaryUtil = preload("res://addons/lintool/core/dictionary_util.gd")

# === 测试: deep_merge ===

func test_deep_merge_simple_dictionaries():
	var dict1 = {"a": 1, "b": 2}
	var dict2 = {"b": 3, "c": 4}
	var result = DictionaryUtil.deep_merge(dict1, dict2)
	
	assert_int(result["a"]).is_equal(1)
	assert_int(result["b"]).is_equal(3)
	assert_int(result["c"]).is_equal(4)

func test_deep_merge_nested_dictionaries():
	var dict1 = {"graphics": {"resolution": "1080p", "vsync": true}, "audio": {"volume": 0.8}}
	var dict2 = {"graphics": {"vsync": false}}
	var result = DictionaryUtil.deep_merge(dict1, dict2, true)
	
	assert_str(result["graphics"]["resolution"]).is_equal("1080p")
	assert_bool(result["graphics"]["vsync"]).is_false()
	assert_float(result["audio"]["volume"]).is_equal(0.8)

func test_deep_merge_without_overwrite():
	var dict1 = {"a": 1, "b": 2}
	var dict2 = {"b": 3, "c": 4}
	var result = DictionaryUtil.deep_merge(dict1, dict2, false)
	
	assert_int(result["a"]).is_equal(1)
	assert_int(result["b"]).is_equal(2)  # 不覆盖
	assert_int(result["c"]).is_equal(4)

# === 测试: get_path ===

func test_get_path_simple():
	var data = {"player": {"health": 100}}
	var result = DictionaryUtil.get_path(data, "player.health", 0)
	assert_int(result).is_equal(100)

func test_get_path_nested():
	var data = {"player": {"stats": {"health": 100, "mana": 50}}}
	var result = DictionaryUtil.get_path(data, "player.stats.health", 0)
	assert_int(result).is_equal(100)

func test_get_path_not_found():
	var data = {"player": {"health": 100}}
	var result = DictionaryUtil.get_path(data, "player.mana", 42)
	assert_int(result).is_equal(42)

func test_get_path_empty():
	var data = {"a": 1}
	var result = DictionaryUtil.get_path(data, "", "default")
	assert_str(result).is_equal("default")

# === 测试: set_path ===

func test_set_path_simple():
	var data = {"player": {"health": 100}}
	var success = DictionaryUtil.set_path(data, "player.health", 80)
	
	assert_bool(success).is_true()
	assert_int(data["player"]["health"]).is_equal(80)

func test_set_path_creates_nested():
	var data = {}
	var success = DictionaryUtil.set_path(data, "player.stats.health", 100)
	
	assert_bool(success).is_true()
	assert_int(data["player"]["stats"]["health"]).is_equal(100)

func test_set_path_empty():
	var data = {}
	var success = DictionaryUtil.set_path(data, "", 123)
	assert_bool(success).is_false()

# === 测试: flatten ===

func test_flatten_simple():
	var nested = {"a": 1, "b": 2}
	var flat = DictionaryUtil.flatten(nested)
	
	assert_int(flat["a"]).is_equal(1)
	assert_int(flat["b"]).is_equal(2)

func test_flatten_nested():
	var nested = {"a": {"b": {"c": 1}}, "x": 2}
	var flat = DictionaryUtil.flatten(nested, ".")
	
	assert_int(flat["a.b.c"]).is_equal(1)
	assert_int(flat["x"]).is_equal(2)

func test_flatten_custom_separator():
	var nested = {"a": {"b": 1}}
	var flat = DictionaryUtil.flatten(nested, "_")
	
	assert_int(flat["a_b"]).is_equal(1)

# === 测试: unflatten ===

func test_unflatten_simple():
	var flat = {"a": 1, "b": 2}
	var nested = DictionaryUtil.unflatten(flat)
	
	assert_int(nested["a"]).is_equal(1)
	assert_int(nested["b"]).is_equal(2)

func test_unflatten_nested():
	var flat = {"a.b.c": 1, "x": 2}
	var nested = DictionaryUtil.unflatten(flat, ".")
	
	assert_int(nested["a"]["b"]["c"]).is_equal(1)
	assert_int(nested["x"]).is_equal(2)

func test_unflatten_custom_separator():
	var flat = {"a_b": 1}
	var nested = DictionaryUtil.unflatten(flat, "_")
	
	assert_int(nested["a"]["b"]).is_equal(1)

# === 测试: filter_by_value ===

func test_filter_by_value_filters_correctly():
	var scores = {"alice": 90, "bob": 75, "charlie": 88}
	var high_scores = DictionaryUtil.filter_by_value(scores, func(v): return v >= 80)
	
	assert_int(high_scores.size()).is_equal(2)
	assert_int(high_scores["alice"]).is_equal(90)
	assert_int(high_scores["charlie"]).is_equal(88)

func test_filter_by_value_empty_result():
	var scores = {"alice": 50, "bob": 60}
	var high_scores = DictionaryUtil.filter_by_value(scores, func(v): return v >= 100)
	
	assert_int(high_scores.size()).is_equal(0)

# === 测试: map_values ===

func test_map_values_transforms_all():
	var numbers = {"a": 1, "b": 2, "c": 3}
	var doubled = DictionaryUtil.map_values(numbers, func(v): return v * 2)
	
	assert_int(doubled["a"]).is_equal(2)
	assert_int(doubled["b"]).is_equal(4)
	assert_int(doubled["c"]).is_equal(6)

func test_map_values_with_type_conversion():
	var numbers = {"a": 1, "b": 2}
	var strings = DictionaryUtil.map_values(numbers, func(v): return str(v))
	
	assert_str(strings["a"]).is_equal("1")
	assert_str(strings["b"]).is_equal("2")

# === 测试: has_path ===

func test_has_path_exists():
	var data = {"player": {"stats": {"health": 100}}}
	assert_bool(DictionaryUtil.has_path(data, "player.stats.health")).is_true()

func test_has_path_not_exists():
	var data = {"player": {"health": 100}}
	assert_bool(DictionaryUtil.has_path(data, "player.mana")).is_false()

func test_has_path_empty():
	var data = {"a": 1}
	assert_bool(DictionaryUtil.has_path(data, "")).is_false()

# === 测试: validate_schema ===

func test_validate_schema_valid():
	var data = {"name": "Player", "level": 5}
	var schema = {"name": TYPE_STRING, "level": TYPE_INT}
	var result = DictionaryUtil.validate_schema(data, schema)
	
	assert_bool(result["valid"]).is_true()
	assert_array(result["errors"]).is_empty()

func test_validate_schema_missing_key():
	var data = {"name": "Player"}
	var schema = {"name": TYPE_STRING, "level": TYPE_INT}
	var result = DictionaryUtil.validate_schema(data, schema)
	
	assert_bool(result["valid"]).is_false()
	assert_int(result["errors"].size()).is_greater(0)

func test_validate_schema_type_mismatch():
	var data = {"name": "Player", "level": "5"}  # 应该是int
	var schema = {"name": TYPE_STRING, "level": TYPE_INT}
	var result = DictionaryUtil.validate_schema(data, schema)
	
	assert_bool(result["valid"]).is_false()
	assert_int(result["errors"].size()).is_greater(0)
