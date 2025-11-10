extends GdUnitTestSuite

# StateMachine 工具类测试套件
# 测试覆盖: 状态机创建、状态切换、转换条件等功能

const StateMachine = preload("res://addons/lintool/advanced/state_machine.gd")

var enter_called: bool = false
var exit_called: bool = false
var update_called: bool = false

func before_test():
	enter_called = false
	exit_called = false
	update_called = false

# === 测试: create_state_machine ===

func test_create_state_machine_basic():
	var states = {
		"idle": {
			"on_enter": func(): pass
		},
		"running": {
			"on_enter": func(): pass
		}
	}
	
	var fsm = StateMachine.create_state_machine(states, "idle")
	assert_object(fsm).is_not_null()

func test_create_state_machine_empty_states():
	var fsm = StateMachine.create_state_machine({}, "idle")
	assert_object(fsm).is_null()

func test_create_state_machine_invalid_initial():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "nonexistent")
	assert_object(fsm).is_null()

func test_create_state_machine_calls_on_enter():
	var states = {
		"idle": {
			"on_enter": func(): enter_called = true
		}
	}
	
	var fsm = StateMachine.create_state_machine(states, "idle")
	assert_bool(enter_called).is_true()

# === 测试: add_state ===

func test_add_state_basic():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.add_state(fsm, "running", {
		"on_enter": func(): pass
	})
	
	var all_states = StateMachine.get_all_states(fsm)
	assert_array(all_states).contains(["idle", "running"])

func test_add_state_null_fsm():
	StateMachine.add_state(null, "test", {})
	# 不应崩溃

func test_add_state_empty_name():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.add_state(fsm, "", {})
	# 不应崩溃

# === 测试: add_transition ===

func test_add_transition_basic():
	var states = {
		"idle": {},
		"running": {}
	}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.add_transition(fsm, "idle", "running", func(): return true)
	# 不应崩溃

func test_add_transition_null_fsm():
	StateMachine.add_transition(null, "idle", "running", func(): return true)
	# 不应崩溃

func test_add_transition_empty_states():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.add_transition(fsm, "", "", func(): return true)
	# 不应崩溃

# === 测试: change_state ===

func test_change_state_basic():
	var states = {
		"idle": {},
		"running": {}
	}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	var result = StateMachine.change_state(fsm, "running", true)
	assert_bool(result).is_true()
	assert_str(StateMachine.get_current_state(fsm)).is_equal("running")

func test_change_state_null_fsm():
	var result = StateMachine.change_state(null, "test", false)
	assert_bool(result).is_false()

func test_change_state_same_state():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	var result = StateMachine.change_state(fsm, "idle", true)
	assert_bool(result).is_false()

func test_change_state_nonexistent():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	var result = StateMachine.change_state(fsm, "nonexistent", true)
	assert_bool(result).is_false()

func test_change_state_calls_callbacks():
	var states = {
		"idle": {
			"on_exit": func(): exit_called = true
		},
		"running": {
			"on_enter": func(): enter_called = true
		}
	}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.change_state(fsm, "running", true)
	
	assert_bool(exit_called).is_true()
	assert_bool(enter_called).is_true()

func test_change_state_with_condition():
	var allow_transition = false
	var states = {
		"idle": {},
		"running": {}
	}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.add_transition(fsm, "idle", "running", func(): return allow_transition)
	
	# 条件不满足
	var result1 = StateMachine.change_state(fsm, "running", false)
	assert_bool(result1).is_false()
	
	# 条件满足
	allow_transition = true
	var result2 = StateMachine.change_state(fsm, "running", false)
	assert_bool(result2).is_true()

# === 测试: get_current_state ===

func test_get_current_state_basic():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	assert_str(StateMachine.get_current_state(fsm)).is_equal("idle")

func test_get_current_state_null():
	assert_str(StateMachine.get_current_state(null)).is_empty()

# === 测试: get_previous_state ===

