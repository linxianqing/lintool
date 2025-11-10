extends RefCounted

## 场景工具类
## 提供场景加载、实例化、切换、预加载等常用功能
## 所有方法均为静态方法,无需实例化

## 加载场景资源
## @param path: String - 场景路径
## @return PackedScene - 场景资源或 null
static func load_scene(path: String) -> PackedScene:
	if path.is_empty():
		return null
	
	if not ResourceLoader.exists(path):
		push_error("Scene not found: " + path)
		return null
	
	var scene = ResourceLoader.load(path)
	if scene is PackedScene:
		return scene
	
	push_error("Resource is not a PackedScene: " + path)
	return null

## 实例化场景
## @param scene: PackedScene - 场景资源
## @return Node - 实例化的节点或 null
static func instantiate_scene(scene: PackedScene) -> Node:
	if scene == null:
		return null
	
	return scene.instantiate()

## 加载并实例化场景
## @param path: String - 场景路径
## @return Node - 实例化的节点或 null
static func load_and_instantiate(path: String) -> Node:
	var scene = load_scene(path)
	if scene == null:
		return null
	
	return instantiate_scene(scene)

## 切换场景(使用SceneTree)
## @param tree: SceneTree - 场景树
## @param path: String - 新场景路径
## @return Error - 错误代码
static func change_scene(tree: SceneTree, path: String) -> Error:
	if tree == null:
		push_error("SceneTree is null")
		return ERR_INVALID_PARAMETER
	
	if path.is_empty():
		push_error("Scene path is empty")
		return ERR_INVALID_PARAMETER
	
	return tree.change_scene_to_file(path)

## 切换到已加载的场景
## @param tree: SceneTree - 场景树
## @param scene: PackedScene - 场景资源
## @return Error - 错误代码
static func change_scene_to_packed(tree: SceneTree, scene: PackedScene) -> Error:
	if tree == null:
		push_error("SceneTree is null")
		return ERR_INVALID_PARAMETER
	
	if scene == null:
		push_error("PackedScene is null")
		return ERR_INVALID_PARAMETER
	
	return tree.change_scene_to_packed(scene)

## 保存场景到文件
## @param node: Node - 要保存的节点
## @param path: String - 保存路径
## @return Error - 错误代码
static func save_scene(node: Node, path: String) -> Error:
	if node == null:
		push_error("Node is null")
		return ERR_INVALID_PARAMETER
	
	if path.is_empty():
		push_error("Save path is empty")
		return ERR_INVALID_PARAMETER
	
	var packed_scene = PackedScene.new()
	var result = packed_scene.pack(node)
	
	if result != OK:
		push_error("Failed to pack scene")
		return result
	
	return ResourceSaver.save(packed_scene, path)

## 重新加载当前场景
## @param tree: SceneTree - 场景树
## @return Error - 错误代码
static func reload_current_scene(tree: SceneTree) -> Error:
	if tree == null:
		push_error("SceneTree is null")
		return ERR_INVALID_PARAMETER
	
	return tree.reload_current_scene()

## 获取当前场景的根节点
## @param tree: SceneTree - 场景树
## @return Node - 当前场景根节点或 null
static func get_current_scene(tree: SceneTree) -> Node:
	if tree == null:
		return null
	
	return tree.current_scene

## 设置当前场景
## @param tree: SceneTree - 场景树
## @param scene: Node - 新场景根节点
static func set_current_scene(tree: SceneTree, scene: Node) -> void:
	if tree == null or scene == null:
		return
	
	tree.current_scene = scene

## 预加载场景资源(用于编译时)
## @param path: String - 场景路径
## @return PackedScene - 场景资源或 null
## 注意: 此方法仅在编辑器中有效,运行时请使用 load_scene
static func preload_scene(path: String) -> PackedScene:
	if path.is_empty():
		return null
	
	# 运行时preload无法使用,直接用load
	return load(path) as PackedScene

## 检查场景文件是否存在
## @param path: String - 场景路径
## @return bool - 是否存在
static func scene_exists(path: String) -> bool:
	if path.is_empty():
		return false
	
	return ResourceLoader.exists(path)

## 获取场景的依赖资源
## @param path: String - 场景路径
## @return Array[String] - 依赖资源路径数组
static func get_scene_dependencies(path: String) -> Array[String]:
	var result: Array[String] = []
	
	if path.is_empty() or not scene_exists(path):
		return result
	
	var deps = ResourceLoader.get_dependencies(path)
	result.assign(deps)
	
	return result

## 检查场景是否有未保存的修改
## @param scene: Node - 场景节点
## @return bool - 是否有未保存的修改
static func has_unsaved_changes(scene: Node) -> bool:
	if scene == null:
		return false
	
	return scene.scene_file_path.is_empty()

## 获取场景的文件路径
## @param scene: Node - 场景节点
## @return String - 场景文件路径
static func get_scene_path(scene: Node) -> String:
	if scene == null:
		return ""
	
	return scene.scene_file_path

## 创建空场景
## @return Node - 空的根节点
static func create_empty_scene() -> Node:
	return Node.new()

## 添加子场景到父节点
## @param parent: Node - 父节点
## @param scene_path: String - 子场景路径
## @param add_as_child: bool - 是否添加为子节点
## @return Node - 实例化的子场景或 null
static func add_child_scene(parent: Node, scene_path: String, add_as_child: bool = true) -> Node:
	if parent == null or scene_path.is_empty():
		return null
	
	var instance = load_and_instantiate(scene_path)
	if instance == null:
		return null
	
	if add_as_child:
		parent.add_child(instance)
	
	return instance

## 替换节点为场景实例
## @param target: Node - 要替换的节点
## @param scene_path: String - 新场景路径
## @return Node - 新的场景实例或 null
static func replace_with_scene(target: Node, scene_path: String) -> Node:
	if target == null or scene_path.is_empty():
		return null
	
	var parent = target.get_parent()
	if parent == null:
		return null
	
	var instance = load_and_instantiate(scene_path)
	if instance == null:
		return null
	
	var index = target.get_index()
	parent.remove_child(target)
	parent.add_child(instance)
	parent.move_child(instance, index)
	target.queue_free()
	
	return instance

## 批量预加载场景
## @param paths: Array[String] - 场景路径数组
## @return Dictionary - 路径到PackedScene的映射
static func batch_load_scenes(paths: Array) -> Dictionary:
	var result = {}
	
	for path in paths:
		if path is String and not path.is_empty():
			var scene = load_scene(path)
			if scene != null:
				result[path] = scene
	
	return result

## 获取场景的根节点类型
## @param scene: PackedScene - 场景资源
## @return String - 根节点类型名称
static func get_scene_root_type(scene: PackedScene) -> String:
	if scene == null:
		return ""
	
	var state = scene.get_state()
	if state.get_node_count() > 0:
		return state.get_node_type(0)
	
	return ""
