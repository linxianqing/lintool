extends RefCounted

## 事件总线类
## 提供全局事件发布订阅机制,解耦模块间通信
## 所有方法均为静态方法,无需实例化

## 事件订阅者存储 {event_name: [{callback, priority}]}
static var _subscribers: Dictionary = {}

## 延迟事件队列
static var _deferred_events: Array = []

## 订阅事件
## @param event_name: String - 事件名称
## @param callback: Callable - 回调函数
## @param priority: int - 优先级(数字越大优先级越高)
static func subscribe(event_name: String, callback: Callable, priority: int = 0) -> void:
	if event_name.is_empty():
		push_warning("Event name is empty")
		return
	
	if not callback.is_valid():
		push_warning("Callback is invalid")
		return
	
	if priority < 0:
		priority = 0
	
	# 初始化订阅者列表
	if not _subscribers.has(event_name):
		_subscribers[event_name] = []
	
	# 检查是否已订阅
	for sub in _subscribers[event_name]:
		if sub.callback == callback:
			push_warning("Callback already subscribed to event: " + event_name)
			return
	
	# 添加订阅者
	_subscribers[event_name].append({
		"callback": callback,
		"priority": priority
	})
	
	# 按优先级排序(降序)
	_subscribers[event_name].sort_custom(func(a, b): return a.priority > b.priority)

## 取消订阅
## @param event_name: String - 事件名称
## @param callback: Callable - 回调函数
static func unsubscribe(event_name: String, callback: Callable) -> void:
	if event_name.is_empty():
		return
	
	if not _subscribers.has(event_name):
		return
	
	# 查找并移除订阅者
	var subscribers = _subscribers[event_name]
	for i in range(subscribers.size() - 1, -1, -1):
		if subscribers[i].callback == callback:
			subscribers.remove_at(i)
			break
	
	# 如果没有订阅者了,移除事件
	if subscribers.is_empty():
		_subscribers.erase(event_name)

## 发布事件
## @param event_name: String - 事件名称
## @param data: Variant - 事件数据
static func publish(event_name: String, data: Variant = null) -> void:
	if event_name.is_empty():
		return
	
	if not _subscribers.has(event_name):
		return
	
	var subscribers = _subscribers[event_name].duplicate()
	
	for sub in subscribers:
		if sub.callback.is_valid():
			sub.callback.call(data)

## 延迟发布事件(下一帧)
## @param event_name: String - 事件名称
## @param data: Variant - 事件数据
static func publish_deferred(event_name: String, data: Variant = null) -> void:
	if event_name.is_empty():
		return
	
	_deferred_events.append({
		"event_name": event_name,
		"data": data
	})
	
	# 在下一帧处理延迟事件
	var scene_tree = Engine.get_main_loop() as SceneTree
	if scene_tree:
		scene_tree.process_frame.connect(_process_deferred_events, CONNECT_ONE_SHOT)

## 处理延迟事件
static func _process_deferred_events() -> void:
	var events = _deferred_events.duplicate()
	_deferred_events.clear()
	
	for event in events:
		publish(event.event_name, event.data)

## 清除事件所有订阅
## @param event_name: String - 事件名称
static func clear_event(event_name: String) -> void:
	if event_name.is_empty():
		return
	
	_subscribers.erase(event_name)

## 检查是否有订阅者
## @param event_name: String - 事件名称
## @return bool - 是否有订阅者
static func has_subscribers(event_name: String) -> bool:
	if event_name.is_empty():
		return false
	
	return _subscribers.has(event_name) and _subscribers[event_name].size() > 0

## 获取订阅者数量
## @param event_name: String - 事件名称
## @return int - 订阅者数量
static func get_subscriber_count(event_name: String) -> int:
	if event_name.is_empty():
		return 0
	
	if not _subscribers.has(event_name):
		return 0
	
	return _subscribers[event_name].size()

## 清除所有事件订阅
static func clear_all() -> void:
	_subscribers.clear()
	_deferred_events.clear()

## 获取所有事件名称
## @return Array - 事件名称数组
static func get_all_events() -> Array:
	return _subscribers.keys()

## 获取事件的订阅者列表(用于调试)
## @param event_name: String - 事件名称
## @return Array - 订阅者信息数组
static func get_event_subscribers(event_name: String) -> Array:
	if not _subscribers.has(event_name):
		return []
	
	var result = []
	for sub in _subscribers[event_name]:
		result.append({
			"priority": sub.priority,
			"callback_valid": sub.callback.is_valid()
		})
	
	return result