func test_get_previous_state_basic():
	var states = {"idle": {}, "running": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.change_state(fsm, "running", true)
	assert_str(StateMachine.get_previous_state(fsm)).is_equal("idle")

func test_get_previous_state_null():
	assert_str(StateMachine.get_previous_state(null)).is_empty()

# === 测试: can_transition ===

func test_can_transition_true():
	var states = {"idle": {}, "running": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.add_transition(fsm, "idle", "running", func(): return true)
	assert_bool(StateMachine.can_transition(fsm, "running")).is_true()

func test_can_transition_false():
	var states = {"idle": {}, "running": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.add_transition(fsm, "idle", "running", func(): return false)
	assert_bool(StateMachine.can_transition(fsm, "running")).is_false()

func test_can_transition_null():
	assert_bool(StateMachine.can_transition(null, "test")).is_false()

# === 测试: push_state / pop_state ===

func test_push_pop_state_basic():
	var states = {"idle": {}, "menu": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.push_state(fsm, "menu")
	assert_str(StateMachine.get_current_state(fsm)).is_equal("menu")
	
	var popped = StateMachine.pop_state(fsm)
	assert_str(popped).is_equal("idle")
	assert_str(StateMachine.get_current_state(fsm)).is_equal("idle")

func test_push_state_null():
	StateMachine.push_state(null, "test")
	# 不应崩溃

func test_pop_state_empty_stack():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	var popped = StateMachine.pop_state(fsm)
	assert_str(popped).is_empty()

# === 测试: update ===

func test_update_basic():
	var states = {
		"idle": {
			"on_update": func(delta): update_called = true
		}
	}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.update(fsm, 0.016)
	assert_bool(update_called).is_true()

func test_update_null():
	StateMachine.update(null, 0.016)
	# 不应崩溃

# === 测试: get_all_states ===

func test_get_all_states_basic():
	var states = {"idle": {}, "running": {}, "jumping": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	var all_states = StateMachine.get_all_states(fsm)
	assert_array(all_states).has_size(3)
	assert_array(all_states).contains(["idle", "running", "jumping"])

func test_get_all_states_null():
	var all_states = StateMachine.get_all_states(null)
	assert_array(all_states).is_empty()

# === 测试: get_stack_size ===

func test_get_stack_size_zero():
	var states = {"idle": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	assert_int(StateMachine.get_stack_size(fsm)).is_equal(0)

func test_get_stack_size_after_push():
	var states = {"idle": {}, "menu": {}}
	var fsm = StateMachine.create_state_machine(states, "idle")
	
	StateMachine.push_state(fsm, "menu")
	assert_int(StateMachine.get_stack_size(fsm)).is_equal(1)

func test_get_stack_size_null():
	assert_int(StateMachine.get_stack_size(null)).is_equal(0)

# === 综合测试: 完整状态机流程 ===

func test_complete_state_machine_flow():
	var enter_count = 0
	var exit_count = 0
	
	var states = {
		"idle": {
			"on_enter": func(): enter_count += 1,
			"on_exit": func(): exit_count += 1
		},
		"patrol": {
			"on_enter": func(): enter_count += 1,
			"on_exit": func(): exit_count += 1
		},
		"chase": {
			"on_enter": func(): enter_count += 1
		}
	}
	
	var fsm = StateMachine.create_state_machine(states, "idle")
	assert_str(StateMachine.get_current_state(fsm)).is_equal("idle")
	
	# 添加转换
	StateMachine.add_transition(fsm, "idle", "patrol", func(): return true)
	StateMachine.add_transition(fsm, "patrol", "chase", func(): return true)
	
	# 切换到patrol
	StateMachine.change_state(fsm, "patrol", false)
	assert_str(StateMachine.get_current_state(fsm)).is_equal("patrol")
	assert_str(StateMachine.get_previous_state(fsm)).is_equal("idle")
	
	# 切换到chase
	StateMachine.change_state(fsm, "chase", false)
	assert_str(StateMachine.get_current_state(fsm)).is_equal("chase")
	
	# 验证回调调用
	assert_int(enter_count).is_equal(3)
	assert_int(exit_count).is_equal(2)
