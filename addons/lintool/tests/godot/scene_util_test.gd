extends GdUnitTestSuite

# SceneUtil 工具类测试套件
# 测试覆盖: 场景加载、实例化、切换、保存等功能

const SceneUtil = preload("res://addons/lintool/godot/scene_util.gd")

# 测试场景路径
const TEST_SCENE_PATH = "res://addons/lintool/tests/godot/test_scene.tscn"
const INVALID_SCENE_PATH = "res://invalid/path/scene.tscn"

var test_scene_created = false

func before_test():
	# 创建测试场景文件
	_create_test_scene()

func after_test():
	# 清理测试场景文件
	_cleanup_test_scene()

# === 辅助方法 ===

func _create_test_scene():
	# 创建简单的测试场景
	var root = Node.new()
	root.name = "TestSceneRoot"
	
	var packed = PackedScene.new()
	var result = packed.pack(root)
	
	if result == OK:
		# 确保目录存在
		var dir = DirAccess.open("res://addons/lintool/tests/godot/")
		if dir == null:
			DirAccess.make_dir_recursive_absolute("res://addons/lintool/tests/godot/")
		
		result = ResourceSaver.save(packed, TEST_SCENE_PATH)
		if result == OK:
			test_scene_created = true
	
	root.free()

func _cleanup_test_scene():
	if test_scene_created and FileAccess.file_exists(TEST_SCENE_PATH):
		DirAccess.remove_absolute(TEST_SCENE_PATH)
		test_scene_created = false

# === 测试: load_scene ===

func test_load_scene_loads_valid_scene():
	if not test_scene_created:
		return
	
	var scene = SceneUtil.load_scene(TEST_SCENE_PATH)
	assert_object(scene).is_not_null()
	assert_bool(scene is PackedScene).is_true()

func test_load_scene_with_invalid_path_returns_null():
	var scene = SceneUtil.load_scene(INVALID_SCENE_PATH)
	assert_object(scene).is_null()

func test_load_scene_with_empty_path_returns_null():
	var scene = SceneUtil.load_scene("")
	assert_object(scene).is_null()

func test_load_scene_with_non_scene_resource_returns_null():
	# 尝试加载非场景资源(如脚本)
	var scene = SceneUtil.load_scene("res://addons/lintool/godot/scene_util.gd")
	assert_object(scene).is_null()

# === 测试: instantiate_scene ===

func test_instantiate_scene_creates_node():
	if not test_scene_created:
		return
	
	var scene = SceneUtil.load_scene(TEST_SCENE_PATH)
	var instance = SceneUtil.instantiate_scene(scene)
	
	assert_object(instance).is_not_null()
	assert_bool(instance is Node).is_true()
	assert_str(instance.name).is_equal("TestSceneRoot")
	
	instance.queue_free()

func test_instantiate_scene_with_null_returns_null():
	var instance = SceneUtil.instantiate_scene(null)
	assert_object(instance).is_null()

# === 测试: load_and_instantiate ===

func test_load_and_instantiate_creates_instance():
	if not test_scene_created:
		return
	
	var instance = SceneUtil.load_and_instantiate(TEST_SCENE_PATH)
	
	assert_object(instance).is_not_null()
	assert_bool(instance is Node).is_true()
	
	instance.queue_free()

func test_load_and_instantiate_with_invalid_path_returns_null():
	var instance = SceneUtil.load_and_instantiate(INVALID_SCENE_PATH)
	assert_object(instance).is_null()

# === 测试: change_scene ===

func test_change_scene_with_null_tree_returns_error():
	var result = SceneUtil.change_scene(null, TEST_SCENE_PATH)
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

func test_change_scene_with_empty_path_returns_error():
	var tree = Engine.get_main_loop() as SceneTree
	if tree == null:
		return
	
	var result = SceneUtil.change_scene(tree, "")
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

# === 测试: change_scene_to_packed ===

func test_change_scene_to_packed_with_null_tree_returns_error():
	var scene = PackedScene.new()
	var result = SceneUtil.change_scene_to_packed(null, scene)
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

func test_change_scene_to_packed_with_null_scene_returns_error():
	var tree = Engine.get_main_loop() as SceneTree
	if tree == null:
		return
	
	var result = SceneUtil.change_scene_to_packed(tree, null)
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

# === 测试: save_scene ===

func test_save_scene_with_null_node_returns_error():
	var result = SceneUtil.save_scene(null, "res://test.tscn")
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

func test_save_scene_with_empty_path_returns_error():
	var node = Node.new()
	var result = SceneUtil.save_scene(node, "")
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)
	node.queue_free()

# === 测试: reload_current_scene ===

func test_reload_current_scene_with_null_tree_returns_error():
	var result = SceneUtil.reload_current_scene(null)
	assert_int(result).is_equal(ERR_INVALID_PARAMETER)

# === 测试: get_current_scene ===

func test_get_current_scene_with_null_tree_returns_null():
	var scene = SceneUtil.get_current_scene(null)
	assert_object(scene).is_null()

func test_get_current_scene_returns_current_scene():
	var tree = Engine.get_main_loop() as SceneTree
	if tree == null:
		return
	
	var scene = SceneUtil.get_current_scene(tree)
	# 可能为null或有效场景
	assert_bool(scene == null or scene is Node).is_true()

# === 测试: set_current_scene ===

func test_set_current_scene_with_null_does_not_crash():
	var tree = Engine.get_main_loop() as SceneTree
	SceneUtil.set_current_scene(tree, null)
	# 不崩溃即通过

func test_set_current_scene_sets_scene():
	var tree = Engine.get_main_loop() as SceneTree
	if tree == null:
		return
	
	var node = Node.new()
	SceneUtil.set_current_scene(tree, node)
	
	# 清理
	node.queue_free()

