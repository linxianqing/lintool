extends RefCounted

## 对话工具类
## 提供对话系统的常用功能,支持文本解析、打字机效果等
## 所有方法均为静态方法,无需实例化

## 对话历史
static var _dialog_history: Array = []
static var _max_history_size: int = 100

## 当前打字机效果相关
static var _current_typewriter_tween: Tween = null
static var _typewriter_skip_requested: bool = false

## 解析对话文本(支持标记)
## @param text: String - 对话文本
## @return Dictionary - 解析结果{text, speaker, tags}
static func parse_dialog(text: String) -> Dictionary:
	if text.is_empty():
		return {}
	
	var result = {
		"text": text,
		"speaker": "",
		"tags": []
	}
	
	# 解析说话者 [Speaker]对话内容
	var speaker_regex = RegEx.new()
	speaker_regex.compile("^\\[([^\\]]+)\\](.+)")
	var speaker_match = speaker_regex.search(text)
	
	if speaker_match:
		result["speaker"] = speaker_match.get_string(1).strip_edges()
		result["text"] = speaker_match.get_string(2).strip_edges()
	
	# 解析标记 {tag=value}或{tag}
	var tag_regex = RegEx.new()
	tag_regex.compile("\\{([^}]+)\\}")
	var matches = tag_regex.search_all(result["text"])
	
	for match in matches:
		var tag_content = match.get_string(1)
		if "=" in tag_content:
			var parts = tag_content.split("=", true, 1)
			result["tags"].append({"type": parts[0], "value": parts[1]})
		else:
			result["tags"].append({"type": tag_content, "value": ""})
	
	return result

## 打字机效果
## @param label: Label - 标签节点
## @param text: String - 要显示的文本
## @param speed: float - 打字速度(秒/字符)
static func typewriter_effect(label: Label, text: String, speed: float = 0.05) -> void:
	if label == null or text.is_empty():
		return
	
	if speed <= 0:
		speed = 0.05
	
	_typewriter_skip_requested = false
	
	# 停止之前的打字机效果
	if _current_typewriter_tween:
		_current_typewriter_tween.kill()
	
	label.text = ""
	label.visible_characters = 0
	
	var full_text = text
	var char_count = full_text.length()
	
	label.text = full_text
	
	_current_typewriter_tween = label.create_tween()
	_current_typewriter_tween.tween_property(label, "visible_characters", char_count, char_count * speed)
	_current_typewriter_tween.finished.connect(func(): _current_typewriter_tween = null)

## 创建选项按钮
## @param choices: Array - 选项数组[{text, id}, ...]
## @param callback: Callable - 选择回调函数
## @return Control - 选项容器
static func create_choice(choices: Array, callback: Callable) -> Control:
	if choices.is_empty():
		return null
	
	var container = VBoxContainer.new()
	container.alignment = BoxContainer.ALIGNMENT_CENTER
	
	for choice in choices:
		if not choice is Dictionary:
			continue
		
		var button = Button.new()
		button.text = choice.get("text", "")
		var choice_id = choice.get("id", "")
		
		button.pressed.connect(func():
			if callback:
				callback.call(choice_id)
		)
		
		container.add_child(button)
	
	return container

## 显示说话者信息
## @param name: String - 说话者名称
## @param portrait: Texture2D - 头像纹理
static func show_speaker(name: String, portrait: Texture2D = null) -> void:
	# 这个方法需要配合具体的UI实现
	# 这里只是一个占位符,实际使用时需要传入UI节点
	push_warning("show_speaker is a placeholder, implement with your UI")

## 添加到对话历史
## @param speaker: String - 说话者
## @param text: String - 对话内容
static func add_to_history(speaker: String, text: String) -> void:
	if text.is_empty():
		return
	
	var entry = {
		"speaker": speaker,
		"text": text,
		"timestamp": Time.get_unix_time_from_system()
	}
	
	_dialog_history.append(entry)
	
	# 限制历史大小
	if _dialog_history.size() > _max_history_size:
		_dialog_history.remove_at(0)

## 获取对话历史
## @param limit: int - 获取数量限制
## @return Array - 对话历史数组
static func get_history(limit: int = 20) -> Array:
	if limit <= 0:
		return _dialog_history.duplicate()
	
	var start_index = max(0, _dialog_history.size() - limit)
	return _dialog_history.slice(start_index)

## 本地化对话文本
## @param key: String - 本地化键
## @param params: Dictionary - 参数字典
## @return String - 本地化后的文本
static func localize_dialog(key: String, params: Dictionary = {}) -> String:
	if key.is_empty():
		return ""
	
	# 尝试使用Godot的翻译系统
	var text = tr(key)
	
	# 如果没有翻译,返回键名
	if text == key and not TranslationServer.has_translation(key):
		text = key
	
	# 替换参数 {param_name}
	for param_key in params:
		var placeholder = "{%s}" % param_key
		text = text.replace(placeholder, str(params[param_key]))
	
	return text

## 跳过当前对话
static func skip_dialog() -> void:
	_typewriter_skip_requested = true
	
	if _current_typewriter_tween:
		_current_typewriter_tween.kill()
		_current_typewriter_tween = null

## 清空对话历史
static func clear_history() -> void:
	_dialog_history.clear()

## 设置历史记录最大数量
## @param max_size: int - 最大数量
static func set_max_history_size(max_size: int) -> void:
	if max_size > 0:
		_max_history_size = max_size
		
		# 如果当前历史超过限制,裁剪
		while _dialog_history.size() > _max_history_size:
			_dialog_history.remove_at(0)
