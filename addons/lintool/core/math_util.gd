extends RefCounted

## 数学工具类
## 提供数值范围限制、区间映射、插值计算、循环包裹、数值格式化等功能
## 所有方法均为静态方法,无需实例化

## 整数范围限制
## @param value: int - 待限制的值
## @param min_val: int - 最小值
## @param max_val: int - 最大值
## @return int - 限制后的值
static func clamp_int(value: int, min_val: int, max_val: int) -> int:
	var actual_min = min(min_val, max_val)
	var actual_max = max(min_val, max_val)
	return clampi(value, actual_min, actual_max)

## 浮点数范围限制
## @param value: float - 待限制的值
## @param min_val: float - 最小值
## @param max_val: float - 最大值
## @return float - 限制后的值
static func clamp_float(value: float, min_val: float, max_val: float) -> float:
	var actual_min = min(min_val, max_val)
	var actual_max = max(min_val, max_val)
	return clampf(value, actual_min, actual_max)

## 数值区间映射
## @param value: float - 待映射的值
## @param in_min: float - 输入范围最小值
## @param in_max: float - 输入范围最大值
## @param out_min: float - 输出范围最小值
## @param out_max: float - 输出范围最大值
## @return float - 映射后的值
## 
## 示例:
##   map_range(5.0, 0.0, 10.0, 0.0, 100.0) -> 50.0
static func map_range(value: float, in_min: float, in_max: float, out_min: float, out_max: float) -> float:
	if abs(in_max - in_min) < 0.0001:
		return out_min
	
	var normalized = (value - in_min) / (in_max - in_min)
	return out_min + normalized * (out_max - out_min)

## 线性插值(不限制权重范围)
## @param from: float - 起始值
## @param to: float - 目标值
## @param weight: float - 权重(可以超出0-1范围)
## @return float - 插值结果
static func lerp_unclamped(from: float, to: float, weight: float) -> float:
	return from + (to - from) * weight

## 反向插值,计算权重
## @param from: float - 起始值
## @param to: float - 目标值
## @param value: float - 当前值
## @return float - 计算出的权重
static func inverse_lerp(from: float, to: float, value: float) -> float:
	if abs(to - from) < 0.0001:
		return 0.0
	
	return (value - from) / (to - from)

## 平滑插值(S曲线)
## @param from: float - 起始值
## @param to: float - 目标值
## @param weight: float - 权重(0-1)
## @return float - 平滑插值结果
static func smooth_step(from: float, to: float, weight: float) -> float:
	var t = clampf(weight, 0.0, 1.0)
	t = t * t * (3.0 - 2.0 * t)
	return from + (to - from) * t

## 以固定速度接近目标值
## @param current: float - 当前值
## @param target: float - 目标值
## @param delta: float - 每步移动量
## @return float - 新的当前值
static func approach(current: float, target: float, delta: float) -> float:
	var abs_delta = abs(delta)
	
	if abs(target - current) <= abs_delta:
		return target
	
	if current < target:
		return current + abs_delta
	else:
		return current - abs_delta

## 整数循环包裹
## @param value: int - 待包裹的值
## @param min_val: int - 最小值
## @param max_val: int - 最大值
## @return int - 包裹后的值
## 
## 示例:
##   wrap_int(11, 0, 10) -> 1
##   wrap_int(-1, 0, 10) -> 9
static func wrap_int(value: int, min_val: int, max_val: int) -> int:
	var actual_min = min(min_val, max_val)
	var actual_max = max(min_val, max_val)
	var range_size = actual_max - actual_min  # max_val 不包含在范围内
	
	if value >= actual_min and value < actual_max:
		return value
	
	# 使用模运算进行循环包裹
	var normalized = value - actual_min
	var wrapped = ((normalized % range_size) + range_size) % range_size
	return actual_min + wrapped

## 浮点数循环包裹
## @param value: float - 待包裹的值
## @param min_val: float - 最小值
## @param max_val: float - 最大值
## @return float - 包裹后的值
static func wrap_float(value: float, min_val: float, max_val: float) -> float:
	var actual_min = min(min_val, max_val)
	var actual_max = max(min_val, max_val)
	var range_size = actual_max - actual_min
	
	if range_size < 0.0001:
		return actual_min
	
	if value < actual_min:
		var offset = actual_min - value
		var wrapped_offset = fmod(offset, range_size)
		return actual_max - wrapped_offset
	elif value > actual_max:
		var offset = value - actual_max
		var wrapped_offset = fmod(offset, range_size)
		return actual_min + wrapped_offset
	else:
		return value

## 格式化数字为指定小数位
## @param value: float - 待格式化的数值
## @param decimal_places: int - 小数位数
## @return String - 格式化后的字符串
## 
## 示例:
##   format_number(3.14159, 2) -> "3.14"
static func format_number(value: float, decimal_places: int) -> String:
	var places = max(0, decimal_places)
	var format_string = "%." + str(places) + "f"
	return format_string % value
