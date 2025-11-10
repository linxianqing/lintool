extends RefCounted

## 字典工具类
## 提供字典深度合并、路径访问、扁平化转换等高级操作
## 所有方法均为静态方法,无需实例化

## 深度合并两个字典,支持嵌套合并
## @param dict1: Dictionary - 基础字典
## @param dict2: Dictionary - 要合并的字典
## @param overwrite: bool - 是否覆盖已存在的键,默认 true
## @return Dictionary - 合并后的新字典
static func deep_merge(dict1: Dictionary, dict2: Dictionary, overwrite: bool = true) -> Dictionary:
	var result = dict1.duplicate(true)
	
	for key in dict2:
		if result.has(key) and result[key] is Dictionary and dict2[key] is Dictionary:
			# 递归合并嵌套字典
			result[key] = deep_merge(result[key], dict2[key], overwrite)
		elif overwrite or not result.has(key):
			result[key] = dict2[key]
	
	return result

## 使用点语法访问嵌套字典(如"a.b.c")
## @param dict: Dictionary - 字典对象
## @param path: String - 访问路径
## @param default: Variant - 默认值
## @return Variant - 找到的值或默认值
static func get_path(dict: Dictionary, path: String, default: Variant = null) -> Variant:
	if path.is_empty():
		return default
	
	var keys = path.split(".")
	var current = dict
	
	for key in keys:
		if current is Dictionary and current.has(key):
			current = current[key]
		else:
			return default
	
	return current

## 使用点语法设置嵌套值
## @param dict: Dictionary - 字典对象
## @param path: String - 访问路径
## @param value: Variant - 要设置的值
## @return bool - 是否成功设置
static func set_path(dict: Dictionary, path: String, value: Variant) -> bool:
	if path.is_empty():
		return false
	
	var keys = path.split(".")
	var current = dict
	
	for i in range(keys.size() - 1):
		var key = keys[i]
		if not current.has(key) or not current[key] is Dictionary:
			current[key] = {}
		current = current[key]
	
	current[keys[-1]] = value
	return true

## 将嵌套字典扁平化为一级键值对
## @param dict: Dictionary - 嵌套字典
## @param separator: String - 键分隔符,默认"."
## @return Dictionary - 扁平化后的字典
static func flatten(dict: Dictionary, separator: String = ".") -> Dictionary:
	var result = {}
	_flatten_recursive(dict, "", separator, result)
	return result

## 递归扁平化辅助函数
static func _flatten_recursive(dict: Dictionary, prefix: String, separator: String, result: Dictionary) -> void:
	for key in dict:
		var new_key = prefix + key if prefix.is_empty() else prefix + separator + key
		if dict[key] is Dictionary:
			_flatten_recursive(dict[key], new_key, separator, result)
		else:
			result[new_key] = dict[key]

## 将扁平化字典还原为嵌套结构
## @param dict: Dictionary - 扁平化字典
## @param separator: String - 键分隔符,默认"."
## @return Dictionary - 嵌套字典
static func unflatten(dict: Dictionary, separator: String = ".") -> Dictionary:
	var result = {}
	
	for flat_key in dict:
		var keys = flat_key.split(separator)
		var current = result
		
		for i in range(keys.size() - 1):
			var key = keys[i]
			if not current.has(key) or not current[key] is Dictionary:
				current[key] = {}
			current = current[key]
		
		current[keys[-1]] = dict[flat_key]
	
	return result

## 根据值过滤字典项
## @param dict: Dictionary - 字典对象
## @param condition: Callable - 条件函数
## @return Dictionary - 过滤后的字典
static func filter_by_value(dict: Dictionary, condition: Callable) -> Dictionary:
	var result = {}
	
	for key in dict:
		if condition.call(dict[key]):
			result[key] = dict[key]
	
	return result

## 对所有值应用转换函数
## @param dict: Dictionary - 字典对象
## @param transform: Callable - 转换函数
## @return Dictionary - 转换后的字典
static func map_values(dict: Dictionary, transform: Callable) -> Dictionary:
	var result = {}
	
	for key in dict:
		result[key] = transform.call(dict[key])
	
	return result

## 检查路径是否存在
## @param dict: Dictionary - 字典对象
## @param path: String - 访问路径
## @return bool - 路径是否存在
static func has_path(dict: Dictionary, path: String) -> bool:
	if path.is_empty():
		return false
	
	var keys = path.split(".")
	var current = dict
	
	for key in keys:
		if current is Dictionary and current.has(key):
			current = current[key]
		else:
			return false
	
	return true

## 根据模式验证字典结构
## @param dict: Dictionary - 待验证的字典
## @param schema: Dictionary - 模式定义
## @return Dictionary - 验证结果 {"valid": bool, "errors": Array}
static func validate_schema(dict: Dictionary, schema: Dictionary) -> Dictionary:
	var errors = []
	
	for key in schema:
		if not dict.has(key):
			errors.append("Missing required key: " + key)
		else:
			var expected_type = schema[key]
			var actual_value = dict[key]
			
			if expected_type is int:  # Type constant
				if typeof(actual_value) != expected_type:
					errors.append("Type mismatch for key '%s': expected %d, got %d" % [key, expected_type, typeof(actual_value)])
	
	return {
		"valid": errors.is_empty(),
		"errors": errors
	}
