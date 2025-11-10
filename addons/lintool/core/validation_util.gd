extends RefCounted

## 验证工具类
## 提供常见数据类型的验证功能,支持自定义验证规则链
## 所有方法均为静态方法,无需实例化

## 验证是否为有效邮箱
## @param value: String - 待验证的字符串
## @return bool - 是否为有效邮箱
static func is_email(value: String) -> bool:
	if value.is_empty():
		return false
	
	var regex = RegEx.new()
	regex.compile("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$")
	return regex.search(value) != null

## 验证是否为有效URL
## @param value: String - 待验证的字符串
## @return bool - 是否为有效URL
static func is_url(value: String) -> bool:
	if value.is_empty():
		return false
	
	var regex = RegEx.new()
	regex.compile("^(https?|ftp)://[^\\s/$.?#].[^\\s]*$")
	return regex.search(value) != null

## 验证IP地址(IPv4/IPv6)
## @param value: String - 待验证的字符串
## @param version: int - IP版本(4或6)
## @return bool - 是否为有效IP
static func is_ip_address(value: String, version: int = 4) -> bool:
	if value.is_empty():
		return false
	
	if version == 4:
		return _is_ipv4(value)
	elif version == 6:
		return _is_ipv6(value)
	else:
		return false

static func _is_ipv4(value: String) -> bool:
	var parts = value.split(".")
	if parts.size() != 4:
		return false
	
	for part in parts:
		if not part.is_valid_int():
			return false
		var num = part.to_int()
		if num < 0 or num > 255:
			return false
	
	return true

static func _is_ipv6(value: String) -> bool:
	# 简化的IPv6验证
	var regex = RegEx.new()
	regex.compile("^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$|^::1$|^::|^([0-9a-fA-F]{1,4}:){1,6}:$")
	return regex.search(value) != null

## 验证数值范围
## @param value: Variant - 待验证的值
## @param min_val: Variant - 最小值
## @param max_val: Variant - 最大值
## @return bool - 是否在范围内
static func is_in_range(value: Variant, min_val: Variant, max_val: Variant) -> bool:
	if value == null:
		return false
	
	if value is int or value is float:
		return value >= min_val and value <= max_val
	
	return false

## 验证字符串长度
## @param value: String - 待验证的字符串
## @param min_len: int - 最小长度
## @param max_len: int - 最大长度
## @return bool - 长度是否有效
static func is_length_valid(value: String, min_len: int, max_len: int) -> bool:
	var length = value.length()
	return length >= min_len and length <= max_len

## 正则表达式匹配
## @param value: String - 待验证的字符串
## @param pattern: String - 正则表达式模式
## @return bool - 是否匹配
static func matches_pattern(value: String, pattern: String) -> bool:
	if value.is_empty() or pattern.is_empty():
		return false
	
	var regex = RegEx.new()
	var err = regex.compile(pattern)
	
	if err != OK:
		push_warning("Invalid regex pattern: " + pattern)
		return false
	
	return regex.search(value) != null

## 执行验证规则链
## @param value: Variant - 待验证的值
## @param rules: Array - 规则数组
## @return Dictionary - 验证结果{"valid": bool, "errors": Array}
static func validate(value: Variant, rules: Array) -> Dictionary:
	var errors = []
	
	for rule in rules:
		if not rule is Dictionary:
			continue
		
		var rule_type = rule.get("type", "")
		var params = rule.get("params", {})
		
		var result = _apply_rule(value, rule_type, params)
		if not result.valid:
			errors.append(result.error)
	
	return {
		"valid": errors.is_empty(),
		"errors": errors
	}

static func _apply_rule(value: Variant, rule_type: String, params: Dictionary) -> Dictionary:
	match rule_type:
		"length":
			var min_len = params.get("min", 0)
			var max_len = params.get("max", 999999)
			if value is String and not is_length_valid(value, min_len, max_len):
				return {"valid": false, "error": "Length must be between %d and %d" % [min_len, max_len]}
		
		"pattern":
			var pattern = params.get("regex", "")
			if value is String and not matches_pattern(value, pattern):
				return {"valid": false, "error": "Value does not match pattern"}
		
		"custom":
			var callback = params.get("callback", null)
			if callback and callback is Callable:
				if not callback.call(value):
					return {"valid": false, "error": "Custom validation failed"}
		
		"range":
			var min_val = params.get("min", -INF)
			var max_val = params.get("max", INF)
			if not is_in_range(value, min_val, max_val):
				return {"valid": false, "error": "Value must be between %s and %s" % [min_val, max_val]}
	
	return {"valid": true, "error": ""}

## 创建验证规则
## @param rule_type: String - 规则类型
## @param params: Dictionary - 规则参数
## @return Dictionary - 规则对象
static func create_rule(rule_type: String, params: Dictionary = {}) -> Dictionary:
	return {
		"type": rule_type,
		"params": params
	}
