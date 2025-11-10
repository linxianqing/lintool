extends RefCounted

## 状态机工具类
## 提供通用状态机实现,管理状态转换和历史
## 所有方法均为静态方法,无需实例化

## 创建状态机
## @param states: Dictionary - 状态定义字典
## @param initial_state: String - 初始状态名称
## @return Object - 状态机实例
static func create_state_machine(states: Dictionary, initial_state: String) -> Object:
	if states.is_empty():
		push_error("States dictionary is empty")
		return null
	
	if not states.has(initial_state):
		push_error("Initial state not found: " + initial_state)
		return null
	
	var fsm = StateMachineInstance.new()
	fsm.states = states
	fsm.current_state = initial_state
	fsm.previous_state = ""
	fsm.transitions = {}
	fsm.state_stack = []
	
	# 调用初始状态的on_enter
	if states[initial_state].has("on_enter"):
		var on_enter = states[initial_state]["on_enter"]
		if on_enter is Callable and on_enter.is_valid():
			on_enter.call()
	
	return fsm

## 添加状态
## @param sm: Object - 状态机实例
## @param state_name: String - 状态名称
## @param callbacks: Dictionary - 回调函数字典
static func add_state(sm: Object, state_name: String, callbacks: Dictionary) -> void:
	if sm == null:
		push_warning("State machine is null")
		return
	
	if state_name.is_empty():
		push_warning("State name is empty")
		return
	
	sm.states[state_name] = callbacks

## 添加转换条件
## @param sm: Object - 状态机实例
## @param from: String - 源状态
## @param to: String - 目标状态
## @param condition: Callable - 转换条件函数
static func add_transition(sm: Object, from: String, to: String, condition: Callable) -> void:
	if sm == null:
		return
	
	if from.is_empty() or to.is_empty():
		return
	
	if not condition.is_valid():
		push_warning("Transition condition is invalid")
		return
	
	var key = from + "->" + to
	sm.transitions[key] = condition

## 切换状态
## @param sm: Object - 状态机实例
## @param new_state: String - 新状态名称
## @param force: bool - 是否强制切换(忽略转换条件)
## @return bool - 是否成功切换
static func change_state(sm: Object, new_state: String, force: bool = false) -> bool:
	if sm == null:
		return false
	
	if new_state.is_empty():
		return false
	
	if not sm.states.has(new_state):
		push_warning("State not found: " + new_state)
		return false
	
	# 相同状态不切换
	if sm.current_state == new_state:
		return false
	
	# 检查转换条件(除非强制)
	if not force:
		var key = sm.current_state + "->" + new_state
		if sm.transitions.has(key):
			var condition = sm.transitions[key]
			if condition.is_valid() and not condition.call():
				return false
	
	# 调用当前状态的on_exit
	if sm.states[sm.current_state].has("on_exit"):
		var on_exit = sm.states[sm.current_state]["on_exit"]
		if on_exit is Callable and on_exit.is_valid():
			on_exit.call()
	
	# 切换状态
	sm.previous_state = sm.current_state
	sm.current_state = new_state
	
	# 调用新状态的on_enter
	if sm.states[new_state].has("on_enter"):
		var on_enter = sm.states[new_state]["on_enter"]
		if on_enter is Callable and on_enter.is_valid():
			on_enter.call()
	
	return true

## 获取当前状态
## @param sm: Object - 状态机实例
## @return String - 当前状态名称
static func get_current_state(sm: Object) -> String:
	if sm == null:
		return ""
	
	return sm.current_state

## 获取上一个状态
## @param sm: Object - 状态机实例
## @return String - 上一个状态名称
static func get_previous_state(sm: Object) -> String:
	if sm == null:
		return ""
	
	return sm.previous_state

## 检查是否可以转换到指定状态
## @param sm: Object - 状态机实例
## @param to_state: String - 目标状态
## @return bool - 是否可以转换
static func can_transition(sm: Object, to_state: String) -> bool:
	if sm == null:
		return false
	
	if to_state.is_empty():
		return false
	
	if not sm.states.has(to_state):
		return false
	
	var key = sm.current_state + "->" + to_state
	if not sm.transitions.has(key):
		return false
	
	var condition = sm.transitions[key]
	if not condition.is_valid():
		return false
	
	return condition.call()

## 压入状态栈
## @param sm: Object - 状态机实例
## @param state: String - 状态名称
static func push_state(sm: Object, state: String) -> void:
	if sm == null:
		return
	
	if state.is_empty():
		return
	
	# 保存当前状态到栈
	sm.state_stack.append(sm.current_state)
	
	# 切换到新状态
	change_state(sm, state, true)

## 弹出状态栈
## @param sm: Object - 状态机实例
## @return String - 弹出的状态名称
static func pop_state(sm: Object) -> String:
	if sm == null:
		return ""
	
	if sm.state_stack.is_empty():
		return ""
	
	# 从栈中弹出状态
	var previous = sm.state_stack.pop_back()
	
	# 切换回上一个状态
	change_state(sm, previous, true)
	
	return previous

## 更新状态机(调用当前状态的on_update)
## @param sm: Object - 状态机实例
## @param delta: float - 帧间隔时间
static func update(sm: Object, delta: float) -> void:
	if sm == null:
		return
	
	if sm.states[sm.current_state].has("on_update"):
		var on_update = sm.states[sm.current_state]["on_update"]
		if on_update is Callable and on_update.is_valid():
			on_update.call(delta)

## 获取所有状态名称
## @param sm: Object - 状态机实例
## @return Array - 状态名称数组
static func get_all_states(sm: Object) -> Array:
	if sm == null:
		return []
	
	return sm.states.keys()

## 获取状态栈大小
## @param sm: Object - 状态机实例
## @return int - 栈大小
static func get_stack_size(sm: Object) -> int:
	if sm == null:
		return 0
	
	return sm.state_stack.size()

## 状态机实例类
class StateMachineInstance extends RefCounted:
	var states: Dictionary = {}
	var current_state: String = ""
	var previous_state: String = ""
	var transitions: Dictionary = {}
	var state_stack: Array = []
