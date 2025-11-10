extends RefCounted

## 对象池工具类
## 提供对象池管理,优化频繁创建/销毁对象的性能
## 所有方法均为静态方法,无需实例化

## 对象池存储
static var _pools: Dictionary = {}

## 对象池ID计数器
static var _pool_id_counter: int = 0

## 创建对象池
## @param scene: PackedScene - 场景资源
## @param initial_size: int - 初始大小
## @param max_size: int - 最大大小
## @return String - 池ID
static func create_pool(scene: PackedScene, initial_size: int = 10, max_size: int = 100) -> String:
	if scene == null:
		push_error("Scene is null")
		return ""
	
	# 如果initial_size > max_size,交换值
	if initial_size > max_size:
		var temp = initial_size
		initial_size = max_size
		max_size = temp
	
	if initial_size < 0:
		initial_size = 10
	if max_size < 1:
		max_size = 100
	
	# 生成唯一池ID
	_pool_id_counter += 1
	var pool_id = "pool_%d" % _pool_id_counter
	
	# 创建池数据
	var pool = {
		"scene": scene,
		"max_size": max_size,
		"available": [],
		"in_use": []
	}
	
	# 预创建初始对象
	for i in range(initial_size):
		var obj = scene.instantiate()
		if obj:
			obj.set_meta("pool_id", pool_id)
			pool.available.append(obj)
	
	_pools[pool_id] = pool
	return pool_id

## 从池中获取对象
## @param pool_id: String - 池ID
## @return Node - 对象实例
static func get_object(pool_id: String) -> Node:
	if not _pools.has(pool_id):
		push_warning("Pool not found: " + pool_id)
		return null
	
	var pool = _pools[pool_id]
	var obj: Node = null
	
	# 优先从可用池获取
	if pool.available.size() > 0:
		obj = pool.available.pop_back()
	else:
		# 如果没有可用对象且未达上限,创建新对象
		var total_size = pool.available.size() + pool.in_use.size()
		if total_size < pool.max_size:
			obj = pool.scene.instantiate()
			if obj:
				obj.set_meta("pool_id", pool_id)
		else:
			push_warning("Pool is full: " + pool_id)
			return null
	
	if obj:
		pool.in_use.append(obj)
		# 重置对象状态
		if obj.has_method("reset"):
			obj.reset()
	
	return obj

## 归还对象到池
## @param pool_id: String - 池ID
## @param object: Node - 对象实例
static func return_object(pool_id: String, object: Node) -> void:
	if object == null:
		return
	
	if not _pools.has(pool_id):
		push_warning("Pool not found: " + pool_id)
		return
	
	var pool = _pools[pool_id]
	
	# 从使用中列表移除
	var index = pool.in_use.find(object)
	if index != -1:
		pool.in_use.remove_at(index)
	
	# 如果对象在场景树中,移除它
	if object.get_parent():
		object.get_parent().remove_child(object)
	
	# 添加到可用列表
	if pool.available.find(object) == -1:
		pool.available.append(object)

## 清空对象池
## @param pool_id: String - 池ID
static func clear_pool(pool_id: String) -> void:
	if not _pools.has(pool_id):
		return
	
	var pool = _pools[pool_id]
	
	# 释放所有可用对象
	for obj in pool.available:
		if obj and is_instance_valid(obj):
			obj.queue_free()
	
	# 释放所有使用中对象
	for obj in pool.in_use:
		if obj and is_instance_valid(obj):
			if obj.get_parent():
				obj.get_parent().remove_child(obj)
			obj.queue_free()
	
	pool.available.clear()
	pool.in_use.clear()

## 获取池当前大小
## @param pool_id: String - 池ID
## @return int - 总大小
static func get_pool_size(pool_id: String) -> int:
	if not _pools.has(pool_id):
		return 0
	
	var pool = _pools[pool_id]
	return pool.available.size() + pool.in_use.size()

## 获取可用对象数
## @param pool_id: String - 池ID
## @return int - 可用数量
static func get_available_count(pool_id: String) -> int:
	if not _pools.has(pool_id):
		return 0
	
	var pool = _pools[pool_id]
	return pool.available.size()

## 预热对象池
## @param pool_id: String - 池ID
## @param count: int - 预创建数量
static func prewarm(pool_id: String, count: int) -> void:
	if not _pools.has(pool_id):
		return
	
	if count <= 0:
		return
	
	var pool = _pools[pool_id]
	var current_size = pool.available.size() + pool.in_use.size()
	var create_count = min(count, pool.max_size - current_size)
	
	for i in range(create_count):
		var obj = pool.scene.instantiate()
		if obj:
			obj.set_meta("pool_id", pool_id)
			pool.available.append(obj)

## 销毁对象池
## @param pool_id: String - 池ID
static func destroy_pool(pool_id: String) -> void:
	if not _pools.has(pool_id):
		return
	
	clear_pool(pool_id)
	_pools.erase(pool_id)

## 获取所有池的ID列表
## @return Array - 池ID数组
static func get_all_pool_ids() -> Array:
	return _pools.keys()

## 获取池的统计信息
## @param pool_id: String - 池ID
## @return Dictionary - 统计信息
static func get_pool_stats(pool_id: String) -> Dictionary:
	if not _pools.has(pool_id):
		return {}
	
	var pool = _pools[pool_id]
	return {
		"total": pool.available.size() + pool.in_use.size(),
		"available": pool.available.size(),
		"in_use": pool.in_use.size(),
		"max_size": pool.max_size
	}
