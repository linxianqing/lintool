extends RefCounted

## 存档工具类
## 提供游戏数据序列化、多存档管理、版本迁移等功能
## 所有方法均为静态方法,无需实例化

const CryptoUtil = preload("res://addons/lintool/core/crypto_util.gd")

## 存档配置
const SAVE_DIR = "user://saves/"
const AUTO_SAVE_SLOT = 0
const MIN_SLOT = 1
const MAX_SLOT = 10

## 保存游戏数据到指定槽位
## @param data: Dictionary - 游戏数据
## @param slot: int - 存档槽位(1-10)
## @return bool - 是否保存成功
static func save_game(data: Dictionary, slot: int) -> bool:
	if data.is_empty():
		push_error("Save data is empty")
		return false
	
	if slot < MIN_SLOT or slot > MAX_SLOT:
		push_error("Save slot out of range [%d, %d]" % [MIN_SLOT, MAX_SLOT])
		return false
	
	# 确保存档目录存在
	if not DirAccess.dir_exists_absolute(SAVE_DIR):
		DirAccess.make_dir_recursive_absolute(SAVE_DIR)
	
	# 添加元数据
	var save_data = data.duplicate(true)
	save_data["_metadata"] = {
		"timestamp": Time.get_unix_time_from_system(),
		"slot": slot,
		"version": save_data.get("version", 1)
	}
	
	# 生成校验和
	var json_str = JSON.stringify(save_data)
	var checksum = CryptoUtil.sha256(json_str)
	save_data["_checksum"] = checksum
	
	# 加密数据
	var encrypted = CryptoUtil.xor_encrypt(JSON.stringify(save_data), _get_save_key(slot))
	
	# 写入文件
	var file_path = _get_save_path(slot)
	var file = FileAccess.open(file_path, FileAccess.WRITE)
	if file == null:
		push_error("Failed to open save file: " + file_path)
		return false
	
	file.store_string(encrypted)
	file.close()
	
	return true

## 加载指定槽位的游戏数据
## @param slot: int - 存档槽位
## @return Dictionary - 游戏数据,失败返回空字典
static func load_game(slot: int) -> Dictionary:
	if slot < MIN_SLOT or slot > MAX_SLOT:
		push_error("Save slot out of range")
		return {}
	
	var file_path = _get_save_path(slot)
	if not FileAccess.file_exists(file_path):
		return {}
	
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		push_error("Failed to open save file")
		return {}
	
	var encrypted = file.get_as_text()
	file.close()
	
	# 解密数据
	var json_str = CryptoUtil.xor_decrypt(encrypted, _get_save_key(slot))
	
	# 解析JSON
	var json = JSON.new()
	var error = json.parse(json_str)
	if error != OK:
		push_error("Failed to parse save data")
		return {}
	
	var data = json.data
	if not data is Dictionary:
		return {}
	
	# 验证校验和
	var stored_checksum = data.get("_checksum", "")
	data.erase("_checksum")
	var calculated_checksum = CryptoUtil.sha256(JSON.stringify(data))
	
	if stored_checksum != calculated_checksum:
		push_warning("Save file checksum mismatch, data may be corrupted")
	
	# 移除元数据
	data.erase("_metadata")
	
	return data

## 删除指定存档
## @param slot: int - 存档槽位
## @return bool - 是否删除成功
static func delete_save(slot: int) -> bool:
	if slot < MIN_SLOT or slot > MAX_SLOT:
		return false
	
	var file_path = _get_save_path(slot)
	if not FileAccess.file_exists(file_path):
		return true
	
	var dir = DirAccess.open(SAVE_DIR)
	if dir == null:
		return false
	
	var error = dir.remove(file_path)
	return error == OK

## 检查存档槽是否有数据
## @param slot: int - 存档槽位
## @return bool - 是否存在存档
static func has_save(slot: int) -> bool:
	if slot < MIN_SLOT or slot > MAX_SLOT:
		return false
	
	return FileAccess.file_exists(_get_save_path(slot))

## 获取存档信息
## @param slot: int - 存档槽位
## @return Dictionary - 存档信息(时间、版本等)
static func get_save_info(slot: int) -> Dictionary:
	if not has_save(slot):
		return {}
	
	var file_path = _get_save_path(slot)
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		return {}
	
	var encrypted = file.get_as_text()
	file.close()
	
	var json_str = CryptoUtil.xor_decrypt(encrypted, _get_save_key(slot))
	var json = JSON.new()
	var error = json.parse(json_str)
	
	if error != OK:
		return {}
	
	var data = json.data
	if not data is Dictionary:
		return {}
	
	return data.get("_metadata", {})

## 列出所有存档槽信息
## @return Array - 存档信息数组
static func list_saves() -> Array:
	var saves = []
	
	for slot in range(MIN_SLOT, MAX_SLOT + 1):
		if has_save(slot):
			var info = get_save_info(slot)
			info["slot"] = slot
			saves.append(info)
	
	return saves

## 自动存档
## @param data: Dictionary - 游戏数据
## @return bool - 是否保存成功
static func auto_save(data: Dictionary) -> bool:
	if data.is_empty():
		return false
	
	# 使用特殊槽位0作为自动存档
	return save_game(data, AUTO_SAVE_SLOT if AUTO_SAVE_SLOT >= MIN_SLOT else MIN_SLOT)

## 迁移旧版本存档
## @param old_version: int - 旧版本号
## @param data: Dictionary - 旧数据
## @return Dictionary - 迁移后的数据
static func migrate_save(old_version: int, data: Dictionary) -> Dictionary:
	if data.is_empty():
		return data
	
	var migrated = data.duplicate(true)
	
	# 这里可以添加版本迁移逻辑
	# 例如:
	# if old_version < 2:
	#     migrated["new_field"] = default_value
	
	push_warning("Save migration from version %d" % old_version)
	
	return migrated

## 验证存档完整性
## @param slot: int - 存档槽位
## @return bool - 数据是否完整
static func verify_save(slot: int) -> bool:
	if not has_save(slot):
		return false
	
	var file_path = _get_save_path(slot)
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		return false
	
	var encrypted = file.get_as_text()
	file.close()
	
	var json_str = CryptoUtil.xor_decrypt(encrypted, _get_save_key(slot))
	var json = JSON.new()
	var error = json.parse(json_str)
	
	if error != OK:
		return false
	
	var data = json.data
	if not data is Dictionary:
		return false
	
	# 验证校验和
	var stored_checksum = data.get("_checksum", "")
	if stored_checksum.is_empty():
		return false
	
	data.erase("_checksum")
	var calculated_checksum = CryptoUtil.sha256(JSON.stringify(data))
	
	return stored_checksum == calculated_checksum

## 获取存档文件路径
static func _get_save_path(slot: int) -> String:
	return SAVE_DIR + "save_%d.sav" % slot

## 获取存档加密密钥
static func _get_save_key(slot: int) -> String:
	return "lintool_save_key_%d" % slot
