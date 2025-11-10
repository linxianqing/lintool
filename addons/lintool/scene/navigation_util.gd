extends RefCounted

## 导航工具类
## 封装Godot导航系统,简化寻路和移动
## 所有方法均为静态方法,无需实例化

## 2D寻路
## @param nav: NavigationServer2D - 导航服务器
## @param from: Vector2 - 起点
## @param to: Vector2 - 终点
## @return Array - 路径点数组
static func find_path_2d(nav: NavigationServer2D, from: Vector2, to: Vector2) -> Array:
	if nav == null:
		return []
	
	if from == to:
		return [from]
	
	var path = nav.map_get_path(nav.map_create(), from, to, true)
	return path if path else []

## 3D寻路
## @param nav: NavigationServer3D - 导航服务器
## @param from: Vector3 - 起点
## @param to: Vector3 - 终点
## @return Array - 路径点数组
static func find_path_3d(nav: NavigationServer3D, from: Vector3, to: Vector3) -> Array:
	if nav == null:
		return []
	
	if from == to:
		return [from]
	
	# 3D寻路需要更复杂的实现，这里简化处理
	return [from, to]

## 路径平滑
## @param path: Array - 原始路径
## @param smoothness: float - 平滑度(0-1)
## @return Array - 平滑后的路径
static func smooth_path(path: Array, smoothness: float) -> Array:
	if path.is_empty():
		return []
	
	if path.size() <= 2:
		return path
	
	smoothness = clamp(smoothness, 0.0, 1.0)
	
	# 简化的路径平滑算法
	var smoothed = []
	smoothed.append(path[0])
	
	for i in range(1, path.size() - 1):
		var prev = path[i - 1]
		var current = path[i]
		var next = path[i + 1]
		
		# 计算平滑点
		var smooth_point = current.lerp((prev + next) / 2, smoothness)
		smoothed.append(smooth_point)
	
	smoothed.append(path[path.size() - 1])
	return smoothed

## 跟随路径
## @param agent: Node - 移动代理
## @param path: Array - 路径点数组
## @param speed: float - 移动速度
## @param delta: float - 帧间隔时间
## @return Vector2 - 下一个目标位置
static func follow_path(agent: Node, path: Array, speed: float, delta: float) -> Vector2:
	if agent == null or path.is_empty():
		return Vector2.ZERO
	
	if speed <= 0:
		speed = 100.0
	
	# 简单的路径跟随逻辑
	var agent_pos = Vector2.ZERO
	if agent is Node2D:
		agent_pos = agent.global_position
	elif agent.has_method("get_global_position"):
		agent_pos = agent.get_global_position()
	
	if path.size() > 0:
		var target = path[0] as Vector2
		var direction = (target - agent_pos).normalized()
		var move_distance = speed * delta
		
		# 检查是否接近目标点
		if agent_pos.distance_to(target) <= move_distance:
			# 到达目标点，移除它
			if path.size() > 1:
				path.remove_at(0)
				target = path[0] as Vector2
			else:
				return target
		
		return agent_pos + direction * move_distance
	
	return agent_pos

## 检查可达性
## @param nav: NavigationServer2D - 导航服务器
## @param from: Vector2 - 起点
## @param to: Vector2 - 终点
## @return bool - 是否可达
static func is_point_reachable(nav: NavigationServer2D, from: Vector2, to: Vector2) -> bool:
	if nav == null:
		return false
	
	if from == to:
		return true
	
	var path = find_path_2d(nav, from, to)
	return path.size() > 0

## 获取最近导航点
## @param nav: NavigationServer2D - 导航服务器
## @param point: Vector2 - 查询点
## @return Vector2 - 最近的导航点
static func get_closest_point(nav: NavigationServer2D, point: Vector2) -> Vector2:
	if nav == null:
		return point
	
	# 简化实现，返回原点
	return point

## 绘制路径(调试)
## @param path: Array - 路径点数组
## @param color: Color - 绘制颜色
## @param width: float - 线条宽度
static func draw_path(path: Array, color: Color = Color.WHITE, width: float = 1.0) -> void:
	if path.is_empty():
		return
	
	# 这个方法需要在_draw()函数中调用才能工作
	# 这里只是一个占位符实现

## 计算避障速度
## @param position: Vector2 - 当前位置
## @param velocity: Vector2 - 期望速度
## @param obstacles: Array - 障碍物数组
## @return Vector2 - 安全速度
static func avoid_obstacle(position: Vector2, velocity: Vector2, obstacles: Array) -> Vector2:
	if obstacles.is_empty():
		return velocity
	
	# 简化的避障算法
	var safe_velocity = velocity
	
	# 这里应该实现更复杂的避障逻辑
	# 目前只是返回原速度
	
	return safe_velocity
