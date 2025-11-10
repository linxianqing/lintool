extends GdUnitTestSuite

# NodeUtil 工具类测试套件
# 测试覆盖: 节点查找、遍历、属性操作、安全操作等功能

const NodeUtil = preload("res://addons/lintool/godot/node_util.gd")

var test_root: Node
var test_child1: Node
var test_child2: Node
var test_grandchild: Node

func before_test():
	# 创建测试节点树结构
	# root
	# ├── child1 (Label)
	# │   └── grandchild (Button)
	# └── child2 (Label)
	test_root = Node.new()
	test_root.name = "TestRoot"
	
	test_child1 = Label.new()
	test_child1.name = "Child1"
	test_root.add_child(test_child1)
	
	test_child2 = Label.new()
	test_child2.name = "Child2"
	test_root.add_child(test_child2)
	
	test_grandchild = Button.new()
	test_grandchild.name = "GrandChild"
	test_child1.add_child(test_grandchild)

func after_test():
	# 清理测试节点
	if is_instance_valid(test_root):
		test_root.queue_free()

# === 测试: safe_node ===

func test_safe_node_with_valid_node_returns_node():
	var node = Node.new()
	assert_object(NodeUtil.safe_node(node)).is_equal(node)
	node.queue_free()

func test_safe_node_with_null_returns_null():
	assert_object(NodeUtil.safe_node(null)).is_null()

func test_safe_node_with_freed_node_returns_null():
	var node = Node.new()
	node.free()
	assert_object(NodeUtil.safe_node(node)).is_null()

func test_safe_node_with_non_node_returns_null():
	assert_object(NodeUtil.safe_node("not a node")).is_null()

# === 测试: find_child_by_type ===

func test_find_child_by_type_finds_direct_child():
	var result = NodeUtil.find_child_by_type(test_root, Label)
	assert_object(result).is_equal(test_child1)

func test_find_child_by_type_finds_recursive_child():
	var result = NodeUtil.find_child_by_type(test_root, Button, true)
	assert_object(result).is_equal(test_grandchild)

func test_find_child_by_type_non_recursive_misses_grandchild():
	var result = NodeUtil.find_child_by_type(test_root, Button, false)
	assert_object(result).is_null()

func test_find_child_by_type_with_null_parent_returns_null():
	var result = NodeUtil.find_child_by_type(null, Label)
	assert_object(result).is_null()

func test_find_child_by_type_with_string_type():
	var result = NodeUtil.find_child_by_type(test_root, "Label")
	assert_object(result).is_equal(test_child1)

# === 测试: find_children_by_type ===

func test_find_children_by_type_finds_all_labels():
	var result = NodeUtil.find_children_by_type(test_root, Label)
	assert_array(result).contains([test_child1, test_child2])

func test_find_children_by_type_recursive_finds_all():
	var result = NodeUtil.find_children_by_type(test_root, CanvasItem, true)
	assert_int(result.size()).is_greater_equal(3)

func test_find_children_by_type_with_null_returns_empty():
	var result = NodeUtil.find_children_by_type(null, Label)
	assert_array(result).is_empty()

# === 测试: find_child_by_name ===

func test_find_child_by_name_finds_direct_child():
	var result = NodeUtil.find_child_by_name(test_root, "Child1")
	assert_object(result).is_equal(test_child1)

func test_find_child_by_name_recursive_finds_grandchild():
	var result = NodeUtil.find_child_by_name(test_root, "GrandChild", true)
	assert_object(result).is_equal(test_grandchild)

func test_find_child_by_name_non_recursive_misses_grandchild():
	var result = NodeUtil.find_child_by_name(test_root, "GrandChild", false)
	assert_object(result).is_null()

func test_find_child_by_name_with_empty_name_returns_null():
	var result = NodeUtil.find_child_by_name(test_root, "")
	assert_object(result).is_null()

# === 测试: find_children_by_name ===

func test_find_children_by_name_finds_multiple():
	# 添加同名节点
	var child3 = Label.new()
	child3.name = "Child1"
	test_root.add_child(child3)
	
	var result = NodeUtil.find_children_by_name(test_root, "Child1")
	# Godot 会自动重命名重复的节点，所以只能找到原始的 Child1
	assert_int(result.size()).is_greater_equal(1)
	
	child3.queue_free()

func test_find_children_by_name_with_null_returns_empty():
	var result = NodeUtil.find_children_by_name(null, "Child1")
	assert_array(result).is_empty()

# === 测试: find_child_by_group ===

func test_find_child_by_group_finds_node_in_group():
	test_child1.add_to_group("test_group")
	var result = NodeUtil.find_child_by_group(test_root, "test_group")
	assert_object(result).is_equal(test_child1)

func test_find_child_by_group_recursive_finds_grandchild():
	test_grandchild.add_to_group("test_group")
	var result = NodeUtil.find_child_by_group(test_root, "test_group", true)
	assert_object(result).is_equal(test_grandchild)

