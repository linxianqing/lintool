extends RefCounted

## 粒子工具类
## 提供粒子系统预设和管理功能
## 所有方法均为静态方法,无需实例化

## 创建爆炸效果
## @param position: Vector2 - 位置
## @param intensity: float - 强度
## @return GPUParticles2D - 粒子系统
static func create_explosion(position: Vector2, intensity: float) -> GPUParticles2D:
	if intensity < 0:
		intensity = abs(intensity)
	
	var particles = GPUParticles2D.new()
	particles.position = position
	particles.amount = int(50 * intensity)
	particles.lifetime = 1.0
	particles.one_shot = true
	
	# 创建基础材质
	var material = ParticleProcessMaterial.new()
	material.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_POINT
	material.spread = 360
	material.gravity = Vector3(0, 0, 0)
	material.initial_velocity_min = 50 * intensity
	material.initial_velocity_max = 150 * intensity
	material.angular_velocity_min = -360
	material.angular_velocity_max = 360
	material.scale_min = 0.5 * intensity
	material.scale_max = 1.5 * intensity
	
	# 颜色变化
	var color_ramp = Gradient.new()
	color_ramp.add_point(0.0, Color(1, 0.5, 0))
	color_ramp.add_point(0.5, Color(1, 0.2, 0))
	color_ramp.add_point(1.0, Color(0.2, 0.2, 0.2, 0))
	material.color_ramp = color_ramp
	
	particles.process_material = material
	
	return particles

## 创建火焰效果
## @param position: Vector2 - 位置
## @param scale: float - 缩放
## @return GPUParticles2D - 粒子系统
static func create_fire(position: Vector2, scale: float) -> GPUParticles2D:
	if scale < 0:
		scale = abs(scale)
	
	if scale == 0:
		scale = 1.0
	
	var particles = GPUParticles2D.new()
	particles.position = position
	particles.amount = 50
	particles.lifetime = 2.0
	particles.emitting = true
	
	var material = ParticleProcessMaterial.new()
	material.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_POINT
	material.spread = 10
	material.gravity = Vector3(0, -100, 0)
	material.initial_velocity_min = 30
	material.initial_velocity_max = 80
	material.scale_min = 0.5 * scale
	material.scale_max = 1.0 * scale
	
	// 颜色变化
	var color_ramp = Gradient.new()
	color_ramp.add_point(0.0, Color(1, 0.5, 0))
	color_ramp.add_point(0.7, Color(1, 0.1, 0))
	color_ramp.add_point(1.0, Color(0.2, 0.2, 0.2, 0))
	material.color_ramp = color_ramp
	
	particles.process_material = material
	
	return particles

## 创建烟雾效果
## @param position: Vector2 - 位置
## @param duration: float - 持续时间
## @return GPUParticles2D - 粒子系统
static func create_smoke(position: Vector2, duration: float) -> GPUParticles2D:
	if duration <= 0:
		duration = 5.0
	
	var particles = GPUParticles2D.new()
	particles.position = position
	particles.amount = 30
	particles.lifetime = duration
	particles.emitting = true
	
	var material = ParticleProcessMaterial.new()
	material.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_POINT
	material.spread = 360
	material.gravity = Vector3(0, -20, 0)
	material.initial_velocity_min = 10
	material.initial_velocity_max = 30
	material.scale_min = 1.0
	material.scale_max = 3.0
	material.linear_accel_min = -10
	material.linear_accel_max = -30
	
	// 颜色变化(灰色烟雾)
	var color_ramp = Gradient.new()
	color_ramp.add_point(0.0, Color(0.5, 0.5, 0.5, 0.8))
	color_ramp.add_point(1.0, Color(0.8, 0.8, 0.8, 0))
	material.color_ramp = color_ramp
	
	particles.process_material = material
	
	return particles

## 创建星光效果
## @param position: Vector2 - 位置
## @param color: Color - 颜色
## @return GPUParticles2D - 粒子系统
static func create_sparkles(position: Vector2, color: Color) -> GPUParticles2D:
	var particles = GPUParticles2D.new()
	particles.position = position
	particles.amount = 20
	particles.lifetime = 1.0
	particles.one_shot = true
	
	var material = ParticleProcessMaterial.new()
	material.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_POINT
	material.spread = 360
	material.gravity = Vector3(0, 0, 0)
	material.initial_velocity_min = 20
	material.initial_velocity_max = 100
	material.scale_min = 0.2
	material.scale_max = 0.8
	material.linear_accel_min = -50
	material.linear_accel_max = -100
	
	// 使用指定颜色
	var color_ramp = Gradient.new()
	color_ramp.add_point(0.0, color)
	color_ramp.add_point(1.0, color.with_alpha(0))
	material.color_ramp = color_ramp
	
	particles.process_material = material
	
	return particles

## 附加到节点
## @param particles: GPUParticles2D - 粒子系统
## @param node: Node2D - 目标节点
static func attach_to_node(particles: GPUParticles2D, node: Node2D) -> void:
	if particles == null or node == null:
		return
	
	// 设置相对位置
	particles.position = Vector2.ZERO
	
	// 添加为节点的子节点
	node.add_child(particles)

## 一次性播放
## @param particles: GPUParticles2D - 粒子系统
## @param auto_free: bool - 播放完是否自动释放
static func one_shot(particles: GPUParticles2D, auto_free: bool) -> void:
	if particles == null:
		return
	
	particles.one_shot = true
	particles.emitting = true
	
	if auto_free:
		// 在粒子播放完成后自动释放
		var timer = Timer.new()
		var scene_tree = Engine.get_main_loop() as SceneTree
		if scene_tree and scene_tree.root:
			scene_tree.root.add_child(timer)
			timer.wait_time = particles.lifetime
			timer.autostart = true
			timer.timeout.connect(func():
				if particles and is_instance_valid(particles):
					particles.queue_free()
				timer.queue_free()
			)

## 停止并释放
## @param particles: GPUParticles2D - 粒子系统
## @param delay: float - 延迟时间(秒)
static func stop_and_free(particles: GPUParticles2D, delay: float) -> void:
	if particles == null:
		return
	
	if delay <= 0:
		delay = 0.0
	
	// 停止发射
	particles.emitting = false
	
	if delay > 0:
		// 延迟释放
		var timer = Timer.new()
		var scene_tree = Engine.get_main_loop() as SceneTree
		if scene_tree and scene_tree.root:
			scene_tree.root.add_child(timer)
			timer.wait_time = delay
			timer.autostart = true
			timer.timeout.connect(func():
				if particles and is_instance_valid(particles):
					particles.queue_free()
				timer.queue_free()
			)
	else:
		// 立即释放
		particles.queue_free()
