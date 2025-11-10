extends RefCounted

## 文件工具类
## 提供文件/目录存在性检查、安全读写、路径处理等功能
## 所有方法均为静态方法,无需实例化

## 检查文件或目录是否存在
## @param path: String - 文件或目录路径
## @return bool - 如果存在返回 true,否则返回 false
static func exists(path: Variant) -> bool:
	if path == null or path.is_empty():
		return false
	
	return FileAccess.file_exists(path) or DirAccess.dir_exists_absolute(path)

## 判断路径是否为文件
## @param path: String - 路径
## @return bool - 如果是文件返回 true,否则返回 false
static func is_file(path: Variant) -> bool:
	if path == null or path.is_empty():
		return false
	
	return FileAccess.file_exists(path)

## 判断路径是否为目录
## @param path: String - 路径
## @return bool - 如果是目录返回 true,否则返回 false
static func is_dir(path: Variant) -> bool:
	if path == null or path.is_empty():
		return false
	
	return DirAccess.dir_exists_absolute(path)

## 读取文本文件,失败返回默认值
## @param path: String - 文件路径
## @param default: String - 默认值
## @return String - 文件内容或默认值
static func read_text(path: Variant, default: String = "") -> String:
	if path == null or path.is_empty():
		return default
	
	var file = FileAccess.open(path, FileAccess.READ)
	if file == null:
		return default
	
	var content = file.get_as_text()
	file.close()
	return content

## 写入文本文件
## @param path: String - 文件路径
## @param content: String - 要写入的内容
## @return bool - 成功返回 true,失败返回 false
static func write_text(path: Variant, content: String) -> bool:
	if path == null or path.is_empty():
		return false
	
	var file = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_error("Failed to open file for writing: " + path)
		return false
	
	file.store_string(content)
	file.close()
	return true

## 读取 JSON 文件并解析
## @param path: String - JSON 文件路径
## @param default: Variant - 默认值
## @return Variant - 解析后的数据或默认值
static func read_json(path: Variant, default: Variant = null) -> Variant:
	var text = read_text(path, "")
	if text.is_empty():
		return default
	
	var json = JSON.new()
	var error = json.parse(text)
	
	if error != OK:
		push_warning("Failed to parse JSON from: " + path)
		return default
	
	return json.data

## 将数据序列化为 JSON 并写入文件
## @param path: String - 文件路径
## @param data: Variant - 要序列化的数据
## @return bool - 成功返回 true,失败返回 false
static func write_json(path: Variant, data: Variant) -> bool:
	if path == null or path.is_empty():
		return false
	
	var json_text = JSON.stringify(data, "\t")
	return write_text(path, json_text)

## 规范化路径(统一分隔符)
## @param path: String - 路径
## @return String - 规范化后的路径
## 
## 示例:
##   normalize_path("C:\\Users\\Test") -> "C:/Users/Test"
static func normalize_path(path: Variant) -> String:
	if path == null:
		return ""
	
	# 替换反斜杠为正斜杠
	var normalized = path.replace("\\", "/")
	
	# 移除重复的斜杠
	while normalized.find("//") != -1:
		normalized = normalized.replace("//", "/")
	
	return normalized

## 安全拼接路径
## @param paths: Array - 路径片段数组
## @return String - 拼接后的路径
## 
## 示例:
##   join_path(["res://addons", "lintool", "core"]) -> "res:/addons/lintool/core"
static func join_path(paths: Variant) -> String:
	if paths == null or paths.is_empty():
		return ""
	
	var result = ""
	for i in range(paths.size()):
		var part = str(paths[i])
		if i == 0:
			result = part
		else:
			if not result.ends_with("/"):
				result += "/"
			result += part
	
	return normalize_path(result)

## 获取文件扩展名
## @param path: String - 文件路径
## @return String - 扩展名(不含点号)
## 
## 示例:
##   get_extension("test.txt") -> "txt"
static func get_extension(path: Variant) -> String:
	if path == null or path.is_empty():
		return ""
	
	var last_dot = path.rfind(".")
	if last_dot == -1:
		return ""
	
	var last_slash = max(path.rfind("/"), path.rfind("\\"))
	if last_slash > last_dot:
		return ""
	
	return path.substr(last_dot + 1)

## 更改文件扩展名
## @param path: String - 文件路径
## @param new_ext: String - 新扩展名(可带或不带点号)
## @return String - 更改扩展名后的路径
## 
## 示例:
##   change_extension("test.txt", "md") -> "test.md"
static func change_extension(path: Variant, new_ext: String) -> String:
	if path == null or path.is_empty():
		return ""
	
	var ext = get_extension(path)
	var clean_ext = new_ext.trim_prefix(".")
	
	if ext.is_empty():
		return path + "." + clean_ext
	else:
		var base = path.substr(0, path.length() - ext.length() - 1)
		return base + "." + clean_ext
