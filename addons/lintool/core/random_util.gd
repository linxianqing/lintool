extends RefCounted

## 随机数工具类
## 提供加权随机、随机颜色、随机向量、UUID生成、概率判断等功能
## 所有方法均为静态方法,无需实例化

## 根据权重随机选择元素
## @param items: Array - 候选元素数组
## @param weights: Array - 对应的权重数组
## @return Variant - 随机选中的元素,失败返回 null
## 
## 示例:
##   weighted_choice(["A", "B", "C"], [1.0, 2.0, 1.0])
##   -> "B"的概率是"A"或"C"的两倍
static func weighted_choice(items: Variant, weights: Variant) -> Variant:
	if items == null or weights == null:
		return null
	
	if items.is_empty() or weights.is_empty():
		return null
	
	if items.size() != weights.size():
		push_warning("Items and weights arrays must have the same size")
		return null
	
	var total_weight = 0.0
	for weight in weights:
		total_weight += float(weight)
	
	if total_weight <= 0.0:
		push_warning("Total weight must be greater than 0")
		return null
	
	var random_value = randf() * total_weight
	var cumulative = 0.0
	
	for i in range(items.size()):
		cumulative += float(weights[i])
		if random_value <= cumulative:
			return items[i]
	
	return items[items.size() - 1]

## 生成随机颜色
## @param alpha: float - Alpha通道值(0.0-1.0)
## @return Color - 随机颜色
static func random_color(alpha: float = 1.0) -> Color:
	return Color(randf(), randf(), randf(), alpha)

## 在指定色相范围生成随机颜色
## @param hue_min: float - 最小色相(0.0-1.0)
## @param hue_max: float - 最大色相(0.0-1.0)
## @param sat: float - 饱和度(0.0-1.0)
## @param val: float - 明度(0.0-1.0)
## @return Color - 随机颜色
static func random_color_range(hue_min: float, hue_max: float, sat: float = 1.0, val: float = 1.0) -> Color:
	var hue = randf_range(hue_min, hue_max)
	return Color.from_hsv(hue, sat, val)

## 生成随机 2D 向量
## @param min_val: Vector2 - 最小值
## @param max_val: Vector2 - 最大值
## @return Vector2 - 随机向量
static func random_vector2(min_val: Vector2, max_val: Vector2) -> Vector2:
	return Vector2(
		randf_range(min_val.x, max_val.x),
		randf_range(min_val.y, max_val.y)
	)

## 生成随机 3D 向量
## @param min_val: Vector3 - 最小值
## @param max_val: Vector3 - 最大值
## @return Vector3 - 随机向量
static func random_vector3(min_val: Vector3, max_val: Vector3) -> Vector3:
	return Vector3(
		randf_range(min_val.x, max_val.x),
		randf_range(min_val.y, max_val.y),
		randf_range(min_val.z, max_val.z)
	)

## 生成随机 2D 方向向量
## @param length: float - 向量长度(默认为1.0)
## @return Vector2 - 随机方向向量
static func random_direction2(length: float = 1.0) -> Vector2:
	var angle = randf() * TAU
	return Vector2(cos(angle), sin(angle)) * length

## 生成随机 3D 方向向量
## @param length: float - 向量长度(默认为1.0)
## @return Vector3 - 随机方向向量
static func random_direction3(length: float = 1.0) -> Vector3:
	# 使用球面均匀分布
	var theta = randf() * TAU
	var phi = acos(2.0 * randf() - 1.0)
	
	var x = sin(phi) * cos(theta)
	var y = sin(phi) * sin(theta)
	var z = cos(phi)
	
	return Vector3(x, y, z) * length

## 概率判断
## @param probability: float - 概率值(0.0-1.0)
## @return bool - 按概率返回 true 或 false
## 
## 示例:
##   chance(0.5) -> 50%概率返回true
static func chance(probability: float) -> bool:
	var clamped_prob = clampf(probability, 0.0, 1.0)
	return randf() < clamped_prob

## 生成 UUID v4 字符串
## @return String - UUID字符串(格式: xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx)
static func uuid_v4() -> String:
	var hex = "0123456789abcdef"
	var uuid = ""
	
	for i in range(36):
		if i == 8 or i == 13 or i == 18 or i == 23:
			uuid += "-"
		elif i == 14:
			uuid += "4"  # 版本号4
		elif i == 19:
			# variant位: 10xx
			uuid += hex[randi() % 4 + 8]
		else:
			uuid += hex[randi() % 16]
	
	return uuid
