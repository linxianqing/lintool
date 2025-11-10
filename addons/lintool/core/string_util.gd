extends RefCounted

## 字符串工具类
## 提供字符串判空、格式化、转换、截取、填充等常用功能
## 所有方法均为静态方法,无需实例化

## 判断字符串是否为空或仅包含空白字符
## @param str: String - 待检查的字符串
## @return bool - 如果为空或仅含空白返回 true,否则返回 false
static func is_empty(str: Variant) -> bool:
	if str == null:
		return true
	return str.strip_edges().is_empty()

## 判断字符串非空
## @param str: String - 待检查的字符串
## @return bool - 如果非空返回 true,否则返回 false
static func is_not_empty(str: Variant) -> bool:
	return not is_empty(str)

## 移除所有空白字符
## @param str: String - 待处理的字符串
## @return String - 移除所有空白后的字符串
static func trim_all(str: Variant) -> String:
	if str == null:
		return ""
	var result = ""
	for i in range(str.length()):
		var c = str[i]
		if c != " " and c != "\t" and c != "\n" and c != "\r":
			result += c
	return result

## 模板字符串替换,支持 {key} 占位符
## @param template: String - 模板字符串
## @param params: Dictionary - 参数字典
## @return String - 替换后的字符串
## 
## 示例:
##   format_template("Hello {name}", {"name": "Alice"}) -> "Hello Alice"
static func format_template(template: Variant, params: Variant) -> String:
	if template == null or template.is_empty():
		return ""
	if params == null:
		return template
	
	var result = template
	for key in params.keys():
		var placeholder = "{" + str(key) + "}"
		result = result.replace(placeholder, str(params[key]))
	return result

## 转换为驼峰命名
## @param str: String - 待转换的字符串
## @return String - 驼峰命名格式的字符串
## 
## 示例:
##   to_camel_case("hello_world") -> "helloWorld"
##   to_camel_case("hello world") -> "helloWorld"
static func to_camel_case(str: Variant) -> String:
	if str == null:
		return ""
	
	# 如果没有下划线和空格,认为已经是驼峰命名,直接返回
	if str.find("_") == -1 and str.find(" ") == -1:
		return str
	
	# 替换下划线和空格为统一分隔符
	var normalized = str.replace("_", " ")
	var words = normalized.split(" ")
	
	if words.is_empty():
		return ""
	
	var result = words[0].to_lower()
	for i in range(1, words.size()):
		if not words[i].is_empty():
			# 只将首字母大写,保持其余字符不变
			var word = words[i]
			result += word[0].to_upper() + word.substr(1)
	
	return result

## 转换为下划线命名
## @param str: String - 待转换的字符串
## @return String - 下划线命名格式的字符串
## 
## 示例:
##   to_snake_case("helloWorld") -> "hello_world"
##   to_snake_case("HelloWorld") -> "hello_world"
static func to_snake_case(str: Variant) -> String:
	if str == null:
		return ""
	
	var result = ""
	for i in range(str.length()):
		var c = str[i]
		if c >= 'A' and c <= 'Z':
			if i > 0:
				result += "_"
			result += c.to_lower()
		else:
			result += c
	
	return result

## 截断字符串并添加后缀
## @param str: String - 待截断的字符串
## @param max_length: int - 最大长度
## @param suffix: String - 后缀(默认为"...")
## @return String - 截断后的字符串
static func truncate(str: Variant, max_length: int, suffix: String = "...") -> String:
	if str == null:
		return ""
	
	if max_length < 0:
		return suffix
	
	if str.length() <= max_length:
		return str
	
	return str.substr(0, max_length) + suffix

## 左侧填充字符
## @param str: String - 待填充的字符串
## @param length: int - 目标长度
## @param char: String - 填充字符(默认为空格)
## @return String - 填充后的字符串
static func pad_left(str: Variant, length: int, char: String = " ") -> String:
	var safe_str = str if str != null else ""
	var pad_char = char if not char.is_empty() else " "
	
	if safe_str.length() >= length:
		return safe_str
	
	var padding = ""
	var pad_count = length - safe_str.length()
	for i in range(pad_count):
		padding += pad_char[0]
	
	return padding + safe_str

## 右侧填充字符
## @param str: String - 待填充的字符串
## @param length: int - 目标长度
## @param char: String - 填充字符(默认为空格)
## @return String - 填充后的字符串
static func pad_right(str: Variant, length: int, char: String = " ") -> String:
	var safe_str = str if str != null else ""
	var pad_char = char if not char.is_empty() else " "
	
	if safe_str.length() >= length:
		return safe_str
	
	var padding = ""
	var pad_count = length - safe_str.length()
	for i in range(pad_count):
		padding += pad_char[0]
	
	return safe_str + padding

## 计算字符串相似度(Levenshtein距离算法)
## @param str1: String - 第一个字符串
## @param str2: String - 第二个字符串
## @return float - 相似度(0.0-1.0)
static func similarity(str1: Variant, str2: Variant) -> float:
	if str1 == null or str2 == null:
		return 0.0
	
	if str1.is_empty() and str2.is_empty():
		return 1.0
	
	if str1 == str2:
		return 1.0
	
	var len1 = str1.length()
	var len2 = str2.length()
	
	# Levenshtein distance
	var matrix = []
	for i in range(len1 + 1):
		matrix.append([])
		for j in range(len2 + 1):
			matrix[i].append(0)
	
	for i in range(len1 + 1):
		matrix[i][0] = i
	for j in range(len2 + 1):
		matrix[0][j] = j
	
	for i in range(1, len1 + 1):
		for j in range(1, len2 + 1):
			var cost = 0 if str1[i - 1] == str2[j - 1] else 1
			matrix[i][j] = min(
				matrix[i - 1][j] + 1,
				min(matrix[i][j - 1] + 1, matrix[i - 1][j - 1] + cost)
			)
	
	var max_len = max(len1, len2)
	var distance = matrix[len1][len2]
	
	return 1.0 - float(distance) / float(max_len)