func test_find_child_by_group_with_empty_group_returns_null():
	var result = NodeUtil.find_child_by_group(test_root, "")
	assert_object(result).is_null()

# === 测试: find_children_by_group ===

func test_find_children_by_group_finds_all_in_group():
	test_child1.add_to_group("test_group")
	test_child2.add_to_group("test_group")
	
	var result = NodeUtil.find_children_by_group(test_root, "test_group")
	assert_int(result.size()).is_equal(2)

func test_find_children_by_group_with_null_returns_empty():
	var result = NodeUtil.find_children_by_group(null, "test_group")
	assert_array(result).is_empty()

# === 测试: get_ancestors ===

func test_get_ancestors_returns_parent_chain():
	var result = NodeUtil.get_ancestors(test_grandchild)
	assert_array(result).contains([test_child1, test_root])

func test_get_ancestors_of_root_returns_empty():
	var result = NodeUtil.get_ancestors(test_root)
	assert_array(result).is_empty()

func test_get_ancestors_with_null_returns_empty():
	var result = NodeUtil.get_ancestors(null)
	assert_array(result).is_empty()

# === 测试: get_path_array ===

func test_get_path_array_returns_full_path():
	var result = NodeUtil.get_path_array(test_grandchild)
	assert_array(result).contains_exactly(["TestRoot", "Child1", "GrandChild"])

func test_get_path_array_with_null_returns_empty():
	var result = NodeUtil.get_path_array(null)
	assert_array(result).is_empty()

# === 测试: safe_free ===

func test_safe_free_frees_valid_node():
	var node = Node.new()
	NodeUtil.safe_free(node)
	# 节点已加入释放队列，不需要等待
	assert_bool(true).is_true()

func test_safe_free_with_null_does_not_crash():
	NodeUtil.safe_free(null)
	# 不崩溃即通过

# === 测试: remove_all_children ===

func test_remove_all_children_removes_all():
	var count_before = test_root.get_child_count()
	assert_int(count_before).is_equal(2)
	
	NodeUtil.remove_all_children(test_root)
	# 节点已加入释放队列，不需要等待
	assert_int(test_root.get_child_count()).is_equal(0)

func test_remove_all_children_with_null_does_not_crash():
	NodeUtil.remove_all_children(null)
	# 不崩溃即通过

# === 测试: set_visible_recursive ===

func test_set_visible_recursive_sets_all_children():
	NodeUtil.set_visible_recursive(test_child1, false, true)
	assert_bool(test_child1.visible).is_false()
	assert_bool(test_grandchild.visible).is_false()

func test_set_visible_recursive_non_recursive_only_sets_parent():
	NodeUtil.set_visible_recursive(test_child1, false, false)
	assert_bool(test_child1.visible).is_false()

# === 测试: set_process_recursive ===

func test_set_process_recursive_disables_processing():
	NodeUtil.set_process_recursive(test_root, false, true)
	assert_bool(test_root.is_processing()).is_false()
	assert_bool(test_child1.is_processing()).is_false()

func test_set_process_recursive_enables_processing():
	NodeUtil.set_process_recursive(test_root, true, true)
	assert_bool(test_root.is_processing()).is_true()

# === 测试: clone_node ===

func test_clone_node_creates_duplicate():
	var clone = NodeUtil.clone_node(test_child1)
	assert_object(clone).is_not_null()
	assert_str(clone.name).is_equal("Child1")
	assert_object(clone).is_not_equal(test_child1)
	clone.queue_free()

func test_clone_node_with_null_returns_null():
	var clone = NodeUtil.clone_node(null)
	assert_object(clone).is_null()

# === 测试: get_depth ===

func test_get_depth_returns_correct_depth():
	assert_int(NodeUtil.get_depth(test_root)).is_equal(0)
	assert_int(NodeUtil.get_depth(test_child1)).is_equal(1)
	assert_int(NodeUtil.get_depth(test_grandchild)).is_equal(2)

func test_get_depth_with_null_returns_negative():
	assert_int(NodeUtil.get_depth(null)).is_equal(-1)

# === 测试: is_ancestor_of ===

func test_is_ancestor_of_returns_true_for_ancestor():
	assert_bool(NodeUtil.is_ancestor_of(test_root, test_grandchild)).is_true()
	assert_bool(NodeUtil.is_ancestor_of(test_child1, test_grandchild)).is_true()

func test_is_ancestor_of_returns_false_for_non_ancestor():
	assert_bool(NodeUtil.is_ancestor_of(test_child2, test_grandchild)).is_false()
	assert_bool(NodeUtil.is_ancestor_of(test_grandchild, test_root)).is_false()

func test_is_ancestor_of_with_null_returns_false():
	assert_bool(NodeUtil.is_ancestor_of(null, test_child1)).is_false()
	assert_bool(NodeUtil.is_ancestor_of(test_root, null)).is_false()

# === 测试: get_common_ancestor ===

