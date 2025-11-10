extends RefCounted

## 信号工具类
## 提供信号连接、断开、发射、管理等常用功能
## 所有方法均为静态方法,无需实例化

## 安全连接信号
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @param target: Object - 目标对象
## @param method_name: String - 回调方法名
## @param flags: int - 连接标志
## @return Error - 错误代码
static func safe_connect(source: Object, signal_name: String, target: Callable, flags: int = 0) -> Error:
	if source == null or not is_instance_valid(source):
		push_error("Source object is null or invalid")
		return ERR_INVALID_PARAMETER
	
	if signal_name.is_empty():
		push_error("Signal name is empty")
		return ERR_INVALID_PARAMETER
	
	if not source.has_signal(signal_name):
		push_error("Signal '" + signal_name + "' not found in source object")
		return ERR_INVALID_PARAMETER
	
	# 如果已经连接，先断开
	if source.is_connected(signal_name, target):
		source.disconnect(signal_name, target)
	
	return source.connect(signal_name, target, flags)

## 安全断开信号
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @param target: Callable - 目标回调
static func safe_disconnect(source: Object, signal_name: String, target: Callable) -> void:
	if source == null or not is_instance_valid(source):
		return
	
	if signal_name.is_empty():
		return
	
	if source.is_connected(signal_name, target):
		source.disconnect(signal_name, target)

## 检查信号是否已连接
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @param target: Callable - 目标回调
## @return bool - 是否已连接
static func is_signal_connected(source: Object, signal_name: String, target: Callable) -> bool:
	if source == null or not is_instance_valid(source):
		return false
	
	if signal_name.is_empty():
		return false
	
	return source.is_connected(signal_name, target)

## 断开对象的所有信号连接
## @param obj: Object - 对象
## @param signal_name: String - 信号名称（空表示所有信号）
static func disconnect_all(obj: Object, signal_name: String = "") -> void:
	if obj == null or not is_instance_valid(obj):
		return
	
	if signal_name.is_empty():
		# 断开所有信号
		for sig in obj.get_signal_list():
			var connections = obj.get_signal_connection_list(sig.name)
			for conn in connections:
				if obj.is_connected(sig.name, conn.callable):
					obj.disconnect(sig.name, conn.callable)
	else:
		# 断开指定信号
		if obj.has_signal(signal_name):
			var connections = obj.get_signal_connection_list(signal_name)
			for conn in connections:
				if obj.is_connected(signal_name, conn.callable):
					obj.disconnect(signal_name, conn.callable)

## 获取信号的连接数量
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @return int - 连接数量
static func get_connection_count(source: Object, signal_name: String) -> int:
	if source == null or not is_instance_valid(source):
		return 0
	
	if signal_name.is_empty() or not source.has_signal(signal_name):
		return 0
	
	return source.get_signal_connection_list(signal_name).size()

## 获取对象的所有信号名称
## @param obj: Object - 对象
## @return Array[String] - 信号名称数组
static func get_signal_names(obj: Object) -> Array[String]:
	var result: Array[String] = []
	
	if obj == null or not is_instance_valid(obj):
		return result
	
	for sig in obj.get_signal_list():
		result.append(sig.name)
	
	return result

## 检查对象是否有指定信号
## @param obj: Object - 对象
## @param signal_name: String - 信号名称
## @return bool - 是否有该信号
static func check_has_signal(obj: Object, signal_name: String) -> bool:
	if obj == null or not is_instance_valid(obj):
		return false
	
	if signal_name.is_empty():
		return false
	
	return obj.has_signal(signal_name)

## 延迟连接信号（下一帧）
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @param target: Callable - 目标回调
## @param flags: int - 连接标志
## @return Error - 错误代码
static func deferred_connect(source: Object, signal_name: String, target: Callable, flags: int = 0) -> Error:
	return safe_connect(source, signal_name, target, flags | CONNECT_DEFERRED)

## 一次性连接（触发后自动断开）
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @param target: Callable - 目标回调
## @param flags: int - 连接标志
## @return Error - 错误代码
static func connect_once(source: Object, signal_name: String, target: Callable, flags: int = 0) -> Error:
	return safe_connect(source, signal_name, target, flags | CONNECT_ONE_SHOT)

## 获取信号的所有连接信息
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @return Array - 连接信息数组
static func get_connections(source: Object, signal_name: String) -> Array:
	if source == null or not is_instance_valid(source):
		return []
	
	if signal_name.is_empty() or not source.has_signal(signal_name):
		return []
	
	return source.get_signal_connection_list(signal_name)

## 批量连接信号
## @param connections: Array - 连接配置数组 [{source, signal, target, method, flags}]
## @return int - 成功连接的数量
static func batch_connect(connections: Array) -> int:
	var success_count = 0
	
	for conn in connections:
		if not conn is Dictionary:
			continue
		
		if not conn.has("source") or not conn.has("signal") or not conn.has("target"):
			continue
		
		var flags = conn.get("flags", 0)
		var result = safe_connect(conn.source, conn.signal, conn.target, flags)
		
		if result == OK:
			success_count += 1
	
	return success_count

## 批量断开信号
## @param connections: Array - 连接配置数组 [{source, signal, target}]
static func batch_disconnect(connections: Array) -> void:
	for conn in connections:
		if not conn is Dictionary:
			continue
		
		if not conn.has("source") or not conn.has("signal") or not conn.has("target"):
			continue
		
		safe_disconnect(conn.source, conn.signal, conn.target)

## 创建自定义信号
## @param obj: Object - 对象
## @param signal_name: String - 信号名称
## @param arguments: Array - 参数描述数组
## @return Error - 错误代码
static func create_user_signal(obj: Object, signal_name: String, arguments: Array = []) -> Error:
	if obj == null or not is_instance_valid(obj):
		return ERR_INVALID_PARAMETER
	
	if signal_name.is_empty():
		return ERR_INVALID_PARAMETER
	
	if obj.has_signal(signal_name):
		return ERR_ALREADY_EXISTS
	
	obj.add_user_signal(signal_name, arguments)
	return OK

## 发射信号
## @param source: Object - 信号源对象
## @param signal_name: String - 信号名称
## @param args: Array - 信号参数
## @return Error - 错误代码
static func emit_signal_safe(source: Object, signal_name: String, args: Array = []) -> Error:
	if source == null or not is_instance_valid(source):
		return ERR_INVALID_PARAMETER
	
	if signal_name.is_empty() or not source.has_signal(signal_name):
		return ERR_INVALID_PARAMETER
	
	source.emit_signal(signal_name, args)
	return OK
