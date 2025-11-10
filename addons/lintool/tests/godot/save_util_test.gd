extends GdUnitTestSuite

# SaveUtil 工具类测试套件
# 测试覆盖: 存档保存、加载、验证等功能

const SaveUtil = preload("res://addons/lintool/godot/save_util.gd")

var test_slot: int = 1
var test_data: Dictionary

func before_test():
	test_data = {
		"version": 1,
		"player": {
			"name": "TestPlayer",
			"level": 10,
			"health": 100
		},
		"score": 1000
	}

func after_test():
	# 清理测试存档
	for slot in range(1, 11):
		SaveUtil.delete_save(slot)

# === 测试: save_game ===

func test_save_game_basic():
	var result = SaveUtil.save_game(test_data, test_slot)
	assert_bool(result).is_true()
	assert_bool(SaveUtil.has_save(test_slot)).is_true()

func test_save_game_empty_data():
	var result = SaveUtil.save_game({}, test_slot)
	assert_bool(result).is_false()

func test_save_game_invalid_slot_low():
	var result = SaveUtil.save_game(test_data, 0)
	assert_bool(result).is_false()

func test_save_game_invalid_slot_high():
	var result = SaveUtil.save_game(test_data, 11)
	assert_bool(result).is_false()

func test_save_game_overwrite():
	SaveUtil.save_game(test_data, test_slot)
	var new_data = {"version": 2, "score": 2000}
	var result = SaveUtil.save_game(new_data, test_slot)
	assert_bool(result).is_true()

# === 测试: load_game ===

func test_load_game_basic():
	SaveUtil.save_game(test_data, test_slot)
	var loaded = SaveUtil.load_game(test_slot)
	
	assert_dict(loaded).is_not_empty()
	assert_int(loaded.get("version", 0)).is_equal(1)
	assert_int(loaded.get("score", 0)).is_equal(1000)

func test_load_game_not_exists():
	var loaded = SaveUtil.load_game(5)
	assert_dict(loaded).is_empty()

func test_load_game_invalid_slot():
	var loaded = SaveUtil.load_game(0)
	assert_dict(loaded).is_empty()

func test_load_game_preserves_data():
	SaveUtil.save_game(test_data, test_slot)
	var loaded = SaveUtil.load_game(test_slot)
	
	assert_str(loaded["player"]["name"]).is_equal("TestPlayer")
	assert_int(loaded["player"]["level"]).is_equal(10)

# === 测试: delete_save ===

func test_delete_save_basic():
	SaveUtil.save_game(test_data, test_slot)
	var result = SaveUtil.delete_save(test_slot)
	
	assert_bool(result).is_true()
	assert_bool(SaveUtil.has_save(test_slot)).is_false()

func test_delete_save_not_exists():
	var result = SaveUtil.delete_save(5)
	assert_bool(result).is_true()

func test_delete_save_invalid_slot():
	var result = SaveUtil.delete_save(0)
	assert_bool(result).is_false()

# === 测试: has_save ===

func test_has_save_exists():
	SaveUtil.save_game(test_data, test_slot)
	assert_bool(SaveUtil.has_save(test_slot)).is_true()

func test_has_save_not_exists():
	assert_bool(SaveUtil.has_save(5)).is_false()

func test_has_save_invalid_slot():
	assert_bool(SaveUtil.has_save(0)).is_false()

# === 测试: get_save_info ===

func test_get_save_info_basic():
	SaveUtil.save_game(test_data, test_slot)
	var info = SaveUtil.get_save_info(test_slot)
	
	assert_dict(info).is_not_empty()
	assert_int(info.get("slot", 0)).is_equal(test_slot)
	assert_int(info.get("version", 0)).is_equal(1)

func test_get_save_info_not_exists():
	var info = SaveUtil.get_save_info(5)
	assert_dict(info).is_empty()

func test_get_save_info_has_timestamp():
	SaveUtil.save_game(test_data, test_slot)
	var info = SaveUtil.get_save_info(test_slot)
	
	assert_int(info.get("timestamp", 0)).is_greater(0)

# === 测试: list_saves ===

func test_list_saves_empty():
	var saves = SaveUtil.list_saves()
	assert_array(saves).is_empty()

func test_list_saves_multiple():
	SaveUtil.save_game(test_data, 1)
	SaveUtil.save_game(test_data, 2)
	SaveUtil.save_game(test_data, 3)
	
	var saves = SaveUtil.list_saves()
	assert_array(saves).has_size(3)

func test_list_saves_has_slot_info():
	SaveUtil.save_game(test_data, 1)
	var saves = SaveUtil.list_saves()
	
	assert_int(saves[0].get("slot", 0)).is_equal(1)

# === 测试: auto_save ===

func test_auto_save_basic():
	var result = SaveUtil.auto_save(test_data)
	assert_bool(result).is_true()

func test_auto_save_empty_data():
	var result = SaveUtil.auto_save({})
	assert_bool(result).is_false()

# === 测试: migrate_save ===

func test_migrate_save_basic():
	var old_data = {"version": 1, "score": 100}
	var migrated = SaveUtil.migrate_save(1, old_data)
	
	assert_dict(migrated).is_not_empty()
	assert_int(migrated.get("score", 0)).is_equal(100)

func test_migrate_save_empty_data():
	var migrated = SaveUtil.migrate_save(1, {})
	assert_dict(migrated).is_empty()

# === 测试: verify_save ===

func test_verify_save_valid():
	SaveUtil.save_game(test_data, test_slot)
	var result = SaveUtil.verify_save(test_slot)
	assert_bool(result).is_true()

func test_verify_save_not_exists():
	var result = SaveUtil.verify_save(5)
	assert_bool(result).is_false()

# === 综合测试: 完整存档流程 ===

func test_complete_save_load_cycle():
	# 保存
	var save_result = SaveUtil.save_game(test_data, test_slot)
	assert_bool(save_result).is_true()
	
	# 验证
	var verify_result = SaveUtil.verify_save(test_slot)
	assert_bool(verify_result).is_true()
	
	# 加载
	var loaded = SaveUtil.load_game(test_slot)
	assert_dict(loaded).is_not_empty()
	assert_int(loaded.get("version", 0)).is_equal(1)
	
	# 删除
	var delete_result = SaveUtil.delete_save(test_slot)
	assert_bool(delete_result).is_true()
	
	# 确认删除
	assert_bool(SaveUtil.has_save(test_slot)).is_false()
