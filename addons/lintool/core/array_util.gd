extends RefCounted

## 数组工具类
## 提供数组安全访问、去重、过滤、分组、查找、排序等常用功能
## 所有方法均为静态方法,无需实例化

## 判断数组是否为空
## @param arr: Array - 待检查的数组
## @return bool - 如果为空返回 true,否则返回 false
static func is_empty(arr: Variant) -> bool:
	if arr == null:
		return true
	return arr.is_empty()

## 安全获取数组元素,越界返回默认值
## @param arr: Array - 目标数组
## @param index: int - 索引
## @param default: Variant - 默认值
## @return Variant - 数组元素或默认值
static func safe_get(arr: Variant, index: int, default: Variant = null) -> Variant:
	if arr == null or index < 0 or index >= arr.size():
		return default
	return arr[index]

## 数组去重
## @param arr: Array - 待去重的数组
## @return Array - 去重后的新数组(保留原顺序)
static func unique(arr: Variant) -> Array:
	if arr == null:
		return []
	
	var result = []
	var seen = {}
	
	for item in arr:
		var key = str(item)
		if not seen.has(key):
			seen[key] = true
			result.append(item)
	
	return result

## 根据对象属性过滤数组
## @param arr: Array - 待过滤的数组
## @param key: String - 属性名
## @param value: Variant - 属性值
## @return Array - 过滤后的新数组
## 
## 示例:
##   filter_by([{"name":"Alice","age":25}, {"name":"Bob","age":30}], "age", 25)
##   -> [{"name":"Alice","age":25}]
static func filter_by(arr: Variant, key: String, value: Variant) -> Array:
	if arr == null:
		return []
	
	var result = []
	for item in arr:
		if typeof(item) == TYPE_DICTIONARY and item.has(key) and item[key] == value:
			result.append(item)
	
	return result

## 根据对象属性分组
## @param arr: Array - 待分组的数组
## @param key: String - 属性名
## @return Dictionary - 分组后的字典,key为属性值,value为元素数组
## 
## 示例:
##   group_by([{"type":"A","val":1}, {"type":"B","val":2}, {"type":"A","val":3}], "type")
##   -> {"A": [{"type":"A","val":1}, {"type":"A","val":3}], "B": [{"type":"B","val":2}]}
static func group_by(arr: Variant, key: String) -> Dictionary:
	if arr == null or arr.is_empty():
		return {}
	
	var result = {}
	for item in arr:
		if typeof(item) == TYPE_DICTIONARY and item.has(key):
			var group_key = item[key]
			if not result.has(group_key):
				result[group_key] = []
			result[group_key].append(item)
	
	return result

## 将数组分片为指定大小的子数组
## @param arr: Array - 待分片的数组
## @param size: int - 每片大小
## @return Array - 包含子数组的数组
## 
## 示例:
##   chunk([1,2,3,4,5], 2) -> [[1,2], [3,4], [5]]
static func chunk(arr: Variant, size: int) -> Array:
	if arr == null or size <= 0:
		return []
	
	var result = []
	var current_chunk = []
	
	for item in arr:
		current_chunk.append(item)
		if current_chunk.size() >= size:
			result.append(current_chunk)
			current_chunk = []
	
	if not current_chunk.is_empty():
		result.append(current_chunk)
	
	return result

## 查找第一个匹配的元素
## @param arr: Array - 待查找的数组
## @param key: String - 属性名
## @param value: Variant - 属性值
## @return Variant - 第一个匹配的元素,未找到返回 null
static func find_by(arr: Variant, key: String, value: Variant) -> Variant:
	if arr == null:
		return null
	
	for item in arr:
		if typeof(item) == TYPE_DICTIONARY and item.has(key) and item[key] == value:
			return item
	
	return null

## 统计满足条件的元素数量
## @param arr: Array - 待统计的数组
## @param condition: Callable - 条件函数
## @return int - 满足条件的元素数量
## 
## 示例:
##   count_by([1,2,3,4,5,6], func(x): return x % 2 == 0) -> 3
static func count_by(arr: Variant, condition: Callable) -> int:
	if arr == null or condition == null:
		return 0
	
	var count = 0
	for item in arr:
		if condition.call(item):
			count += 1
	
	return count

## 随机打乱数组(返回新数组)
## @param arr: Array - 待打乱的数组
## @return Array - 打乱后的新数组
static func shuffle(arr: Variant) -> Array:
	if arr == null:
		return []
	
	var result = arr.duplicate()
	var n = result.size()
	
	for i in range(n - 1, 0, -1):
		var j = randi() % (i + 1)
		var temp = result[i]
		result[i] = result[j]
		result[j] = temp
	
	return result

## 随机抽取指定数量元素
## @param arr: Array - 源数组
## @param count: int - 抽取数量
## @return Array - 随机抽取的元素数组
static func random_pick(arr: Variant, count: int) -> Array:
	if arr == null or count <= 0:
		return []
	
	var shuffled = shuffle(arr)
	var actual_count = min(count, shuffled.size())
	
	return shuffled.slice(0, actual_count)
