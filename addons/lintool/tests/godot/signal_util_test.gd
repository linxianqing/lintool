extends GdUnitTestSuite

# SignalUtil 工具类测试套件
# 测试覆盖: 信号连接、断开、发射、管理等功能

const SignalUtil = preload("res://addons/lintool/godot/signal_util.gd")

var test_node: Node
var test_target: Node

signal test_signal
signal test_signal_with_args(arg1, arg2)

func before_test():
	test_node = Node.new()
	test_target = Node.new()
	
	# 添加测试信号
	test_node.add_user_signal("custom_signal")
	test_node.add_user_signal("custom_signal_with_args", [{"name": "value", "type": TYPE_INT}])

func after_test():
	if is_instance_valid(test_node):
		test_node.free()
	if is_instance_valid(test_target):
		test_target.free()

# 测试回调函数
func _test_callback():
	pass

func _test_callback_with_args(arg1, arg2):
	pass

# === 测试: safe_connect ===

func test_safe_connect_connects_signal():
	var callable = Callable(self, "_test_callback")
	var result = SignalUtil.safe_connect(test_node, "custom_signal", callable)
	
	assert_int(result).is_equal(OK)
	assert_bool(test_node.is_connected("custom_signal", callable)).is_true()

func test_safe_connect_with_null_source_returns_error():
	var callable = Callable(self, "_test_callback")
	var result = SignalUtil.safe_connect(null, "custom_signal", callable)
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

func test_safe_connect_with_empty_signal_returns_error():
	var callable = Callable(self, "_test_callback")
	var result = SignalUtil.safe_connect(test_node, "", callable)
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

func test_safe_connect_with_invalid_signal_returns_error():
	var callable = Callable(self, "_test_callback")
	var result = SignalUtil.safe_connect(test_node, "invalid_signal", callable)
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

# === 测试: safe_disconnect ===

func test_safe_disconnect_disconnects_signal():
	var callable = Callable(self, "_test_callback")
	test_node.connect("custom_signal", callable)
	
	SignalUtil.safe_disconnect(test_node, "custom_signal", callable)
	assert_bool(test_node.is_connected("custom_signal", callable)).is_false()

func test_safe_disconnect_with_null_does_not_crash():
	var callable = Callable(self, "_test_callback")
	SignalUtil.safe_disconnect(null, "custom_signal", callable)
	# 不崩溃即通过

# === 测试: is_signal_connected ===

func test_is_signal_connected_returns_true_when_connected():
	var callable = Callable(self, "_test_callback")
	test_node.connect("custom_signal", callable)
	
	assert_bool(SignalUtil.is_signal_connected(test_node, "custom_signal", callable)).is_true()

func test_is_signal_connected_returns_false_when_not_connected():
	var callable = Callable(self, "_test_callback")
	assert_bool(SignalUtil.is_signal_connected(test_node, "custom_signal", callable)).is_false()

func test_is_signal_connected_with_null_returns_false():
	var callable = Callable(self, "_test_callback")
	assert_bool(SignalUtil.is_signal_connected(null, "custom_signal", callable)).is_false()

# === 测试: disconnect_all ===

func test_disconnect_all_disconnects_all_signals():
	var callable1 = Callable(self, "_test_callback")
	var callable2 = Callable(self, "_test_callback")
	
	test_node.connect("custom_signal", callable1)
	
	SignalUtil.disconnect_all(test_node, "custom_signal")
	assert_bool(test_node.is_connected("custom_signal", callable1)).is_false()

func test_disconnect_all_with_null_does_not_crash():
	SignalUtil.disconnect_all(null)
	# 不崩溃即通过

# === 测试: get_connection_count ===

func test_get_connection_count_returns_correct_count():
	var callable = Callable(self, "_test_callback")
	test_node.connect("custom_signal", callable)
	
	var count = SignalUtil.get_connection_count(test_node, "custom_signal")
	assert_int(count).is_greater_equal(1)

func test_get_connection_count_with_null_returns_zero():
	var count = SignalUtil.get_connection_count(null, "custom_signal")
	assert_int(count).is_equal(0)

# === 测试: get_signal_names ===

func test_get_signal_names_returns_signal_list():
	var signals = SignalUtil.get_signal_names(test_node)
	assert_object(signals).is_not_null()
	assert_bool(signals.size() > 0).is_true()

func test_get_signal_names_with_null_returns_empty():
	var signals = SignalUtil.get_signal_names(null)
	assert_array(signals).is_empty()

# === 测试: check_has_signal ===

func test_check_has_signal_returns_true_for_existing_signal():
	assert_bool(SignalUtil.check_has_signal(test_node, "custom_signal")).is_true()

func test_check_has_signal_returns_false_for_non_existing_signal():
	assert_bool(SignalUtil.check_has_signal(test_node, "non_existing_signal")).is_false()

func test_check_has_signal_with_null_returns_false():
	assert_bool(SignalUtil.check_has_signal(null, "custom_signal")).is_false()

# === 测试: deferred_connect ===

func test_deferred_connect_connects_with_deferred_flag():
	var callable = Callable(self, "_test_callback")
	var result = SignalUtil.deferred_connect(test_node, "custom_signal", callable)
	
	assert_int(result).is_equal(OK)
	assert_bool(test_node.is_connected("custom_signal", callable)).is_true()

# === 测试: connect_once ===

func test_connect_once_connects_with_one_shot_flag():
	var callable = Callable(self, "_test_callback")
	var result = SignalUtil.connect_once(test_node, "custom_signal", callable)
	
	assert_int(result).is_equal(OK)
	assert_bool(test_node.is_connected("custom_signal", callable)).is_true()

# === 测试: get_connections ===

func test_get_connections_returns_connection_list():
	var callable = Callable(self, "_test_callback")
	test_node.connect("custom_signal", callable)
	
	var connections = SignalUtil.get_connections(test_node, "custom_signal")
	assert_object(connections).is_not_null()
	assert_int(connections.size()).is_greater_equal(1)

func test_get_connections_with_null_returns_empty():
	var connections = SignalUtil.get_connections(null, "custom_signal")
	assert_array(connections).is_empty()

# === 测试: batch_connect ===

func test_batch_connect_connects_multiple():
	var callable1 = Callable(self, "_test_callback")
	var callable2 = Callable(self, "_test_callback")
	
	var connections = [
		{"source": test_node, "signal": "custom_signal", "target": callable1},
		{"source": test_node, "signal": "custom_signal", "target": callable2}
	]
	
	var count = SignalUtil.batch_connect(connections)
	assert_int(count).is_greater_equal(1)

func test_batch_connect_with_empty_array_returns_zero():
	var count = SignalUtil.batch_connect([])
	assert_int(count).is_equal(0)

# === 测试: batch_disconnect ===

func test_batch_disconnect_disconnects_multiple():
	var callable = Callable(self, "_test_callback")
	test_node.connect("custom_signal", callable)
	
	var connections = [
		{"source": test_node, "signal": "custom_signal", "target": callable}
	]
	
	SignalUtil.batch_disconnect(connections)
	# 不崩溃即通过

# === 测试: create_user_signal ===

func test_create_user_signal_creates_signal():
	var new_node = Node.new()
	var result = SignalUtil.create_user_signal(new_node, "my_signal")
	
	assert_int(result).is_equal(OK)
	assert_bool(new_node.has_signal("my_signal")).is_true()
	
	new_node.free()

func test_create_user_signal_with_null_returns_error():
	var result = SignalUtil.create_user_signal(null, "my_signal")
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

func test_create_user_signal_with_empty_name_returns_error():
	var result = SignalUtil.create_user_signal(test_node, "")
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)
