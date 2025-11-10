extends RefCounted

## 节点工具类
## 提供节点查找、遍历、属性操作、安全操作等常用功能
## 所有方法均为静态方法,无需实例化

## 安全获取节点,如果节点无效返回 null
## @param node: Node - 待检查的节点
## @return Node - 有效节点或 null
static func safe_node(node: Variant) -> Node:
	if node == null or not is_instance_valid(node):
		return null
	if node is Node:
		return node
	return null

## 查找节点的第一个类型匹配的子节点
## @param parent: Node - 父节点
## @param type: Variant - 类型(Class或字符串)
## @param recursive: bool - 是否递归查找
## @return Node - 找到的节点或 null
static func find_child_by_type(parent: Node, type: Variant, recursive: bool = false) -> Node:
	if safe_node(parent) == null:
		return null
	
	for child in parent.get_children():
		if _is_type_match(child, type):
			return child
		if recursive:
			var result = find_child_by_type(child, type, true)
			if result != null:
				return result
	
	return null

## 查找节点的所有类型匹配的子节点
## @param parent: Node - 父节点
## @param type: Variant - 类型(Class或字符串)
## @param recursive: bool - 是否递归查找
## @return Array[Node] - 找到的节点数组
static func find_children_by_type(parent: Node, type: Variant, recursive: bool = false) -> Array[Node]:
	var result: Array[Node] = []
	if safe_node(parent) == null:
		return result
	
	for child in parent.get_children():
		if _is_type_match(child, type):
			result.append(child)
		if recursive:
			result.append_array(find_children_by_type(child, type, true))
	
	return result

## 查找节点的第一个匹配名称的子节点
## @param parent: Node - 父节点
## @param node_name: String - 节点名称
## @param recursive: bool - 是否递归查找
## @return Node - 找到的节点或 null
static func find_child_by_name(parent: Node, node_name: String, recursive: bool = false) -> Node:
	if safe_node(parent) == null or node_name.is_empty():
		return null
	
	for child in parent.get_children():
		if child.name == node_name:
			return child
		if recursive:
			var result = find_child_by_name(child, node_name, true)
			if result != null:
				return result
	
	return null

## 查找节点的所有匹配名称的子节点
## @param parent: Node - 父节点
## @param node_name: String - 节点名称
## @param recursive: bool - 是否递归查找
## @return Array[Node] - 找到的节点数组
static func find_children_by_name(parent: Node, node_name: String, recursive: bool = false) -> Array[Node]:
	var result: Array[Node] = []
	if safe_node(parent) == null or node_name.is_empty():
		return result
	
	for child in parent.get_children():
		if child.name == node_name:
			result.append(child)
		if recursive:
			result.append_array(find_children_by_name(child, node_name, true))
	
	return result

## 查找节点的第一个匹配组的子节点
## @param parent: Node - 父节点
## @param group_name: String - 组名
## @param recursive: bool - 是否递归查找
## @return Node - 找到的节点或 null
static func find_child_by_group(parent: Node, group_name: String, recursive: bool = false) -> Node:
	if safe_node(parent) == null or group_name.is_empty():
		return null
	
	for child in parent.get_children():
		if child.is_in_group(group_name):
			return child
		if recursive:
			var result = find_child_by_group(child, group_name, true)
			if result != null:
				return result
	
	return null

## 查找节点的所有匹配组的子节点
## @param parent: Node - 父节点
## @param group_name: String - 组名
## @param recursive: bool - 是否递归查找
## @return Array[Node] - 找到的节点数组
static func find_children_by_group(parent: Node, group_name: String, recursive: bool = false) -> Array[Node]:
	var result: Array[Node] = []
	if safe_node(parent) == null or group_name.is_empty():
		return result
	
	for child in parent.get_children():
		if child.is_in_group(group_name):
			result.append(child)
		if recursive:
			result.append_array(find_children_by_group(child, group_name, true))
	
	return result

## 获取节点的所有祖先节点
## @param node: Node - 节点
## @return Array[Node] - 祖先节点数组(从父节点到根节点)
static func get_ancestors(node: Node) -> Array[Node]:
	var result: Array[Node] = []
	if safe_node(node) == null:
		return result
	
	var current = node.get_parent()
	while current != null:
		result.append(current)
		current = current.get_parent()
	
	return result

## 获取节点的完整路径(名称数组)
## @param node: Node - 节点
## @return Array[String] - 节点路径数组
static func get_path_array(node: Node) -> Array[String]:
	var result: Array[String] = []
	if safe_node(node) == null:
		return result
	
	var current = node
	while current != null:
		result.push_front(current.name)
		current = current.get_parent()
	
	return result

## 安全释放节点
## @param node: Node - 待释放的节点
static func safe_free(node: Variant) -> void:
	var valid_node = safe_node(node)
	if valid_node != null:
		valid_node.queue_free()

## 安全移除节点的所有子节点
## @param parent: Node - 父节点
## @param immediate: bool - 是否立即释放(默认true,使用free(),false使用queue_free())
static func remove_all_children(parent: Node, immediate: bool = true) -> void:
	if safe_node(parent) == null:
		return
	
	# 使用复制数组避免在迭代时修改原数组
	var children = parent.get_children().duplicate()
	for child in children:
		parent.remove_child(child)
		if immediate:
			child.free()
		else:
			child.queue_free()

