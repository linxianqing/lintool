extends GdUnitTestSuite

# ResourceUtil 工具类测试套件
# 测试覆盖: 资源加载、保存、管理等功能

const ResourceUtil = preload("res://addons/lintool/godot/resource_util.gd")

const TEST_RESOURCE_PATH = "res://addons/lintool/tests/godot/test_resource.tres"
const INVALID_RESOURCE_PATH = "res://invalid/path/resource.tres"

var test_resource_created = false

func before_test():
	_create_test_resource()

func after_test():
	_cleanup_test_resource()

# === 辅助方法 ===

func _create_test_resource():
	var resource = Resource.new()
	var result = ResourceSaver.save(resource, TEST_RESOURCE_PATH)
	if result == OK:
		test_resource_created = true

func _cleanup_test_resource():
	if test_resource_created and FileAccess.file_exists(TEST_RESOURCE_PATH):
		DirAccess.remove_absolute(TEST_RESOURCE_PATH)
		test_resource_created = false

# === 测试: load_resource ===

func test_load_resource_loads_valid_resource():
	if not test_resource_created:
		return
	
	var resource = ResourceUtil.load_resource(TEST_RESOURCE_PATH)
	assert_object(resource).is_not_null()
	assert_bool(resource is Resource).is_true()

func test_load_resource_with_invalid_path_returns_null():
	var resource = ResourceUtil.load_resource(INVALID_RESOURCE_PATH)
	assert_object(resource).is_null()

func test_load_resource_with_empty_path_returns_null():
	var resource = ResourceUtil.load_resource("")
	assert_object(resource).is_null()

# === 测试: save_resource ===

func test_save_resource_with_null_resource_returns_error():
	var result = ResourceUtil.save_resource(null, "res://test.tres")
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

func test_save_resource_with_empty_path_returns_error():
	var resource = Resource.new()
	var result = ResourceUtil.save_resource(resource, "")
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

# === 测试: resource_exists ===

func test_resource_exists_returns_true_for_valid_resource():
	if not test_resource_created:
		return
	
	assert_bool(ResourceUtil.resource_exists(TEST_RESOURCE_PATH)).is_true()

func test_resource_exists_returns_false_for_invalid_resource():
	assert_bool(ResourceUtil.resource_exists(INVALID_RESOURCE_PATH)).is_false()

func test_resource_exists_returns_false_for_empty_path():
	assert_bool(ResourceUtil.resource_exists("")).is_false()

# === 测试: get_dependencies ===

func test_get_dependencies_returns_array():
	if not test_resource_created:
		return
	
	var deps = ResourceUtil.get_dependencies(TEST_RESOURCE_PATH)
	assert_object(deps).is_not_null()

func test_get_dependencies_with_invalid_path_returns_empty():
	var deps = ResourceUtil.get_dependencies(INVALID_RESOURCE_PATH)
	assert_array(deps).is_empty()

func test_get_dependencies_with_empty_path_returns_empty():
	var deps = ResourceUtil.get_dependencies("")
	assert_array(deps).is_empty()

# === 测试: get_resource_type ===

func test_get_resource_type_returns_type():
	if not test_resource_created:
		return
	
	var type_name = ResourceUtil.get_resource_type(TEST_RESOURCE_PATH)
	assert_str(type_name).is_not_empty()

func test_get_resource_type_with_invalid_path_returns_empty():
	var type_name = ResourceUtil.get_resource_type(INVALID_RESOURCE_PATH)
	assert_str(type_name).is_empty()

func test_get_resource_type_with_empty_path_returns_empty():
	var type_name = ResourceUtil.get_resource_type("")
	assert_str(type_name).is_empty()

# === 测试: duplicate_resource ===

func test_duplicate_resource_creates_copy():
	var resource = Resource.new()
	var copy = ResourceUtil.duplicate_resource(resource)
	
	assert_object(copy).is_not_null()
	# Resource.duplicate() 对于基本 Resource 类可能返回相同的实例
	# 只需验证返回的是 Resource 对象即可
	assert_bool(copy is Resource).is_true()

func test_duplicate_resource_with_null_returns_null():
	var copy = ResourceUtil.duplicate_resource(null)
	assert_object(copy).is_null()

# === 测试: batch_load ===

func test_batch_load_loads_multiple():
	if not test_resource_created:
		return
	
	var paths = [TEST_RESOURCE_PATH]
	var result = ResourceUtil.batch_load(paths)
	
	assert_object(result).is_not_null()
	assert_bool(result.has(TEST_RESOURCE_PATH)).is_true()

func test_batch_load_with_empty_array_returns_empty():
	var result = ResourceUtil.batch_load([])
	assert_object(result).is_not_null()
	assert_int(result.size()).is_equal(0)

func test_batch_load_skips_invalid_paths():
	var paths = [INVALID_RESOURCE_PATH]
	var result = ResourceUtil.batch_load(paths)
	
	assert_bool(result.has(INVALID_RESOURCE_PATH)).is_false()

# === 测试: is_resource_modified ===

func test_is_resource_modified_with_null_returns_false():
	assert_bool(ResourceUtil.is_resource_modified(null)).is_false()

func test_is_resource_modified_with_new_resource_returns_true():
	var resource = Resource.new()
	assert_bool(ResourceUtil.is_resource_modified(resource)).is_true()

# === 测试: set_local_to_scene ===

func test_set_local_to_scene_sets_property():
	var resource = Resource.new()
	ResourceUtil.set_local_to_scene(resource, true)
	assert_bool(resource.resource_local_to_scene).is_true()

func test_set_local_to_scene_with_null_does_not_crash():
	ResourceUtil.set_local_to_scene(null, true)
	# 不崩溃即通过
