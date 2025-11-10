extends RefCounted

## 时间工具类
## 提供时间格式化、时间差计算、倒计时、时间单位转换等功能
## 所有方法均为静态方法,无需实例化

## 格式化秒数为时间字符串
## @param seconds: float - 秒数
## @param format: String - 格式字符串(支持 HH:MM:SS)
## @return String - 格式化后的时间字符串
## 
## 示例:
##   format_seconds(3661, "HH:MM:SS") -> "01:01:01"
##   format_seconds(125, "MM:SS") -> "02:05"
static func format_seconds(seconds: float, format: String = "HH:MM:SS") -> String:
	var safe_seconds = max(0.0, seconds)
	var total_seconds = int(safe_seconds)
	
	var hours = total_seconds / 3600
	var minutes = (total_seconds % 3600) / 60
	var secs = total_seconds % 60
	
	var result = format
	result = result.replace("HH", "%02d" % hours)
	result = result.replace("MM", "%02d" % minutes)
	result = result.replace("SS", "%02d" % secs)
	
	return result

## 格式化 Unix 时间戳
## @param unix_time: int - Unix 时间戳(秒)
## @param format: String - 格式字符串
## @return String - 格式化后的日期时间字符串
## 
## 示例:
##   format_timestamp(1609459200, "YYYY-MM-DD HH:MM:SS")
static func format_timestamp(unix_time: int, format: String = "YYYY-MM-DD HH:MM:SS") -> String:
	var datetime = Time.get_datetime_dict_from_unix_time(unix_time)
	
	var result = format
	result = result.replace("YYYY", "%04d" % datetime["year"])
	result = result.replace("MM", "%02d" % datetime["month"])
	result = result.replace("DD", "%02d" % datetime["day"])
	result = result.replace("HH", "%02d" % datetime["hour"])
	result = result.replace("mm", "%02d" % datetime["minute"])
	result = result.replace("SS", "%02d" % datetime["second"])
	
	return result

## 计算时间差
## @param from_time: int - 起始时间戳
## @param to_time: int - 结束时间戳
## @return Dictionary - 时间差字典(包含days, hours, minutes, seconds)
## 
## 示例:
##   get_time_diff(0, 90061) -> {"days": 1, "hours": 1, "minutes": 1, "seconds": 1}
static func get_time_diff(from_time: int, to_time: int) -> Dictionary:
	var diff = max(0, to_time - from_time)
	
	var days = diff / 86400
	var hours = (diff % 86400) / 3600
	var minutes = (diff % 3600) / 60
	var seconds = diff % 60
	
	return {
		"days": days,
		"hours": hours,
		"minutes": minutes,
		"seconds": seconds
	}

## 生成倒计时文本(自动选择合适单位)
## @param seconds: float - 剩余秒数
## @return String - 倒计时文本
## 
## 示例:
##   countdown_text(7200) -> "2h"
##   countdown_text(120) -> "2m"
##   countdown_text(45) -> "45s"
static func countdown_text(seconds: float) -> String:
	var safe_seconds = max(0.0, seconds)
	var total_seconds = int(safe_seconds)
	
	if total_seconds >= 3600:
		var hours = total_seconds / 3600
		return str(hours) + "h"
	elif total_seconds >= 60:
		var minutes = total_seconds / 60
		return str(minutes) + "m"
	else:
		return str(total_seconds) + "s"

## 秒转分钟
## @param seconds: float - 秒数
## @return float - 分钟数
static func seconds_to_minutes(seconds: float) -> float:
	return seconds / 60.0

## 分钟转秒
## @param minutes: float - 分钟数
## @return float - 秒数
static func minutes_to_seconds(minutes: float) -> float:
	return minutes * 60.0

## 小时转秒
## @param hours: float - 小时数
## @return float - 秒数
static func hours_to_seconds(hours: float) -> float:
	return hours * 3600.0

## 判断时间戳是否已过期
## @param timestamp: int - 时间戳
## @param duration: int - 有效期(秒)
## @return bool - 如果已过期返回 true,否则返回 false
## 
## 示例:
##   is_expired(1609459200, 3600) -> 检查是否超过1小时
static func is_expired(timestamp: int, duration: int) -> bool:
	var current_time = int(Time.get_unix_time_from_system())
	return (current_time - timestamp) >= duration
