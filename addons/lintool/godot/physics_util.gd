extends RefCounted

## 物理工具类
## 封装常用物理检测和计算,简化射线、碰撞检测等操作
## 所有方法均为静态方法,无需实例化

## 2D射线检测
## @param space: PhysicsDirectSpaceState2D - 物理空间状态
## @param from: Vector2 - 起点
## @param to: Vector2 - 终点
## @param exclude: Array - 排除的对象列表
## @return Dictionary - 碰撞结果字典,未碰撞返回空字典
static func raycast_2d(space: PhysicsDirectSpaceState2D, from: Vector2, to: Vector2, exclude: Array = []) -> Dictionary:
	if space == null:
		return {}
	
	if from == to:
		return {}
	
	var query = PhysicsRayQueryParameters2D.create(from, to)
	if exclude.size() > 0:
		query.exclude = exclude
	
	var result = space.intersect_ray(query)
	return result if result else {}

## 3D射线检测
## @param space: PhysicsDirectSpaceState3D - 物理空间状态
## @param from: Vector3 - 起点
## @param to: Vector3 - 终点
## @param exclude: Array - 排除的对象列表
## @return Dictionary - 碰撞结果字典
static func raycast_3d(space: PhysicsDirectSpaceState3D, from: Vector3, to: Vector3, exclude: Array = []) -> Dictionary:
	if space == null:
		return {}
	
	if from == to:
		return {}
	
	var query = PhysicsRayQueryParameters3D.create(from, to)
	if exclude.size() > 0:
		query.exclude = exclude
	
	var result = space.intersect_ray(query)
	return result if result else {}

## 圆形范围检测
## @param space: PhysicsDirectSpaceState2D - 物理空间状态
## @param center: Vector2 - 圆心
## @param radius: float - 半径
## @return Array - 碰撞对象数组
static func circle_cast_2d(space: PhysicsDirectSpaceState2D, center: Vector2, radius: float) -> Array:
	if space == null:
		return []
	
	if radius < 0:
		radius = abs(radius)
	
	if radius == 0:
		return []
	
	var shape = CircleShape2D.new()
	shape.radius = radius
	
	var query = PhysicsShapeQueryParameters2D.new()
	query.shape = shape
	query.transform = Transform2D(0, center)
	
	var results = space.intersect_shape(query)
	return results if results else []

## 矩形范围检测
## @param space: PhysicsDirectSpaceState2D - 物理空间状态
## @param rect: Rect2 - 检测矩形
## @return Array - 碰撞对象数组
static func box_cast_2d(space: PhysicsDirectSpaceState2D, rect: Rect2) -> Array:
	if space == null:
		return []
	
	if rect.size.x <= 0 or rect.size.y <= 0:
		return []
	
	var shape = RectangleShape2D.new()
	shape.size = rect.size
	
	var query = PhysicsShapeQueryParameters2D.new()
	query.shape = shape
	query.transform = Transform2D(0, rect.position + rect.size / 2)
	
	var results = space.intersect_shape(query)
	return results if results else []

## 预测抛物线轨迹
## @param initial_pos: Vector2 - 初始位置
## @param velocity: Vector2 - 初始速度
## @param gravity: float - 重力加速度
## @param steps: int - 预测步数
## @return Array - 轨迹点数组
static func predict_trajectory(initial_pos: Vector2, velocity: Vector2, gravity: float, steps: int) -> Array:
	if steps < 1:
		return []
	
	var trajectory = []
	var pos = initial_pos
	var vel = velocity
	var time_step = 0.1
	
	for i in range(steps):
		trajectory.append(pos)
		vel.y += gravity * time_step
		pos += vel * time_step
	
	return trajectory

## 计算发射速度
## @param from: Vector2 - 起点
## @param to: Vector2 - 目标点
## @param gravity: float - 重力加速度
## @param arc_height: float - 弧形高度
## @return Vector2 - 发射速度
static func calculate_launch_velocity(from: Vector2, to: Vector2, gravity: float, arc_height: float) -> Vector2:
	if gravity == 0:
		return Vector2.ZERO
	
	var displacement = to - from
	var time = sqrt(2 * arc_height / abs(gravity))
	
	var velocity_x = displacement.x / (2 * time)
	var velocity_y = -sqrt(2 * abs(gravity) * arc_height)
	
	return Vector2(velocity_x, velocity_y)

## 获取碰撞法线
## @param collision: Dictionary - 碰撞信息字典
## @return Vector2 - 碰撞法线
static func get_collision_normal(collision: Dictionary) -> Vector2:
	if collision.is_empty():
		return Vector2.ZERO
	
	return collision.get("normal", Vector2.ZERO)

## 计算反弹速度
## @param velocity: Vector2 - 入射速度
## @param normal: Vector2 - 碰撞法线
## @param bounciness: float - 弹性系数(0-1)
## @return Vector2 - 反弹速度
static func reflect_velocity(velocity: Vector2, normal: Vector2, bounciness: float = 1.0) -> Vector2:
	if normal == Vector2.ZERO:
		return velocity
	
	bounciness = clamp(bounciness, 0.0, 1.0)
	return velocity.bounce(normal) * bounciness
