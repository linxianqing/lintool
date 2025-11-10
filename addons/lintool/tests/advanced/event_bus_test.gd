extends GdUnitTestSuite

# EventBus 工具类测试套件
# 测试覆盖: 事件订阅、发布、取消订阅等功能

const EventBus = preload("res://addons/lintool/advanced/event_bus.gd")

var callback_called: bool = false
var callback_data: Variant = null
var callback_count: int = 0

func before_test():
	callback_called = false
	callback_data = null
	callback_count = 0
	EventBus.clear_all()

func after_test():
	EventBus.clear_all()

# === 测试: subscribe ===

func test_subscribe_basic():
	EventBus.subscribe("test_event", _test_callback)
	assert_bool(EventBus.has_subscribers("test_event")).is_true()

func test_subscribe_empty_event():
	EventBus.subscribe("", _test_callback)
	# 不应崩溃

func test_subscribe_invalid_callback():
	EventBus.subscribe("test_event", Callable())
	# 不应崩溃

func test_subscribe_with_priority():
	EventBus.subscribe("test_event", _test_callback, 10)
	assert_bool(EventBus.has_subscribers("test_event")).is_true()

func test_subscribe_duplicate():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.subscribe("test_event", _test_callback)
	# 应该只订阅一次
	assert_int(EventBus.get_subscriber_count("test_event")).is_equal(1)

# === 测试: unsubscribe ===

func test_unsubscribe_basic():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.unsubscribe("test_event", _test_callback)
	assert_bool(EventBus.has_subscribers("test_event")).is_false()

func test_unsubscribe_empty_event():
	EventBus.unsubscribe("", _test_callback)
	# 不应崩溃

func test_unsubscribe_nonexistent():
	EventBus.unsubscribe("nonexistent", _test_callback)
	# 不应崩溃

# === 测试: publish ===

func test_publish_basic():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.publish("test_event", "test_data")
	
	await get_tree().process_frame
	assert_bool(callback_called).is_true()
	assert_str(callback_data).is_equal("test_data")

func test_publish_empty_event():
	EventBus.publish("", "data")
	# 不应崩溃

func test_publish_no_subscribers():
	EventBus.publish("nonexistent", "data")
	# 不应崩溃

func test_publish_null_data():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.publish("test_event", null)
	
	await get_tree().process_frame
	assert_bool(callback_called).is_true()

func test_publish_multiple_subscribers():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.subscribe("test_event", _test_callback_2)
	EventBus.publish("test_event", "data")
	
	await get_tree().process_frame
	assert_int(callback_count).is_equal(2)

# === 测试: publish_deferred ===

func test_publish_deferred_basic():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.publish_deferred("test_event", "deferred_data")
	
	# 应该在下一帧执行
	await get_tree().process_frame
	await get_tree().process_frame
	
	assert_bool(callback_called).is_true()

func test_publish_deferred_empty_event():
	EventBus.publish_deferred("", "data")
	# 不应崩溃

# === 测试: clear_event ===

func test_clear_event_basic():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.clear_event("test_event")
	
	assert_bool(EventBus.has_subscribers("test_event")).is_false()

func test_clear_event_empty():
	EventBus.clear_event("")
	# 不应崩溃

func test_clear_event_nonexistent():
	EventBus.clear_event("nonexistent")
	# 不应崩溃

# === 测试: has_subscribers ===

func test_has_subscribers_true():
	EventBus.subscribe("test_event", _test_callback)
	assert_bool(EventBus.has_subscribers("test_event")).is_true()

func test_has_subscribers_false():
	assert_bool(EventBus.has_subscribers("nonexistent")).is_false()

func test_has_subscribers_empty():
	assert_bool(EventBus.has_subscribers("")).is_false()

# === 测试: get_subscriber_count ===

func test_get_subscriber_count_zero():
	assert_int(EventBus.get_subscriber_count("nonexistent")).is_equal(0)

func test_get_subscriber_count_one():
	EventBus.subscribe("test_event", _test_callback)
	assert_int(EventBus.get_subscriber_count("test_event")).is_equal(1)

func test_get_subscriber_count_multiple():
	EventBus.subscribe("test_event", _test_callback)
	EventBus.subscribe("test_event", _test_callback_2)
	assert_int(EventBus.get_subscriber_count("test_event")).is_equal(2)

func test_get_subscriber_count_empty():
	assert_int(EventBus.get_subscriber_count("")).is_equal(0)

# === 测试: clear_all ===

func test_clear_all_basic():
	EventBus.subscribe("event1", _test_callback)
	EventBus.subscribe("event2", _test_callback_2)
	
	EventBus.clear_all()
	
	assert_bool(EventBus.has_subscribers("event1")).is_false()
	assert_bool(EventBus.has_subscribers("event2")).is_false()

# === 测试: get_all_events ===

func test_get_all_events_empty():
	var events = EventBus.get_all_events()
	assert_array(events).is_empty()

func test_get_all_events_multiple():
	EventBus.subscribe("event1", _test_callback)
	EventBus.subscribe("event2", _test_callback)
	
	var events = EventBus.get_all_events()
	assert_array(events).has_size(2)
	assert_array(events).contains(["event1", "event2"])

# === 测试: get_event_subscribers ===

func test_get_event_subscribers_basic():
	EventBus.subscribe("test_event", _test_callback, 5)
	var subs = EventBus.get_event_subscribers("test_event")
	
	assert_array(subs).has_size(1)
	assert_int(subs[0].priority).is_equal(5)

func test_get_event_subscribers_nonexistent():
	var subs = EventBus.get_event_subscribers("nonexistent")
	assert_array(subs).is_empty()

# === 测试: 优先级 ===

func test_priority_ordering():
	var order = []
	
	EventBus.subscribe("test_event", func(d): order.append(1), 1)
	EventBus.subscribe("test_event", func(d): order.append(3), 3)
	EventBus.subscribe("test_event", func(d): order.append(2), 2)
	
	EventBus.publish("test_event", null)
	await get_tree().process_frame
	
	assert_array(order).is_equal([3, 2, 1])

# === 综合测试: 完整事件流程 ===

func test_complete_event_flow():
	# 订阅
	EventBus.subscribe("player_died", _test_callback)
	EventBus.subscribe("player_died", _test_callback_2, 10)
	
	# 检查订阅
	assert_bool(EventBus.has_subscribers("player_died")).is_true()
	assert_int(EventBus.get_subscriber_count("player_died")).is_equal(2)
	
	# 发布事件
	EventBus.publish("player_died", {"cause": "enemy"})
	await get_tree().process_frame
	assert_int(callback_count).is_equal(2)
	
	# 取消订阅
	EventBus.unsubscribe("player_died", _test_callback)
	assert_int(EventBus.get_subscriber_count("player_died")).is_equal(1)
	
	# 清除事件
	EventBus.clear_event("player_died")
	assert_bool(EventBus.has_subscribers("player_died")).is_false()

# 辅助回调函数
func _test_callback(data):
	callback_called = true
	callback_data = data
	callback_count += 1

func _test_callback_2(data):
	callback_count += 1
