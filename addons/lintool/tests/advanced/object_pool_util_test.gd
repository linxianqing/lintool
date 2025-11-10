extends GdUnitTestSuite

# ObjectPoolUtil 工具类测试套件
# 测试覆盖: 对象池创建、获取、归还、管理等功能

const ObjectPoolUtil = preload("res://addons/lintool/advanced/object_pool_util.gd")

var test_scene: PackedScene
var pool_id: String

func before_test():
	# 创建测试场景
	test_scene = PackedScene.new()
	var node = Node2D.new()
	test_scene.pack(node)

func after_test():
	# 清理测试池
	if not pool_id.is_empty():
		ObjectPoolUtil.destroy_pool(pool_id)

# === 测试: create_pool ===

func test_create_pool_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	assert_str(pool_id).is_not_empty()

func test_create_pool_null_scene():
	pool_id = ObjectPoolUtil.create_pool(null, 5, 20)
	assert_str(pool_id).is_empty()

func test_create_pool_swap_sizes():
	# initial_size > max_size应该交换
	pool_id = ObjectPoolUtil.create_pool(test_scene, 50, 10)
	assert_str(pool_id).is_not_empty()
	
	var size = ObjectPoolUtil.get_pool_size(pool_id)
	assert_int(size).is_less_equal(10)

func test_create_pool_negative_sizes():
	pool_id = ObjectPoolUtil.create_pool(test_scene, -5, -20)
	assert_str(pool_id).is_not_empty()

# === 测试: get_object ===

func test_get_object_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	var obj = ObjectPoolUtil.get_object(pool_id)
	
	assert_object(obj).is_not_null()
	
	if obj:
		obj.queue_free()

func test_get_object_invalid_pool():
	var obj = ObjectPoolUtil.get_object("invalid_pool")
	assert_object(obj).is_null()

func test_get_object_multiple():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 3, 10)
	
	var obj1 = ObjectPoolUtil.get_object(pool_id)
	var obj2 = ObjectPoolUtil.get_object(pool_id)
	var obj3 = ObjectPoolUtil.get_object(pool_id)
	
	assert_object(obj1).is_not_null()
	assert_object(obj2).is_not_null()
	assert_object(obj3).is_not_null()
	
	if obj1: obj1.queue_free()
	if obj2: obj2.queue_free()
	if obj3: obj3.queue_free()

# === 测试: return_object ===

func test_return_object_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	var obj = ObjectPoolUtil.get_object(pool_id)
	
	var available_before = ObjectPoolUtil.get_available_count(pool_id)
	ObjectPoolUtil.return_object(pool_id, obj)
	var available_after = ObjectPoolUtil.get_available_count(pool_id)
	
	assert_int(available_after).is_greater(available_before)

func test_return_object_null():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	ObjectPoolUtil.return_object(pool_id, null)
	# 不应崩溃

func test_return_object_invalid_pool():
	var obj = Node.new()
	ObjectPoolUtil.return_object("invalid_pool", obj)
	obj.queue_free()
	# 不应崩溃

# === 测试: clear_pool ===

func test_clear_pool_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	ObjectPoolUtil.clear_pool(pool_id)
	
	var size = ObjectPoolUtil.get_pool_size(pool_id)
	assert_int(size).is_equal(0)

func test_clear_pool_invalid():
	ObjectPoolUtil.clear_pool("invalid_pool")
	# 不应崩溃

# === 测试: get_pool_size ===

func test_get_pool_size_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	var size = ObjectPoolUtil.get_pool_size(pool_id)
	
	assert_int(size).is_greater_equal(0)

func test_get_pool_size_invalid():
	var size = ObjectPoolUtil.get_pool_size("invalid_pool")
	assert_int(size).is_equal(0)

# === 测试: get_available_count ===

func test_get_available_count_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	var count = ObjectPoolUtil.get_available_count(pool_id)
	
	assert_int(count).is_greater_equal(0)

func test_get_available_count_after_get():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	var count_before = ObjectPoolUtil.get_available_count(pool_id)
	
	var obj = ObjectPoolUtil.get_object(pool_id)
	var count_after = ObjectPoolUtil.get_available_count(pool_id)
	
	assert_int(count_after).is_less(count_before)
	
	if obj: obj.queue_free()

# === 测试: prewarm ===

func test_prewarm_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 2, 20)
	var size_before = ObjectPoolUtil.get_pool_size(pool_id)
	
	ObjectPoolUtil.prewarm(pool_id, 5)
	var size_after = ObjectPoolUtil.get_pool_size(pool_id)
	
	assert_int(size_after).is_greater(size_before)

func test_prewarm_zero_count():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 2, 20)
	ObjectPoolUtil.prewarm(pool_id, 0)
	# 不应崩溃

func test_prewarm_invalid_pool():
	ObjectPoolUtil.prewarm("invalid_pool", 5)
	# 不应崩溃

# === 测试: destroy_pool ===

func test_destroy_pool_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	ObjectPoolUtil.destroy_pool(pool_id)
	
	var size = ObjectPoolUtil.get_pool_size(pool_id)
	assert_int(size).is_equal(0)
	
	pool_id = ""  # 避免after_test重复清理

func test_destroy_pool_invalid():
	ObjectPoolUtil.destroy_pool("invalid_pool")
	# 不应崩溃

# === 测试: get_all_pool_ids ===

func test_get_all_pool_ids_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	var ids = ObjectPoolUtil.get_all_pool_ids()
	
	assert_array(ids).is_not_empty()
	assert_array(ids).contains([pool_id])

# === 测试: get_pool_stats ===

func test_get_pool_stats_basic():
	pool_id = ObjectPoolUtil.create_pool(test_scene, 5, 20)
	var stats = ObjectPoolUtil.get_pool_stats(pool_id)
	
	assert_dict(stats).is_not_empty()
	assert_dict(stats).contains_keys(["total", "available", "in_use", "max_size"])

func test_get_pool_stats_invalid():
	var stats = ObjectPoolUtil.get_pool_stats("invalid_pool")
	assert_dict(stats).is_empty()

# === 综合测试: 完整对象池流程 ===

func test_complete_pool_lifecycle():
	# 创建池
	pool_id = ObjectPoolUtil.create_pool(test_scene, 3, 10)
	assert_str(pool_id).is_not_empty()
	
	# 预热
	ObjectPoolUtil.prewarm(pool_id, 5)
	var stats = ObjectPoolUtil.get_pool_stats(pool_id)
	assert_int(stats.total).is_greater_equal(5)
	
	# 获取对象
	var obj1 = ObjectPoolUtil.get_object(pool_id)
	var obj2 = ObjectPoolUtil.get_object(pool_id)
	assert_object(obj1).is_not_null()
	assert_object(obj2).is_not_null()
	
	# 归还对象
	ObjectPoolUtil.return_object(pool_id, obj1)
	ObjectPoolUtil.return_object(pool_id, obj2)
	
	# 清空池
	ObjectPoolUtil.clear_pool(pool_id)
	assert_int(ObjectPoolUtil.get_pool_size(pool_id)).is_equal(0)
	
	# 销毁池
	ObjectPoolUtil.destroy_pool(pool_id)
	pool_id = ""
