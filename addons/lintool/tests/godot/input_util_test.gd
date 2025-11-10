extends GdUnitTestSuite

# InputUtil 工具类测试套件
# 测试覆盖: 输入检测、按键判断、鼠标操作等功能

const InputUtil = preload("res://addons/lintool/godot/input_util.gd")

# === 测试: is_action_pressed ===

func test_is_action_pressed_with_empty_action_returns_false():
	assert_bool(InputUtil.is_action_pressed("")).is_false()

func test_is_action_just_pressed_with_empty_action_returns_false():
	assert_bool(InputUtil.is_action_just_pressed("")).is_false()

func test_is_action_just_released_with_empty_action_returns_false():
	assert_bool(InputUtil.is_action_just_released("")).is_false()

# === 测试: get_action_strength ===

func test_get_action_strength_with_empty_action_returns_zero():
	assert_float(InputUtil.get_action_strength("")).is_equal(0.0)

func test_get_action_raw_strength_with_empty_action_returns_zero():
	assert_float(InputUtil.get_action_raw_strength("")).is_equal(0.0)

# === 测试: is_key_pressed ===

func test_is_key_pressed_returns_bool():
	var result = InputUtil.is_key_pressed(KEY_A)
	assert_bool(result is bool).is_true()

func test_is_physical_key_pressed_returns_bool():
	var result = InputUtil.is_physical_key_pressed(KEY_A)
	assert_bool(result is bool).is_true()

# === 测试: is_mouse_button_pressed ===

func test_is_mouse_button_pressed_returns_bool():
	var result = InputUtil.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	assert_bool(result is bool).is_true()

# === 测试: get_mouse_position ===

func test_get_mouse_position_returns_vector2():
	var pos = InputUtil.get_mouse_position()
	assert_object(pos).is_not_null()

func test_get_global_mouse_position_returns_vector2():
	var pos = InputUtil.get_global_mouse_position()
	assert_object(pos).is_not_null()

func test_get_mouse_velocity_returns_vector2():
	var vel = InputUtil.get_mouse_velocity()
	assert_object(vel).is_not_null()

# === 测试: mouse_mode ===

func test_set_mouse_mode_changes_mode():
	# 在 headless 模式下鼠标模式设置不生效，跳过此测试
	if DisplayServer.get_name() == "headless":
		return
	
	var original_mode = InputUtil.get_mouse_mode()
	InputUtil.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	assert_int(InputUtil.get_mouse_mode()).is_equal(Input.MOUSE_MODE_HIDDEN)
	InputUtil.set_mouse_mode(original_mode)

func test_hide_mouse_sets_hidden_mode():
	# 在 headless 模式下鼠标模式设置不生效，跳过此测试
	if DisplayServer.get_name() == "headless":
		return
	
	var original_mode = InputUtil.get_mouse_mode()
	InputUtil.hide_mouse()
	assert_int(InputUtil.get_mouse_mode()).is_equal(Input.MOUSE_MODE_HIDDEN)
	InputUtil.set_mouse_mode(original_mode)

func test_show_mouse_sets_visible_mode():
	InputUtil.show_mouse()
	assert_int(InputUtil.get_mouse_mode()).is_equal(Input.MOUSE_MODE_VISIBLE)

func test_capture_mouse_sets_captured_mode():
	# 在 headless 模式下鼠标模式设置不生效，跳过此测试
	if DisplayServer.get_name() == "headless":
		return
	
	var original_mode = InputUtil.get_mouse_mode()
	InputUtil.capture_mouse()
	assert_int(InputUtil.get_mouse_mode()).is_equal(Input.MOUSE_MODE_CAPTURED)
	InputUtil.set_mouse_mode(original_mode)

func test_confine_mouse_sets_confined_mode():
	# 在 headless 模式下鼠标模式设置不生效，跳过此测试
	if DisplayServer.get_name() == "headless":
		return
	
	var original_mode = InputUtil.get_mouse_mode()
	InputUtil.confine_mouse()
	assert_int(InputUtil.get_mouse_mode()).is_equal(Input.MOUSE_MODE_CONFINED)
	InputUtil.set_mouse_mode(original_mode)

# === 测试: 传感器 ===

func test_get_gravity_returns_vector3():
	var gravity = InputUtil.get_gravity()
	assert_object(gravity).is_not_null()

func test_get_accelerometer_returns_vector3():
	var accel = InputUtil.get_accelerometer()
	assert_object(accel).is_not_null()

func test_get_magnetometer_returns_vector3():
	var mag = InputUtil.get_magnetometer()
	assert_object(mag).is_not_null()

func test_get_gyroscope_returns_vector3():
	var gyro = InputUtil.get_gyroscope()
	assert_object(gyro).is_not_null()

# === 测试: get_axis ===

func test_get_axis_with_empty_actions_returns_zero():
	assert_float(InputUtil.get_axis("", "right")).is_equal(0.0)
	assert_float(InputUtil.get_axis("left", "")).is_equal(0.0)

# === 测试: get_vector ===

func test_get_vector_with_empty_actions_returns_zero():
	var vec = InputUtil.get_vector("", "right", "up", "down")
	assert_object(vec).is_equal(Vector2.ZERO)

# === 测试: 手柄功能 ===

func test_get_connected_joypads_returns_array():
	var joypads = InputUtil.get_connected_joypads()
	assert_object(joypads).is_not_null()

func test_get_joypad_name_returns_string():
	var name = InputUtil.get_joypad_name(0)
	assert_str(name).is_not_null()

func test_get_joypad_guid_returns_string():
	var guid = InputUtil.get_joypad_guid(0)
	assert_str(guid).is_not_null()

func test_is_joy_button_pressed_returns_bool():
	var result = InputUtil.is_joy_button_pressed(0, JOY_BUTTON_A)
	assert_bool(result is bool).is_true()

func test_get_joy_axis_returns_float():
	var axis = InputUtil.get_joy_axis(0, JOY_AXIS_LEFT_X)
	assert_bool(axis is float).is_true()

# === 测试: 按键字符串转换 ===

func test_key_from_string_returns_keycode():
	var keycode = InputUtil.key_from_string("A")
	assert_bool(keycode is int).is_true()

func test_key_from_string_with_empty_returns_zero():
	var keycode = InputUtil.key_from_string("")
	assert_int(keycode).is_equal(0)

func test_key_to_string_returns_string():
	var str_key = InputUtil.key_to_string(KEY_A)
	assert_str(str_key).is_not_null()

# === 测试: flush_buffered_events ===

func test_flush_buffered_events_does_not_crash():
	InputUtil.flush_buffered_events()
	# 不崩溃即通过

# === 测试: 光标 ===

func test_set_default_cursor_shape_does_not_crash():
	InputUtil.set_default_cursor_shape(Input.CURSOR_ARROW)
	# 不崩溃即通过

func test_get_current_cursor_shape_returns_int():
	var shape = InputUtil.get_current_cursor_shape()
	assert_bool(shape is int).is_true()

# === 测试: apply_deadzone ===

func test_apply_deadzone_removes_small_values():
	var result = InputUtil.apply_deadzone(0.05, 0.1)
	assert_float(result).is_equal(0.0)

func test_apply_deadzone_keeps_large_values():
	var result = InputUtil.apply_deadzone(0.5, 0.1)
	assert_float(result).is_greater(0.0)

func test_apply_deadzone_preserves_sign():
	var result = InputUtil.apply_deadzone(-0.5, 0.1)
	assert_float(result).is_less(0.0)
