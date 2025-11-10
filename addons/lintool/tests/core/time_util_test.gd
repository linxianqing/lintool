extends GdUnitTestSuite

# TimeUtil 工具类测试套件
# 测试覆盖: 时间格式化、时间差计算、时间单位转换等功能

const TimeUtil = preload("res://addons/lintool/core/time_util.gd")

# === 测试: format_seconds ===

func test_format_seconds_basic_hms():
	var result = TimeUtil.format_seconds(3661, "HH:MM:SS")
	assert_str(result).is_equal("01:01:01")

func test_format_seconds_ms():
	var result = TimeUtil.format_seconds(125, "MM:SS")
	assert_str(result).is_equal("02:05")

func test_format_seconds_negative_returns_zero():
	var result = TimeUtil.format_seconds(-10, "HH:MM:SS")
	assert_str(result).is_equal("00:00:00")

func test_format_seconds_zero():
	var result = TimeUtil.format_seconds(0, "HH:MM:SS")
	assert_str(result).is_equal("00:00:00")

func test_format_seconds_large_value():
	var result = TimeUtil.format_seconds(86400, "HH:MM:SS")  # 24小时
	assert_str(result).is_equal("24:00:00")

# === 测试: format_timestamp ===

func test_format_timestamp_basic():
	var timestamp = 1609459200  # 2021-01-01 00:00:00 UTC
	var result = TimeUtil.format_timestamp(timestamp, "YYYY-MM-DD")
	assert_str(result).contains("2021")

func test_format_timestamp_zero():
	var result = TimeUtil.format_timestamp(0, "YYYY-MM-DD")
	assert_str(result).is_not_empty()

# === 测试: get_time_diff ===

func test_get_time_diff_basic():
	var from_time = 0
	var to_time = 90061  # 1天1小时1分钟1秒
	var diff = TimeUtil.get_time_diff(from_time, to_time)
	
	assert_int(diff["days"]).is_equal(1)
	assert_int(diff["hours"]).is_equal(1)
	assert_int(diff["minutes"]).is_equal(1)
	assert_int(diff["seconds"]).is_equal(1)

func test_get_time_diff_negative_returns_zero():
	var diff = TimeUtil.get_time_diff(100, 50)
	assert_int(diff["days"]).is_equal(0)
	assert_int(diff["hours"]).is_equal(0)

func test_get_time_diff_same_time():
	var diff = TimeUtil.get_time_diff(100, 100)
	assert_int(diff["days"]).is_equal(0)
	assert_int(diff["seconds"]).is_equal(0)

# === 测试: countdown_text ===

func test_countdown_text_hours():
	var result = TimeUtil.countdown_text(7200)
	assert_str(result).contains("2")
	assert_str(result).contains("h")

func test_countdown_text_minutes():
	var result = TimeUtil.countdown_text(120)
	assert_str(result).contains("2")
	assert_str(result).contains("m")

func test_countdown_text_seconds():
	var result = TimeUtil.countdown_text(45)
	assert_str(result).contains("45")
	assert_str(result).contains("s")

func test_countdown_text_negative_returns_zero():
	var result = TimeUtil.countdown_text(-10)
	assert_str(result).is_equal("0s")

# === 测试: seconds_to_minutes ===

func test_seconds_to_minutes_basic():
	assert_float(TimeUtil.seconds_to_minutes(120)).is_equal(2.0)

func test_seconds_to_minutes_with_decimal():
	assert_float(TimeUtil.seconds_to_minutes(90)).is_equal(1.5)

func test_seconds_to_minutes_zero():
	assert_float(TimeUtil.seconds_to_minutes(0)).is_equal(0.0)

# === 测试: minutes_to_seconds ===

func test_minutes_to_seconds_basic():
	assert_float(TimeUtil.minutes_to_seconds(2)).is_equal(120.0)

func test_minutes_to_seconds_with_decimal():
	assert_float(TimeUtil.minutes_to_seconds(1.5)).is_equal(90.0)

# === 测试: hours_to_seconds ===

func test_hours_to_seconds_basic():
	assert_float(TimeUtil.hours_to_seconds(1)).is_equal(3600.0)

func test_hours_to_seconds_with_decimal():
	assert_float(TimeUtil.hours_to_seconds(0.5)).is_equal(1800.0)

# === 测试: is_expired ===

func test_is_expired_not_expired():
	var current_time = int(Time.get_unix_time_from_system())
	var timestamp = current_time - 100
	var duration = 200
	assert_bool(TimeUtil.is_expired(timestamp, duration)).is_false()

func test_is_expired_expired():
	var current_time = int(Time.get_unix_time_from_system())
	var timestamp = current_time - 200
	var duration = 100
	assert_bool(TimeUtil.is_expired(timestamp, duration)).is_true()

func test_is_expired_exactly_at_expiry():
	var current_time = int(Time.get_unix_time_from_system())
	var timestamp = current_time - 100
	var duration = 100
	# 边界情况: 正好到期算作已过期
	assert_bool(TimeUtil.is_expired(timestamp, duration)).is_true()
