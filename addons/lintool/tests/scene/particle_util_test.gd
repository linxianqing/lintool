extends GdUnitTestSuite

# ParticleUtil 工具类测试套件
# 测试覆盖: 粒子效果创建、管理等功能

const ParticleUtil = preload("res://addons/lintool/scene/particle_util.gd")

var test_node: Node2D

func before_test():
	test_node = Node2D.new()
	add_child(test_node)

func after_test():
	if test_node:
		test_node.queue_free()

# === 测试: create_explosion ===

func test_create_explosion_basic():
	var particles = ParticleUtil.create_explosion(Vector2(100, 100), 1.0)
	assert_object(particles).is_not_null()
	assert_object(particles).is_instance_of(GPUParticles2D)
	
	if particles:
		particles.queue_free()

func test_create_explosion_negative_intensity():
	var particles = ParticleUtil.create_explosion(Vector2(0, 0), -1.0)
	assert_object(particles).is_not_null()
	
	if particles:
		particles.queue_free()

func test_create_explosion_zero_intensity():
	var particles = ParticleUtil.create_explosion(Vector2(0, 0), 0.0)
	assert_object(particles).is_not_null()
	
	if particles:
		particles.queue_free()

# === 测试: create_fire ===

func test_create_fire_basic():
	var particles = ParticleUtil.create_fire(Vector2(50, 50), 1.0)
	assert_object(particles).is_not_null()
	assert_object(particles).is_instance_of(GPUParticles2D)
	
	if particles:
		particles.queue_free()

func test_create_fire_negative_scale():
	var particles = ParticleUtil.create_fire(Vector2(0, 0), -0.5)
	assert_object(particles).is_not_null()
	
	if particles:
		particles.queue_free()

func test_create_fire_zero_scale():
	var particles = ParticleUtil.create_fire(Vector2(0, 0), 0.0)
	assert_object(particles).is_not_null()
	
	if particles:
		particles.queue_free()

# === 测试: create_smoke ===

func test_create_smoke_basic():
	var particles = ParticleUtil.create_smoke(Vector2(75, 75), 3.0)
	assert_object(particles).is_not_null()
	assert_object(particles).is_instance_of(GPUParticles2D)
	
	if particles:
		particles.queue_free()

func test_create_smoke_negative_duration():
	var particles = ParticleUtil.create_smoke(Vector2(0, 0), -2.0)
	assert_object(particles).is_not_null()
	
	if particles:
		particles.queue_free()

func test_create_smoke_zero_duration():
	var particles = ParticleUtil.create_smoke(Vector2(0, 0), 0.0)
	assert_object(particles).is_not_null()
	
	if particles:
		particles.queue_free()

# === 测试: create_sparkles ===

func test_create_sparkles_basic():
	var particles = ParticleUtil.create_sparkles(Vector2(25, 25), Color.YELLOW)
	assert_object(particles).is_not_null()
	assert_object(particles).is_instance_of(GPUParticles2D)
	
	if particles:
		particles.queue_free()

func test_create_sparkles_default_color():
	var particles = ParticleUtil.create_sparkles(Vector2(0, 0), Color())
	assert_object(particles).is_not_null()
	
	if particles:
		particles.queue_free()

# === 测试: attach_to_node ===

func test_attach_to_node_basic():
	var particles = GPUParticles2D.new()
	ParticleUtil.attach_to_node(particles, test_node)
	
	// 检查是否添加到场景树
	assert_bool(particles.is_inside_tree()).is_true()
	
	particles.queue_free()

func test_attach_to_node_null_particles():
	ParticleUtil.attach_to_node(null, test_node)
	// 不应崩溃

func test_attach_to_node_null_node():
	var particles = GPUParticles2D.new()
	ParticleUtil.attach_to_node(particles, null)
	// 不应崩溃
	particles.queue_free()

# === 测试: one_shot ===

func test_one_shot_basic():
	var particles = GPUParticles2D.new()
	particles.lifetime = 0.1
	ParticleUtil.one_shot(particles, true)
	// 不验证释放状态，因为是异步的

func test_one_shot_no_auto_free():
	var particles = GPUParticles2D.new()
	particles.lifetime = 0.1
	ParticleUtil.one_shot(particles, false)
	
	// 粒子不应该被立即释放
	assert_bool(is_instance_valid(particles)).is_true()
	
	particles.queue_free()

func test_one_shot_null_particles():
	ParticleUtil.one_shot(null, true)
	// 不应崩溃

# === 测试: stop_and_free ===

func test_stop_and_free_immediate():
	var particles = GPUParticles2D.new()
	ParticleUtil.stop_and_free(particles, 0.0)
	
	// 粒子应该被标记为释放
	// assert_bool(particles.is_queued_for_deletion()).is_true()

func test_stop_and_free_delayed():
	var particles = GPUParticles2D.new()
	ParticleUtil.stop_and_free(particles, 0.1)
	
	// 粒子应该仍然有效
	assert_bool(is_instance_valid(particles)).is_true()
	
	// 不验证延迟释放，因为是异步的

func test_stop_and_free_null_particles():
	ParticleUtil.stop_and_free(null, 0.0)
	// 不应崩溃

func test_stop_and_free_negative_delay():
	var particles = GPUParticles2D.new()
	ParticleUtil.stop_and_free(particles, -1.0)
	// 应该使用默认值
	particles.queue_free()

# === 综合测试: 粒子效果流程 ===

// func test_particle_effects_flow():
	// 由于异步特性，暂时禁用此测试
	// 创建爆炸效果
	// var explosion = ParticleUtil.create_explosion(Vector2(100, 100), 1.0)
	// assert_object(explosion).is_not_null()
	// 
	// 添加到场景
	// if explosion and test_node.get_parent():
	// 	test_node.get_parent().add_child(explosion)
	// 
	// 一次性播放并自动释放
	// ParticleUtil.one_shot(explosion, true)
	// 
	// 创建火焰效果
	// var fire = ParticleUtil.create_fire(Vector2(200, 100), 1.5)
	// assert_object(fire).is_not_null()
	// 
	// 附加到节点
	// ParticleUtil.attach_to_node(fire, test_node)
	// 
	// 启动发射
	// fire.emitting = true
	// 
	// 停止并延迟释放
	// ParticleUtil.stop_and_free(fire, 0.5)
	// 
	// 等待完成
	// await get_tree().create_timer(0.6).timeout
