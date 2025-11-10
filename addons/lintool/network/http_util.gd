extends RefCounted

## HTTP工具类
## 封装HTTP请求,简化网络通信
## 所有方法均为静态方法,无需实例化

## GET请求
## @param url: String - 请求URL
## @param headers: Dictionary - 请求头
## @param callback: Callable - 回调函数(result, response_code, headers, body)
## @return HTTPRequest - 请求对象
static func request_get(url: String, headers: Dictionary, callback: Callable) -> HTTPRequest:
	if url.is_empty():
		push_warning("URL is empty")
		return null
	
	if not callback.is_valid():
		push_warning("Callback is invalid")
		return null
	
	var http_request = _create_http_request(callback)
	if not http_request:
		return null
	
	var error = http_request.request(url, _dict_to_string_array(headers), HTTPClient.METHOD_GET)
	if error != OK:
		push_error("Failed to send GET request: %d" % error)
		return null
	
	return http_request

## POST请求
## @param url: String - 请求URL
## @param data: Variant - 请求数据
## @param headers: Dictionary - 请求头
## @param callback: Callable - 回调函数
## @return HTTPRequest - 请求对象
static func request_post(url: String, data: Variant, headers: Dictionary, callback: Callable) -> HTTPRequest:
	if url.is_empty():
		push_warning("URL is empty")
		return null
	
	if not callback.is_valid():
		push_warning("Callback is invalid")
		return null
	
	var http_request = _create_http_request(callback)
	if not http_request:
		return null
	
	var body_data = _prepare_request_body(data, headers)
	var error = http_request.request(url, _dict_to_string_array(headers), HTTPClient.METHOD_POST, body_data)
	if error != OK:
		push_error("Failed to send POST request: %d" % error)
		return null
	
	return http_request

## PUT请求
## @param url: String - 请求URL
## @param data: Variant - 请求数据
## @param headers: Dictionary - 请求头
## @param callback: Callable - 回调函数
## @return HTTPRequest - 请求对象
static func request_put(url: String, data: Variant, headers: Dictionary, callback: Callable) -> HTTPRequest:
	if url.is_empty():
		push_warning("URL is empty")
		return null
	
	if not callback.is_valid():
		push_warning("Callback is invalid")
		return null
	
	var http_request = _create_http_request(callback)
	if not http_request:
		return null
	
	var body_data = _prepare_request_body(data, headers)
	var error = http_request.request(url, _dict_to_string_array(headers), HTTPClient.METHOD_PUT, body_data)
	if error != OK:
		push_error("Failed to send PUT request: %d" % error)
		return null
	
	return http_request

## DELETE请求
## @param url: String - 请求URL
## @param headers: Dictionary - 请求头
## @param callback: Callable - 回调函数
## @return HTTPRequest - 请求对象
static func request_delete(url: String, headers: Dictionary, callback: Callable) -> HTTPRequest:
	if url.is_empty():
		push_warning("URL is empty")
		return null
	
	if not callback.is_valid():
		push_warning("Callback is invalid")
		return null
	
	var http_request = _create_http_request(callback)
	if not http_request:
		return null
	
	var error = http_request.request(url, _dict_to_string_array(headers), HTTPClient.METHOD_DELETE)
	if error != OK:
		push_error("Failed to send DELETE request: %d" % error)
		return null
	
	return http_request

## 下载文件
## @param url: String - 文件URL
## @param save_path: String - 保存路径
## @param progress_callback: Callable - 进度回调(downloaded, total)
## @return HTTPRequest - 请求对象
static func download_file(url: String, save_path: String, progress_callback: Callable) -> HTTPRequest:
	if url.is_empty():
		push_warning("URL is empty")
		return null
	
	if save_path.is_empty():
		push_warning("Save path is empty")
		return null
	
	var http_request = _create_http_request(func(result, response_code, headers, body):
		if result == HTTPRequest.RESULT_SUCCESS and response_code == 200:
			var file = FileAccess.open(save_path, FileAccess.WRITE)
			if file:
				file.store_buffer(body)
				file.close()
		
		if progress_callback.is_valid():
			progress_callback.call(0, 0)  # 简化处理
	)
	
	if not http_request:
		return null
	
	# 启用下载进度
	http_request.download_file = save_path
	
	var error = http_request.request(url)
	if error != OK:
		push_error("Failed to start download: %d" % error)
		return null
	
	return http_request

## 设置超时
## @param request: HTTPRequest - 请求对象
## @param seconds: float - 超时时间(秒)
static func set_timeout(request: HTTPRequest, seconds: float) -> void:
	if request == null:
		return
	
	if seconds <= 0:
		seconds = 30.0
	
	request.timeout = seconds

## 取消请求
## @param request: HTTPRequest - 请求对象
static func cancel_request(request: HTTPRequest) -> void:
	if request == null:
		return
	
	request.cancel_request()

## 解析JSON响应
## @param response: PackedByteArray - 响应数据
## @return Variant - 解析后的数据
static func parse_json_response(response: PackedByteArray) -> Variant:
	if response.is_empty():
		return null
	
	var json_str = response.get_string_from_utf8()
	if json_str.is_empty():
		return null
	
	var json = JSON.new()
	var error = json.parse(json_str)
	if error != OK:
		push_error("Failed to parse JSON: %s" % json_str)
		return null
	
	return json.data

## 创建HTTP请求对象
static func _create_http_request(callback: Callable) -> HTTPRequest:
	var http_request = HTTPRequest.new()
	
	# 添加到场景树
	var scene_tree = Engine.get_main_loop() as SceneTree
	if scene_tree and scene_tree.root:
		scene_tree.root.add_child(http_request)
	
	# 连接完成信号
	if callback.is_valid():
		http_request.request_completed.connect(func(result, response_code, headers, body):
			callback.call(result, response_code, headers, body)
			# 延迟释放
			http_request.call_deferred("queue_free")
		)
	
	return http_request

## 将字典转换为字符串数组
static func _dict_to_string_array(dict: Dictionary) -> Array:
	var result = []
	for key in dict:
		result.append("%s: %s" % [key, dict[key]])
	return result

## 准备请求体数据
static func _prepare_request_body(data: Variant, headers: Dictionary) -> String:
	if data is Dictionary:
		# 自动设置Content-Type为JSON
		if not headers.has("Content-Type"):
			headers["Content-Type"] = "application/json"
		return JSON.stringify(data)
	elif data is String:
		return data
	else:
		return str(data)
