extends RefCounted

## WebSocket工具类
## 封装WebSocket连接,支持实时通信
## 所有方法均为静态方法,无需实例化

## 连接服务器
## @param url: String - WebSocket服务器URL
## @param protocols: Array - 协议数组
## @return WebSocketPeer - WebSocket连接对象
static func connect_to_server(url: String, protocols: Array) -> WebSocketPeer:
	if url.is_empty():
		push_warning("URL is empty")
		return null
	
	var client = WebSocketPeer.new()
	var error = client.connect_to_url(url, protocols)
	if error != OK:
		push_error("Failed to connect to WebSocket server: %d" % error)
		return null
	
	return client

## 断开连接
## @param peer: WebSocketPeer - WebSocket连接对象
static func disconnect_from_server(peer: WebSocketPeer) -> void:
	if peer == null:
		return
	
	peer.close()

## 发送文本消息
## @param peer: WebSocketPeer - WebSocket连接对象
## @param message: String - 消息内容
## @return Error - 发送结果
static func send_text(peer: WebSocketPeer, message: String) -> Error:
	if peer == null:
		return ERR_INVALID_PARAMETER
	
	if message.is_empty():
		return OK
	
	return peer.send_text(message)

## 发送二进制数据
## @param peer: WebSocketPeer - WebSocket连接对象
## @param data: PackedByteArray - 二进制数据
## @return Error - 发送结果
static func send_binary(peer: WebSocketPeer, data: PackedByteArray) -> Error:
	if peer == null:
		return ERR_INVALID_PARAMETER
	
	if data.is_empty():
		return OK
	
	return peer.send(data, WebSocketPeer.WRITE_MODE_BINARY)

## 接收消息
## @param peer: WebSocketPeer - WebSocket连接对象
## @return Variant - 接收到的消息(String或PackedByteArray)
static func receive_message(peer: WebSocketPeer) -> Variant:
	if peer == null:
		return null
	
	# 轮询WebSocket状态
	peer.poll()
	
	# 检查是否有消息
	if peer.get_available_packet_count() > 0:
		var packet = peer.get_packet()
		var is_string = peer.was_string_packet()
		
		if is_string:
			return packet.get_string_from_utf8()
		else:
			return packet
	
	return null

## 检查连接状态
## @param peer: WebSocketPeer - WebSocket连接对象
## @return bool - 是否已连接
static func is_connected(peer: WebSocketPeer) -> bool:
	if peer == null:
		return false
	
	return peer.get_ready_state() == WebSocketPeer.STATE_OPEN

## 启用心跳
## @param peer: WebSocketPeer - WebSocket连接对象
## @param interval: float - 心跳间隔(秒)
static func enable_heartbeat(peer: WebSocketPeer, interval: float) -> void:
	if peer == null:
		return
	
	if interval <= 0:
		interval = 30.0
	
	# 创建心跳定时器
	var timer = Timer.new()
	var scene_tree = Engine.get_main_loop() as SceneTree
	if scene_tree and scene_tree.root:
		scene_tree.root.add_child(timer)
		timer.autostart = true
		timer.wait_time = interval
		timer.timeout.connect(func():
			if is_connected(peer):
				send_text(peer, "{\"type\": \"heartbeat\"}")
		)

## 启用自动重连
## @param peer: WebSocketPeer - WebSocket连接对象
## @param enabled: bool - 是否启用自动重连
## @param delay: float - 重连延迟(秒)
static func auto_reconnect(peer: WebSocketPeer, enabled: bool, delay: float) -> void:
	if peer == null:
		return
	
	if delay <= 0:
		delay = 5.0
	
	# 监听连接状态变化
	# 注意：这需要在应用层实现更复杂的重连逻辑