## 设置节点的可见性(递归)
## @param node: Node - 节点
## @param visible: bool - 是否可见
## @param recursive: bool - 是否递归设置
static func set_visible_recursive(node: Node, visible: bool, recursive: bool = true) -> void:
	if safe_node(node) == null:
		return
	
	if node is CanvasItem:
		node.visible = visible
	elif node is Node3D:
		node.visible = visible
	
	if recursive:
		for child in node.get_children():
			set_visible_recursive(child, visible, true)

## 设置节点的处理状态(递归)
## @param node: Node - 节点
## @param enabled: bool - 是否启用
## @param recursive: bool - 是否递归设置
static func set_process_recursive(node: Node, enabled: bool, recursive: bool = true) -> void:
	if safe_node(node) == null:
		return
	
	node.set_process(enabled)
	node.set_physics_process(enabled)
	
	if recursive:
		for child in node.get_children():
			set_process_recursive(child, enabled, true)

## 克隆节点(包含子节点)
## @param node: Node - 源节点
## @return Node - 克隆的节点或 null
static func clone_node(node: Node) -> Node:
	if safe_node(node) == null:
		return null
	
	# Godot 4.x 使用标志位参数
	return node.duplicate(Node.DUPLICATE_SIGNALS | Node.DUPLICATE_GROUPS | Node.DUPLICATE_SCRIPTS)

## 获取节点的深度(相对于根节点)
## @param node: Node - 节点
## @return int - 深度(根节点为0,-1表示无效节点)
static func get_depth(node: Node) -> int:
	if safe_node(node) == null:
		return -1
	
	var depth = 0
	var current = node.get_parent()
	while current != null:
		depth += 1
		current = current.get_parent()
	
	return depth

## 判断是否为祖先节点
## @param ancestor: Node - 可能的祖先节点
## @param descendant: Node - 后代节点
## @return bool - 是否为祖先
static func is_ancestor_of(ancestor: Node, descendant: Node) -> bool:
	if safe_node(ancestor) == null or safe_node(descendant) == null:
		return false
	
	var current = descendant.get_parent()
	while current != null:
		if current == ancestor:
			return true
		current = current.get_parent()
	
	return false

## 获取两个节点的最近公共祖先
## @param node1: Node - 节点1
## @param node2: Node - 节点2
## @return Node - 最近公共祖先或 null
static func get_common_ancestor(node1: Node, node2: Node) -> Node:
	if safe_node(node1) == null or safe_node(node2) == null:
		return null
	
	var ancestors1 = get_ancestors(node1)
	ancestors1.push_front(node1)
	
	var current = node2
	while current != null:
		if current in ancestors1:
			return current
		current = current.get_parent()
	
	return null

## 私有方法: 检查类型是否匹配
static func _is_type_match(node: Node, type: Variant) -> bool:
	if type is String:
		return node.get_class() == type or node.is_class(type)
	else:
		return is_instance_of(node, type)

## 安全获取节点,失败时返回 null 而不抛出错误
## @param from: Variant - 起始节点
## @param path: Variant - 节点路径(NodePath 或 String)
## @return Node - 目标节点或 null
static func safe_get_node(from: Variant, path: Variant) -> Node:
	var from_node = safe_node(from)
	if from_node == null:
		return null
	
	if path == null:
		return null
	
	var node_path: NodePath
	if path is String:
		if path.is_empty():
			return null
		node_path = NodePath(path)
	elif path is NodePath:
		if path.is_empty():
			return null
		node_path = path
	else:
		return null
	
	if not from_node.has_node(node_path):
		return null
	
	return from_node.get_node(node_path)

## 获取节点的所有子节点(可选择递归)
## @param parent: Variant - 父节点
## @param recursive: bool - 是否递归获取,默认 false
## @return Array[Node] - 子节点数组
static func get_all_children(parent: Variant, recursive: bool = false) -> Array[Node]:
	var result: Array[Node] = []
	var parent_node = safe_node(parent)
	if parent_node == null:
		return result
	
	for child in parent_node.get_children():
		result.append(child)
		if recursive:
			result.append_array(get_all_children(child, true))
	
	return result

## 批量设置多个节点的可见性
## @param nodes: Variant - 节点数组
## @param visible: bool - 可见性
static func batch_set_visible(nodes: Variant, visible: bool) -> void:
	if nodes == null:
		return
	
	if not nodes is Array:
		return
	
	for node in nodes:
		var valid_node = safe_node(node)
		if valid_node == null:
			continue
		
		if valid_node is CanvasItem:
			valid_node.visible = visible
		elif valid_node is Node3D:
			valid_node.visible = visible

## 批量释放多个节点
## @param nodes: Variant - 节点数组
static func batch_queue_free(nodes: Variant) -> void:
	if nodes == null:
		return
	
	if not nodes is Array:
		return
	
	for node in nodes:
		var valid_node = safe_node(node)
		if valid_node != null:
			valid_node.queue_free()
