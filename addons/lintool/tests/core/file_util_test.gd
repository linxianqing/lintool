extends GdUnitTestSuite

# FileUtil 工具类测试套件
# 测试覆盖: 文件存在性检查、路径处理、扩展名操作等功能

const FileUtil = preload("res://addons/lintool/core/file_util.gd")

var test_dir: String = "user://lintool_test"
var test_file: String = "user://lintool_test/test.txt"

func before():
	# 创建测试目录
	DirAccess.make_dir_absolute(test_dir)

func after():
	# 清理测试文件和目录
	if FileAccess.file_exists(test_file):
		DirAccess.remove_absolute(test_file)
	if DirAccess.dir_exists_absolute(test_dir):
		DirAccess.remove_absolute(test_dir)

# === 测试: normalize_path ===

func test_normalize_path_converts_backslashes():
	var result = FileUtil.normalize_path("C:\\Users\\Test\\file.txt")
	assert_str(result).is_equal("C:/Users/Test/file.txt")

func test_normalize_path_with_null_returns_empty():
	assert_str(FileUtil.normalize_path(null)).is_equal("")

func test_normalize_path_removes_duplicate_slashes():
	var result = FileUtil.normalize_path("res://addons//lintool///core")
	assert_str(result).is_equal("res:/addons/lintool/core")

# === 测试: join_path ===

func test_join_path_basic():
	var result = FileUtil.join_path(["res://addons", "lintool", "core"])
	assert_str(result).is_equal("res:/addons/lintool/core")

func test_join_path_empty_array():
	assert_str(FileUtil.join_path([])).is_equal("")

func test_join_path_with_null_returns_empty():
	assert_str(FileUtil.join_path(null)).is_equal("")

func test_join_path_single_element():
	assert_str(FileUtil.join_path(["res://test"])).is_equal("res:/test")

# === 测试: get_extension ===

func test_get_extension_basic():
	assert_str(FileUtil.get_extension("test.txt")).is_equal("txt")

func test_get_extension_multiple_dots():
	assert_str(FileUtil.get_extension("archive.tar.gz")).is_equal("gz")

func test_get_extension_no_extension():
	assert_str(FileUtil.get_extension("README")).is_equal("")

func test_get_extension_with_null_returns_empty():
	assert_str(FileUtil.get_extension(null)).is_equal("")

func test_get_extension_hidden_file():
	assert_str(FileUtil.get_extension(".gitignore")).is_equal("gitignore")

# === 测试: change_extension ===

func test_change_extension_basic():
	var result = FileUtil.change_extension("test.txt", "md")
	assert_str(result).is_equal("test.md")

func test_change_extension_with_dot():
	var result = FileUtil.change_extension("test.txt", ".md")
	assert_str(result).is_equal("test.md")

func test_change_extension_no_original_extension():
	var result = FileUtil.change_extension("README", "md")
	assert_str(result).is_equal("README.md")

func test_change_extension_with_null_path_returns_empty():
	assert_str(FileUtil.change_extension(null, "txt")).is_equal("")

# === 测试: write_text 和 read_text ===

func test_write_and_read_text():
	var content = "Hello, World!"
	var success = FileUtil.write_text(test_file, content)
	assert_bool(success).is_true()
	
	var read_content = FileUtil.read_text(test_file, "")
	assert_str(read_content).is_equal(content)

func test_read_text_nonexistent_file_returns_default():
	var result = FileUtil.read_text("user://nonexistent.txt", "default")
	assert_str(result).is_equal("default")

func test_write_text_with_null_path_returns_false():
	assert_bool(FileUtil.write_text(null, "content")).is_false()

# === 测试: write_json 和 read_json ===

func test_write_and_read_json():
	var data = {"name": "Alice", "age": 25, "items": [1, 2, 3]}
	var json_file = test_dir + "/test.json"
	
	var success = FileUtil.write_json(json_file, data)
	assert_bool(success).is_true()
	
	var read_data = FileUtil.read_json(json_file, null)
	assert_object(read_data).is_not_null()
	assert_str(read_data["name"]).is_equal("Alice")
	# JSON 解析后数字默认为 float 类型
	assert_that(read_data["age"]).is_equal(25.0)
	
	# 清理
	DirAccess.remove_absolute(json_file)

func test_read_json_nonexistent_file_returns_default():
	var result = FileUtil.read_json("user://nonexistent.json", {"default": true})
	assert_dict(result).contains_key_value("default", true)

func test_read_json_invalid_json_returns_default():
	var invalid_file = test_dir + "/invalid.json"
	FileUtil.write_text(invalid_file, "not valid json")
	
	var result = FileUtil.read_json(invalid_file, {"error": true})
	assert_dict(result).contains_key_value("error", true)
	
	# 清理
	DirAccess.remove_absolute(invalid_file)

# === 测试: exists ===

func test_exists_file():
	FileUtil.write_text(test_file, "test")
	assert_bool(FileUtil.exists(test_file)).is_true()

func test_exists_directory():
	assert_bool(FileUtil.exists(test_dir)).is_true()

func test_exists_nonexistent_returns_false():
	assert_bool(FileUtil.exists("user://nonexistent")).is_false()

# === 测试: is_file ===

func test_is_file_returns_true_for_file():
	FileUtil.write_text(test_file, "test")
	assert_bool(FileUtil.is_file(test_file)).is_true()

func test_is_file_returns_false_for_directory():
	assert_bool(FileUtil.is_file(test_dir)).is_false()

# === 测试: is_dir ===

func test_is_dir_returns_true_for_directory():
	assert_bool(FileUtil.is_dir(test_dir)).is_true()

func test_is_dir_returns_false_for_file():
	FileUtil.write_text(test_file, "test")
	assert_bool(FileUtil.is_dir(test_file)).is_false()
