@tool
extends EditorPlugin

var _dock: Control
var _base_dir: String

func _enter_tree() -> void:
	# 基于自身脚本路径解析资源目录，避免硬编码 res:// 前缀拼接错误
	_base_dir = get_script().resource_path.get_base_dir()
	# 加载并添加底部面板
	var dock_scene: PackedScene = load(_base_dir + "/dock.tscn")
	if dock_scene:
		_dock = dock_scene.instantiate() as Control
		add_control_to_bottom_panel(_dock, "插件模板面板")
		if _dock.has_method("set_editor_interface"):
			_dock.set_editor_interface(get_editor_interface())
	# 添加工具菜单项
	add_tool_menu_item("插件模板/示例操作", Callable(self, "_on_menu_action"))

func _exit_tree() -> void:
	remove_tool_menu_item("插件模板/示例操作")
	if _dock:
		remove_control_from_bottom_panel(_dock)
		_dock.queue_free()
		_dock = null

func _on_menu_action() -> void:
	# 在编辑器输出提示（确保 @tool 生效）
	print("[PluginTemplate] 工具菜单被点击")
	if _dock and _dock.has_method("on_menu_action"):
		_dock.on_menu_action()
