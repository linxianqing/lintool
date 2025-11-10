@tool
extends Control

var _editor: EditorInterface

@onready var btn: Button = $VBox/Row/Btn

func set_editor_interface(ed: EditorInterface) -> void:
	_editor = ed

func _ready() -> void:
	if btn:
		btn.pressed.connect(_on_btn)

func _on_btn() -> void:
	print("[PluginTemplateDock] 测试按钮点击")
	# 示例：获取当前选中节点名
	if _editor:
		var sel := _editor.get_selection()
		if sel:
			var nodes := sel.get_selected_nodes()
			if nodes.size() > 0:
				print("[PluginTemplateDock] 当前选中: %s" % nodes[0].name)

func on_menu_action() -> void:
	print("[PluginTemplateDock] 接收菜单动作")
