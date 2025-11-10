extends RefCounted

## 资源工具类
## 提供资源加载、保存、管理、预加载等常用功能
## 所有方法均为静态方法,无需实例化

## 加载资源
## @param path: String - 资源路径
## @return Resource - 资源对象或 null
static func load_resource(path: String) -> Resource:
	if path.is_empty():
		return null
	
	if not ResourceLoader.exists(path):
		push_error("Resource not found: " + path)
		return null
	
	return ResourceLoader.load(path)

## 异步加载资源
## @param path: String - 资源路径
## @param type_hint: String - 类型提示
## @param use_sub_threads: bool - 是否使用子线程
## @return Error - 错误代码
static func load_resource_async(path: String, type_hint: String = "", use_sub_threads: bool = false) -> Error:
	if path.is_empty():
		return ERR_INVALID_PARAMETER
	
	return ResourceLoader.load_threaded_request(path, type_hint, use_sub_threads)

## 获取异步加载进度
## @param path: String - 资源路径
## @return Array - [进度数组, 状态]
static func get_load_progress(path: String) -> Array:
	if path.is_empty():
		return [[], ResourceLoader.THREAD_LOAD_INVALID_RESOURCE]
	
	var progress = []
	var status = ResourceLoader.load_threaded_get_status(path, progress)
	return [progress, status]

## 获取异步加载的资源
## @param path: String - 资源路径
## @return Resource - 资源对象或 null
static func get_loaded_resource(path: String) -> Resource:
	if path.is_empty():
		return null
	
	return ResourceLoader.load_threaded_get(path)

## 保存资源
## @param resource: Resource - 资源对象
## @param path: String - 保存路径
## @param flags: int - 保存标志
## @return Error - 错误代码
static func save_resource(resource: Resource, path: String, flags: int = 0) -> Error:
	if resource == null:
		push_error("Resource is null")
		return ERR_INVALID_PARAMETER
	
	if path.is_empty():
		push_error("Save path is empty")
		return ERR_INVALID_PARAMETER
	
	return ResourceSaver.save(resource, path, flags)

## 检查资源是否存在
## @param path: String - 资源路径
## @return bool - 是否存在
static func resource_exists(path: String) -> bool:
	if path.is_empty():
		return false
	
	return ResourceLoader.exists(path)

## 获取资源的依赖列表
## @param path: String - 资源路径
## @return Array[String] - 依赖路径数组
static func get_dependencies(path: String) -> Array[String]:
	var result: Array[String] = []
	
	if path.is_empty() or not resource_exists(path):
		return result
	
	var deps = ResourceLoader.get_dependencies(path)
	result.assign(deps)
	
	return result

## 获取识别给定资源的类型
## @param path: String - 资源路径
## @return String - 资源类型
static func get_resource_type(path: String) -> String:
	if path.is_empty() or not resource_exists(path):
		return ""
	
	# Godot 4.x 中没有直接获取类型的API，需要加载资源后检查
	var resource = load_resource(path)
	if resource == null:
		return ""
	
	return resource.get_class()

## 重新加载资源
## @param resource: Resource - 资源对象
## @return Error - 错误代码
static func reload_resource(resource: Resource) -> Error:
	if resource == null:
		return ERR_INVALID_PARAMETER
	
	var path = resource.resource_path
	if path.is_empty():
		return ERR_INVALID_PARAMETER
	
	var reloaded = load_resource(path)
	if reloaded == null:
		return ERR_FILE_CANT_OPEN
	
	resource.take_over_path(path)
	return OK

## 复制资源
## @param resource: Resource - 源资源
## @param deep: bool - 是否深拷贝
## @return Resource - 复制的资源或 null
static func duplicate_resource(resource: Resource, deep: bool = false) -> Resource:
	if resource == null:
		return null
	
	return resource.duplicate(deep)

## 批量加载资源
## @param paths: Array[String] - 资源路径数组
## @return Dictionary - 路径到资源的映射
static func batch_load(paths: Array) -> Dictionary:
	var result = {}
	
	for path in paths:
		if path is String and not path.is_empty():
			var res = load_resource(path)
			if res != null:
				result[path] = res
	
	return result

## 获取资源的UID
## @param path: String - 资源路径
## @return int - 资源UID，失败返回-1
static func get_resource_uid(path: String) -> int:
	if path.is_empty():
		return -1
	
	return ResourceUID.text_to_id(path)

## 通过UID获取资源路径
## @param uid: int - 资源UID
## @return String - 资源路径
static func get_path_by_uid(uid: int) -> String:
	if uid < 0:
		return ""
	
	return ResourceUID.get_id_path(uid)

## 清理未使用的资源
## 注意：这只是一个辅助方法，实际清理由引擎自动完成
static func clear_cache() -> void:
	# Godot 4.x 中资源缓存由引擎管理
	# 可以手动触发垃圾回收
	pass

## 检查资源是否被修改
## @param resource: Resource - 资源对象
## @return bool - 是否被修改
static func is_resource_modified(resource: Resource) -> bool:
	if resource == null:
		return false
	
	# 检查资源路径是否为空（新创建的资源）
	return resource.resource_path.is_empty()

## 设置资源本地到场景
## @param resource: Resource - 资源对象
## @param enable: bool - 是否启用本地到场景
static func set_local_to_scene(resource: Resource, enable: bool) -> void:
	if resource == null:
		return
	
	resource.resource_local_to_scene = enable

## 获取所有已加载的资源列表
## @param type: String - 资源类型过滤（空字符串表示所有类型）
## @return Array[Resource] - 资源数组
static func get_loaded_resources(type: String = "") -> Array[Resource]:
	var result: Array[Resource] = []
	
	# Godot 4.x 没有直接的API获取所有已加载资源
	# 这里返回空数组，实际使用时需要自行维护资源列表
	
	return result
