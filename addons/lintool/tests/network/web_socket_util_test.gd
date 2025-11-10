extends GdUnitTestSuite

# WebSocketUtil 工具类测试套件
# 测试覆盖: WebSocket连接、消息发送接收等功能

const WebSocketUtil = preload("res://addons/lintool/network/web_socket_util.gd")

# === 测试: connect_to_server ===

func test_connect_to_server_basic():
	// 注意：这需要实际的WebSocket服务器
	// 在测试环境中可能无法连接
	var peer = WebSocketUtil.connect_to_server("wss://echo.websocket.org", [])
	// 只测试不崩溃，实际连接可能失败
	if peer != null:
		peer.queue_free()

func test_connect_to_server_empty_url():
	var peer = WebSocketUtil.connect_to_server("", [])
	assert_object(peer).is_null()

func test_connect_to_server_null():
	var peer = WebSocketUtil.connect_to_server(null, [])
	assert_object(peer).is_null()

# === 测试: disconnect_from_server ===

func test_disconnect_from_server_basic():
	var peer = WebSocketPeer.new()
	WebSocketUtil.disconnect_from_server(peer)
	// 不应崩溃
	peer.queue_free()

func test_disconnect_from_server_null():
	WebSocketUtil.disconnect_from_server(null)
	// 不应崩溃

# === 测试: send_text ===

func test_send_text_basic():
	var peer = WebSocketPeer.new()
	var error = WebSocketUtil.send_text(peer, "Hello World")
	// 未连接的peer会返回错误
	assert_int(error).is_not_equal(OK)
	peer.queue_free()

func test_send_text_empty_message():
	var peer = WebSocketPeer.new()
	var error = WebSocketUtil.send_text(peer, "")
	assert_int(error).is_equal(OK)  // 空消息应该返回OK
	peer.queue_free()

func test_send_text_null_peer():
	var error = WebSocketUtil.send_text(null, "Hello")
	assert_int(error).is_equal(ERR_INVALID_PARAMETER)

func test_send_text_null_message():
	var peer = WebSocketPeer.new()
	var error = WebSocketUtil.send_text(peer, null)
	assert_int(error).is_equal(OK)  // null转换为字符串应该是OK
	peer.queue_free()

# === 测试: send_binary ===

func test_send_binary_basic():
	var peer = WebSocketPeer.new()
	var data = PackedByteArray([1, 2, 3, 4])
	var error = WebSocketUtil.send_binary(peer, data)
	// 未连接的peer会返回错误
	assert_int(error).is_not_equal(OK)
	peer.queue_free()

func test_send_binary_empty_data():
	var peer = WebSocketPeer.new()
	var error = WebSocketUtil.send_binary(peer, PackedByteArray())
	assert_int(error).is_equal(OK)  // 空数据应该返回OK
	peer.queue_free()

func test_send_binary_null_peer():
	var data = PackedByteArray([1, 2, 3])
	var error = WebSocketUtil.send_binary(null, data)
	assert_int(error).is_equal(ERR_INVALID_PARAMETER)

func test_send_binary_null_data():
	var peer = WebSocketPeer.new()
	var error = WebSocketUtil.send_binary(peer, null)
	assert_int(error).is_equal(OK)  // null数据应该返回OK
	peer.queue_free()

# === 测试: receive_message ===

func test_receive_message_null_peer():
	var message = WebSocketUtil.receive_message(null)
	assert_object(message).is_null()

func test_receive_message_basic():
	var peer = WebSocketPeer.new()
	var message = WebSocketUtil.receive_message(peer)
	// 未连接的peer应该返回null
	assert_object(message).is_null()
	peer.queue_free()

# === 测试: is_connected ===

func test_is_connected_null_peer():
	var connected = WebSocketUtil.is_connected(null)
	assert_bool(connected).is_false()

func test_is_connected_basic():
	var peer = WebSocketPeer.new()
	var connected = WebSocketUtil.is_connected(peer)
	assert_bool(connected).is_false()  // 未连接的peer
	peer.queue_free()

# === 测试: enable_heartbeat ===

func test_enable_heartbeat_basic():
	var peer = WebSocketPeer.new()
	WebSocketUtil.enable_heartbeat(peer, 30.0)
	// 不应崩溃
	peer.queue_free()

func test_enable_heartbeat_null_peer():
	WebSocketUtil.enable_heartbeat(null, 30.0)
	// 不应崩溃

func test_enable_heartbeat_negative_interval():
	var peer = WebSocketPeer.new()
	WebSocketUtil.enable_heartbeat(peer, -5.0)
	// 应该使用默认值
	peer.queue_free()

# === 测试: auto_reconnect ===

func test_auto_reconnect_basic():
	var peer = WebSocketPeer.new()
	WebSocketUtil.auto_reconnect(peer, true, 5.0)
	// 不应崩溃
	peer.queue_free()

func test_auto_reconnect_null_peer():
	WebSocketUtil.auto_reconnect(null, true, 5.0)
	// 不应崩溃

func test_auto_reconnect_negative_delay():
	var peer = WebSocketPeer.new()
	WebSocketUtil.auto_reconnect(peer, true, -2.0)
	// 应该使用默认值
	peer.queue_free()

# === 综合测试: WebSocket基本流程 ===

// func test_websocket_basic_flow():
	// 由于异步特性，暂时禁用此测试
	// 这个测试需要实际的WebSocket服务器
	// 在测试环境中可能无法完整执行
	
	/*
	var peer = WebSocketUtil.connect_to_server("wss://echo.websocket.org", [])
	if peer != null:
		// 等待连接建立
		var start_time = Time.get_ticks_msec()
		while not WebSocketUtil.is_connected(peer) and Time.get_ticks_msec() - start_time < 5000:
			peer.poll()
		
		if WebSocketUtil.is_connected(peer):
			// 发送消息
			var error = WebSocketUtil.send_text(peer, "Hello WebSocket")
			assert_int(error).is_equal(OK)
			
			// 接收消息
			var message = WebSocketUtil.receive_message(peer)
			// 可能接收到消息
			
		WebSocketUtil.disconnect_from_server(peer)
		peer.queue_free()
	*/