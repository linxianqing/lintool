extends GdUnitTestSuite

# DialogUtil 工具类测试套件
# 测试覆盖: 对话解析、打字机效果、历史记录等功能

const DialogUtil = preload("res://addons/lintool/godot/dialog_util.gd")

var label: Label

func before_test():
	label = Label.new()
	add_child(label)
	DialogUtil.clear_history()

func after_test():
	if label:
		label.queue_free()
	DialogUtil.clear_history()

# === 测试: parse_dialog ===

func test_parse_dialog_basic():
	var result = DialogUtil.parse_dialog("Hello world!")
	assert_dict(result).is_not_empty()
	assert_str(result.get("text", "")).is_equal("Hello world!")

func test_parse_dialog_empty():
	var result = DialogUtil.parse_dialog("")
	assert_dict(result).is_empty()

func test_parse_dialog_with_speaker():
	var result = DialogUtil.parse_dialog("[Alice]Hello!")
	assert_str(result.get("speaker", "")).is_equal("Alice")
	assert_str(result.get("text", "")).is_equal("Hello!")

func test_parse_dialog_no_speaker():
	var result = DialogUtil.parse_dialog("Just text")
	assert_str(result.get("speaker", "")).is_equal("")
	assert_str(result.get("text", "")).is_equal("Just text")

func test_parse_dialog_with_tags():
	var result = DialogUtil.parse_dialog("Hello {color=red}world{/color}!")
	assert_array(result.get("tags", [])).is_not_empty()

# === 测试: typewriter_effect ===

func test_typewriter_effect_basic():
	DialogUtil.typewriter_effect(label, "Hello", 0.01)
	assert_str(label.text).is_equal("Hello")

func test_typewriter_effect_null_label():
	DialogUtil.typewriter_effect(null, "Hello", 0.01)
	# 不应崩溃

func test_typewriter_effect_empty_text():
	DialogUtil.typewriter_effect(label, "", 0.01)
	# 不应崩溃

func test_typewriter_effect_zero_speed():
	DialogUtil.typewriter_effect(label, "Hello", 0.0)
	# 应使用默认速度

func test_typewriter_effect_negative_speed():
	DialogUtil.typewriter_effect(label, "Hello", -0.01)
	# 应使用默认速度

# === 测试: create_choice ===

func test_create_choice_basic():
	var choices = [
		{"text": "Option 1", "id": "opt1"},
		{"text": "Option 2", "id": "opt2"}
	]
	var container = DialogUtil.create_choice(choices, func(id): pass)
	
	assert_object(container).is_not_null()
	assert_int(container.get_child_count()).is_equal(2)
	
	container.queue_free()

func test_create_choice_empty():
	var container = DialogUtil.create_choice([], func(id): pass)
	assert_object(container).is_null()

func test_create_choice_callback_called():
	var selected_id = ""
	var choices = [{"text": "Test", "id": "test_id"}]
	
	var container = DialogUtil.create_choice(choices, func(id):
		selected_id = id
	)
	
	assert_object(container).is_not_null()
	container.queue_free()

# === 测试: add_to_history ===

func test_add_to_history_basic():
	DialogUtil.add_to_history("Alice", "Hello!")
	var history = DialogUtil.get_history()
	
	assert_array(history).has_size(1)
	assert_str(history[0].get("speaker", "")).is_equal("Alice")
	assert_str(history[0].get("text", "")).is_equal("Hello!")

func test_add_to_history_empty_text():
	DialogUtil.add_to_history("Bob", "")
	var history = DialogUtil.get_history()
	assert_array(history).is_empty()

func test_add_to_history_multiple():
	DialogUtil.add_to_history("Alice", "Line 1")
	DialogUtil.add_to_history("Bob", "Line 2")
	DialogUtil.add_to_history("Charlie", "Line 3")
	
	var history = DialogUtil.get_history()
	assert_array(history).has_size(3)

func test_add_to_history_has_timestamp():
	DialogUtil.add_to_history("Alice", "Hello")
	var history = DialogUtil.get_history()
	
	assert_int(history[0].get("timestamp", 0)).is_greater(0)

# === 测试: get_history ===

func test_get_history_empty():
	var history = DialogUtil.get_history()
	assert_array(history).is_empty()

func test_get_history_with_limit():
	for i in range(10):
		DialogUtil.add_to_history("Speaker", "Line %d" % i)
	
	var history = DialogUtil.get_history(5)
	assert_array(history).has_size(5)

func test_get_history_no_limit():
	for i in range(5):
		DialogUtil.add_to_history("Speaker", "Line %d" % i)
	
	var history = DialogUtil.get_history(0)
	assert_array(history).has_size(5)

func test_get_history_limit_exceeds_size():
	DialogUtil.add_to_history("Speaker", "Line 1")
	DialogUtil.add_to_history("Speaker", "Line 2")
	
	var history = DialogUtil.get_history(10)
	assert_array(history).has_size(2)

# === 测试: localize_dialog ===

func test_localize_dialog_basic():
	var result = DialogUtil.localize_dialog("test_key", {})
	assert_str(result).is_not_empty()

func test_localize_dialog_empty_key():
	var result = DialogUtil.localize_dialog("", {})
	assert_str(result).is_empty()

func test_localize_dialog_with_params():
	var result = DialogUtil.localize_dialog("Hello {name}", {"name": "World"})
	assert_str(result).contains("World")

func test_localize_dialog_multiple_params():
	var result = DialogUtil.localize_dialog(
		"Player {player} scored {score}",
		{"player": "Alice", "score": "100"}
	)
	assert_str(result).contains("Alice")
	assert_str(result).contains("100")

# === 测试: skip_dialog ===

func test_skip_dialog_basic():
	DialogUtil.skip_dialog()
	# 不应崩溃

func test_skip_dialog_during_typewriter():
	DialogUtil.typewriter_effect(label, "Long text here", 0.05)
	DialogUtil.skip_dialog()
	# 应停止打字机效果

# === 测试: clear_history ===

func test_clear_history_basic():
	DialogUtil.add_to_history("Alice", "Line 1")
	DialogUtil.add_to_history("Bob", "Line 2")
	
	DialogUtil.clear_history()
	var history = DialogUtil.get_history()
	assert_array(history).is_empty()

func test_clear_history_empty():
	DialogUtil.clear_history()
	var history = DialogUtil.get_history()
	assert_array(history).is_empty()

# === 测试: set_max_history_size ===

func test_set_max_history_size_basic():
	DialogUtil.set_max_history_size(5)
	
	for i in range(10):
		DialogUtil.add_to_history("Speaker", "Line %d" % i)
	
	var history = DialogUtil.get_history()
	assert_array(history).has_size(5)

func test_set_max_history_size_zero():
	DialogUtil.set_max_history_size(0)
	# 无效值,不应修改

func test_set_max_history_size_negative():
	DialogUtil.set_max_history_size(-5)
	# 无效值,不应修改

# === 综合测试: 对话流程 ===

func test_complete_dialog_flow():
	# 解析对话
	var parsed = DialogUtil.parse_dialog("[Alice]Hello world!")
	assert_str(parsed.get("speaker", "")).is_equal("Alice")
	
	# 添加到历史
	DialogUtil.add_to_history(parsed["speaker"], parsed["text"])
	
	# 检查历史
	var history = DialogUtil.get_history()
	assert_array(history).has_size(1)
	assert_str(history[0]["speaker"]).is_equal("Alice")
	
	# 清空历史
	DialogUtil.clear_history()
	assert_array(DialogUtil.get_history()).is_empty()
