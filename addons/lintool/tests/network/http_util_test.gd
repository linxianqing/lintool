extends GdUnitTestSuite

# HttpUtil 工具类测试套件
# 测试覆盖: HTTP请求、文件下载、JSON解析等功能

const HttpUtil = preload("res://addons/lintool/network/http_util.gd")

var callback_called: bool = false
var callback_result: Variant = null

func before_test():
	callback_called = false
	callback_result = null

func after_test():
	callback_called = false
	callback_result = null

# === 测试: request_get ===

func test_request_get_basic():
	var request = HttpUtil.request_get("https://httpbin.org/get", {}, _test_callback)
	assert_object(request).is_not_null()

func test_request_get_empty_url():
	var request = HttpUtil.request_get("", {}, _test_callback)
	assert_object(request).is_null()

func test_request_get_null_callback():
	var request = HttpUtil.request_get("https://httpbin.org/get", {}, Callable())
	# 应该处理无效回调

# === 测试: request_post ===

func test_request_post_basic():
	var data = {"key": "value"}
	var headers = {"Content-Type": "application/json"}
	var request = HttpUtil.request_post("https://httpbin.org/post", data, headers, _test_callback)
	assert_object(request).is_not_null()

func test_request_post_string_data():
	var request = HttpUtil.request_post("https://httpbin.org/post", "test data", {}, _test_callback)
	assert_object(request).is_not_null()

func test_request_post_empty_url():
	var request = HttpUtil.request_post("", {}, {}, _test_callback)
	assert_object(request).is_null()

# === 测试: request_put ===

func test_request_put_basic():
	var data = {"key": "value"}
	var request = HttpUtil.request_put("https://httpbin.org/put", data, {}, _test_callback)
	assert_object(request).is_not_null()

func test_request_put_empty_url():
	var request = HttpUtil.request_put("", {}, {}, _test_callback)
	assert_object(request).is_null()

# === 测试: request_delete ===

func test_request_delete_basic():
	var request = HttpUtil.request_delete("https://httpbin.org/delete", {}, _test_callback)
	assert_object(request).is_not_null()

func test_request_delete_empty_url():
	var request = HttpUtil.request_delete("", {}, _test_callback)
	assert_object(request).is_null()

# === 测试: download_file ===

func test_download_file_basic():
	var request = HttpUtil.download_file("https://httpbin.org/json", "user://test.json", func(d, t): pass)
	# 注意：实际下载可能需要网络权限

func test_download_file_empty_url():
	var request = HttpUtil.download_file("", "user://test.json", func(d, t): pass)
	assert_object(request).is_null()

func test_download_file_empty_path():
	var request = HttpUtil.download_file("https://httpbin.org/json", "", func(d, t): pass)
	assert_object(request).is_null()

# === 测试: set_timeout ===

func test_set_timeout_basic():
	var http_request = HTTPRequest.new()
	HttpUtil.set_timeout(http_request, 30.0)
	
	# HTTPRequest的timeout属性在某些版本中可能不可访问
	# 这里只测试不崩溃
	
	http_request.queue_free()

func test_set_timeout_null():
	HttpUtil.set_timeout(null, 30.0)
	# 不应崩溃

func test_set_timeout_negative():
	var http_request = HTTPRequest.new()
	HttpUtil.set_timeout(http_request, -5.0)
	http_request.queue_free()

# === 测试: cancel_request ===

func test_cancel_request_basic():
	var http_request = HTTPRequest.new()
	HttpUtil.cancel_request(http_request)
	# 不应崩溃
	http_request.queue_free()

func test_cancel_request_null():
	HttpUtil.cancel_request(null)
	# 不应崩溃

# === 测试: parse_json_response ===

func test_parse_json_response_basic():
	var json_str = "{\"name\": \"test\", \"value\": 42}"
	var data = json_str.to_utf8_buffer()
	var result = HttpUtil.parse_json_response(data)
	
	assert_dict(result).is_not_empty()
	assert_str(result.name).is_equal("test")
	assert_int(result.value).is_equal(42)

func test_parse_json_response_empty():
	var result = HttpUtil.parse_json_response(PackedByteArray())
	assert_object(result).is_null()

func test_parse_json_response_invalid():
	var invalid_data = "invalid json".to_utf8_buffer()
	var result = HttpUtil.parse_json_response(invalid_data)
	assert_object(result).is_null()

func test_parse_json_response_null():
	var result = HttpUtil.parse_json_response(null)
	assert_object(result).is_null()

# === 综合测试: HTTP请求流程 ===

// func test_http_request_flow():
	// 由于异步特性，暂时禁用此测试
	// 这个测试需要网络连接，可能会超时
	// 在实际环境中可以启用
	
	/*
	HttpUtil.request_get("https://httpbin.org/get", {}, func(result, response_code, headers, body):
		callback_called = true
		callback_result = response_code
		
		assert_int(response_code).is_equal(200)
	)
	
	// 等待回调执行
	assert_bool(callback_called).is_true()
	*/

# 辅助回调函数
func _test_callback(result, response_code, headers, body):
	callback_called = true
	callback_result = {
		"result": result,
		"response_code": response_code,
		"headers": headers,
		"body": body
	}