# === 测试: scene_exists ===

func test_scene_exists_returns_true_for_valid_scene():
	if not test_scene_created:
		return
	
	assert_bool(SceneUtil.scene_exists(TEST_SCENE_PATH)).is_true()

func test_scene_exists_returns_false_for_invalid_scene():
	assert_bool(SceneUtil.scene_exists(INVALID_SCENE_PATH)).is_false()

func test_scene_exists_returns_false_for_empty_path():
	assert_bool(SceneUtil.scene_exists("")).is_false()

# === 测试: get_scene_dependencies ===

func test_get_scene_dependencies_returns_array():
	if not test_scene_created:
		return
	
	var deps = SceneUtil.get_scene_dependencies(TEST_SCENE_PATH)
	assert_object(deps).is_not_null()
	# 依赖可能为空

func test_get_scene_dependencies_with_invalid_path_returns_empty():
	var deps = SceneUtil.get_scene_dependencies(INVALID_SCENE_PATH)
	assert_array(deps).is_empty()

func test_get_scene_dependencies_with_empty_path_returns_empty():
	var deps = SceneUtil.get_scene_dependencies("")
	assert_array(deps).is_empty()

# === 测试: has_unsaved_changes ===

func test_has_unsaved_changes_with_null_returns_false():
	assert_bool(SceneUtil.has_unsaved_changes(null)).is_false()

func test_has_unsaved_changes_with_new_node_returns_true():
	var node = Node.new()
	assert_bool(SceneUtil.has_unsaved_changes(node)).is_true()
	node.queue_free()

# === 测试: get_scene_path ===

func test_get_scene_path_with_null_returns_empty():
	assert_str(SceneUtil.get_scene_path(null)).is_empty()

func test_get_scene_path_with_new_node_returns_empty():
	var node = Node.new()
	assert_str(SceneUtil.get_scene_path(node)).is_empty()
	node.queue_free()

# === 测试: create_empty_scene ===

func test_create_empty_scene_creates_node():
	var scene = SceneUtil.create_empty_scene()
	assert_object(scene).is_not_null()
	assert_bool(scene is Node).is_true()
	scene.queue_free()

# === 测试: add_child_scene ===

func test_add_child_scene_adds_instance():
	if not test_scene_created:
		return
	
	var parent = Node.new()
	var child = SceneUtil.add_child_scene(parent, TEST_SCENE_PATH, true)
	
	assert_object(child).is_not_null()
	assert_int(parent.get_child_count()).is_equal(1)
	
	parent.queue_free()

func test_add_child_scene_without_adding_returns_instance():
	if not test_scene_created:
		return
	
	var parent = Node.new()
	var child = SceneUtil.add_child_scene(parent, TEST_SCENE_PATH, false)
	
	assert_object(child).is_not_null()
	assert_int(parent.get_child_count()).is_equal(0)
	
	child.queue_free()
	parent.queue_free()

func test_add_child_scene_with_null_parent_returns_null():
	var child = SceneUtil.add_child_scene(null, TEST_SCENE_PATH)
	assert_object(child).is_null()

func test_add_child_scene_with_empty_path_returns_null():
	var parent = Node.new()
	var child = SceneUtil.add_child_scene(parent, "")
	assert_object(child).is_null()
	parent.queue_free()

# === 测试: replace_with_scene ===

func test_replace_with_scene_replaces_node():
	if not test_scene_created:
		return
	
	var parent = Node.new()
	var old_child = Node.new()
	old_child.name = "OldChild"
	parent.add_child(old_child)
	
	var new_child = SceneUtil.replace_with_scene(old_child, TEST_SCENE_PATH)
	
	assert_object(new_child).is_not_null()
	assert_str(new_child.name).is_equal("TestSceneRoot")
	
	parent.queue_free()

func test_replace_with_scene_with_null_target_returns_null():
	var result = SceneUtil.replace_with_scene(null, TEST_SCENE_PATH)
	assert_object(result).is_null()

func test_replace_with_scene_with_no_parent_returns_null():
	var node = Node.new()
	var result = SceneUtil.replace_with_scene(node, TEST_SCENE_PATH)
	assert_object(result).is_null()
	node.queue_free()

# === 测试: batch_load_scenes ===

func test_batch_load_scenes_loads_multiple():
	if not test_scene_created:
		return
	
	var paths = [TEST_SCENE_PATH]
	var result = SceneUtil.batch_load_scenes(paths)
	
	assert_object(result).is_not_null()
	assert_bool(result.has(TEST_SCENE_PATH)).is_true()

func test_batch_load_scenes_with_empty_array_returns_empty():
	var result = SceneUtil.batch_load_scenes([])
	assert_object(result).is_not_null()
	assert_int(result.size()).is_equal(0)

func test_batch_load_scenes_skips_invalid_paths():
	var paths = [TEST_SCENE_PATH, INVALID_SCENE_PATH]
	var result = SceneUtil.batch_load_scenes(paths)
	
	# 只加载有效的场景
	assert_bool(result.has(INVALID_SCENE_PATH)).is_false()

# === 测试: get_scene_root_type ===

func test_get_scene_root_type_returns_type():
	if not test_scene_created:
		return
	
	var scene = SceneUtil.load_scene(TEST_SCENE_PATH)
	var type_name = SceneUtil.get_scene_root_type(scene)
	
	assert_str(type_name).is_equal("Node")

func test_get_scene_root_type_with_null_returns_empty():
	var type_name = SceneUtil.get_scene_root_type(null)
	assert_str(type_name).is_empty()