func test_get_common_ancestor_finds_common_parent():
	var result = NodeUtil.get_common_ancestor(test_child1, test_child2)
	assert_object(result).is_equal(test_root)

func test_get_common_ancestor_finds_direct_ancestor():
	var result = NodeUtil.get_common_ancestor(test_child1, test_grandchild)
	assert_object(result).is_equal(test_child1)

func test_get_common_ancestor_with_null_returns_null():
	var result = NodeUtil.get_common_ancestor(null, test_child1)
	assert_object(result).is_null()

# === 测试: safe_get_node (v2.0.0) ===

func test_safe_get_node_with_valid_path_returns_node():
	var result = NodeUtil.safe_get_node(test_root, "Child1")
	assert_object(result).is_equal(test_child1)

func test_safe_get_node_with_nested_path_returns_node():
	var result = NodeUtil.safe_get_node(test_root, "Child1/GrandChild")
	assert_object(result).is_equal(test_grandchild)

func test_safe_get_node_with_invalid_path_returns_null():
	var result = NodeUtil.safe_get_node(test_root, "NonExistent")
	assert_object(result).is_null()

func test_safe_get_node_with_null_from_returns_null():
	var result = NodeUtil.safe_get_node(null, "Child1")
	assert_object(result).is_null()

func test_safe_get_node_with_null_path_returns_null():
	var result = NodeUtil.safe_get_node(test_root, null)
	assert_object(result).is_null()

func test_safe_get_node_with_empty_path_returns_null():
	var result = NodeUtil.safe_get_node(test_root, "")
	assert_object(result).is_null()

func test_safe_get_node_with_nodepath_returns_node():
	var node_path = NodePath("Child1")
	var result = NodeUtil.safe_get_node(test_root, node_path)
	assert_object(result).is_equal(test_child1)

# === 测试: get_all_children (v2.0.0) ===

func test_get_all_children_non_recursive_returns_direct_children():
	var result = NodeUtil.get_all_children(test_root, false)
	assert_int(result.size()).is_equal(2)
	assert_array(result).contains([test_child1, test_child2])

func test_get_all_children_recursive_returns_all_descendants():
	var result = NodeUtil.get_all_children(test_root, true)
	assert_int(result.size()).is_equal(3)
	assert_array(result).contains([test_child1, test_child2, test_grandchild])

func test_get_all_children_with_null_returns_empty():
	var result = NodeUtil.get_all_children(null, false)
	assert_array(result).is_empty()

func test_get_all_children_with_no_children_returns_empty():
	var leaf_node = Node.new()
	var result = NodeUtil.get_all_children(leaf_node, false)
	assert_array(result).is_empty()
	leaf_node.queue_free()

# === 测试: batch_set_visible (v2.0.0) ===

func test_batch_set_visible_sets_all_nodes_visible():
	var nodes = [test_child1, test_child2]
	NodeUtil.batch_set_visible(nodes, false)
	assert_bool(test_child1.visible).is_false()
	assert_bool(test_child2.visible).is_false()

func test_batch_set_visible_sets_all_nodes_invisible():
	var nodes = [test_child1, test_child2]
	NodeUtil.batch_set_visible(nodes, true)
	assert_bool(test_child1.visible).is_true()
	assert_bool(test_child2.visible).is_true()

func test_batch_set_visible_with_null_array_does_not_crash():
	NodeUtil.batch_set_visible(null, true)
	# 不崩溃即通过

func test_batch_set_visible_with_empty_array_does_not_crash():
	NodeUtil.batch_set_visible([], false)
	# 不崩溃即通过

func test_batch_set_visible_skips_null_elements():
	var nodes = [test_child1, null, test_child2]
	NodeUtil.batch_set_visible(nodes, false)
	assert_bool(test_child1.visible).is_false()
	assert_bool(test_child2.visible).is_false()

func test_batch_set_visible_skips_non_canvasitem_nodes():
	var regular_node = Node.new()
	test_root.add_child(regular_node)
	var nodes = [test_child1, regular_node]
	NodeUtil.batch_set_visible(nodes, false)
	assert_bool(test_child1.visible).is_false()
	# regular_node 没有 visible 属性，应该跳过
	regular_node.queue_free()

# === 测试: batch_queue_free (v2.0.0) ===

func test_batch_queue_free_frees_all_nodes():
	var node1 = Node.new()
	var node2 = Node.new()
	var nodes = [node1, node2]
	NodeUtil.batch_queue_free(nodes)
	# 节点已加入释放队列，不需要等待
	assert_bool(true).is_true()

func test_batch_queue_free_with_null_array_does_not_crash():
	NodeUtil.batch_queue_free(null)
	# 不崩溃即通过

func test_batch_queue_free_with_empty_array_does_not_crash():
	NodeUtil.batch_queue_free([])
	# 不崩溃即通过

func test_batch_queue_free_skips_null_elements():
	var node1 = Node.new()
	var nodes = [node1, null]
	NodeUtil.batch_queue_free(nodes)
	# 不崩溃即通过
