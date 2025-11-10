extends GdUnitTestSuite

# StringUtil 工具类测试套件
# 测试覆盖: 字符串判空、格式化、转换、截取、填充等功能

const StringUtil = preload("res://addons/lintool/core/string_util.gd")

# === 测试: is_empty ===

func test_is_empty_with_null_returns_true():
	assert_bool(StringUtil.is_empty(null)).is_true()

func test_is_empty_with_empty_string_returns_true():
	assert_bool(StringUtil.is_empty("")).is_true()

func test_is_empty_with_whitespace_only_returns_true():
	assert_bool(StringUtil.is_empty("   ")).is_true()
	assert_bool(StringUtil.is_empty("\t\n")).is_true()

func test_is_empty_with_valid_string_returns_false():
	assert_bool(StringUtil.is_empty("hello")).is_false()
	assert_bool(StringUtil.is_empty(" hello ")).is_false()

# === 测试: is_not_empty ===

func test_is_not_empty_with_null_returns_false():
	assert_bool(StringUtil.is_not_empty(null)).is_false()

func test_is_not_empty_with_empty_string_returns_false():
	assert_bool(StringUtil.is_not_empty("")).is_false()

func test_is_not_empty_with_valid_string_returns_true():
	assert_bool(StringUtil.is_not_empty("hello")).is_true()

# === 测试: trim_all ===

func test_trim_all_removes_all_whitespace():
	assert_str(StringUtil.trim_all("  hello  world  ")).is_equal("helloworld")

func test_trim_all_with_null_returns_empty_string():
	assert_str(StringUtil.trim_all(null)).is_equal("")

func test_trim_all_with_tabs_and_newlines():
	assert_str(StringUtil.trim_all("hello\t\nworld")).is_equal("helloworld")

# === 测试: format_template ===

func test_format_template_replaces_placeholders():
	var result = StringUtil.format_template("Hello {name}, you are {age} years old", {"name": "Alice", "age": 25})
	assert_str(result).is_equal("Hello Alice, you are 25 years old")

func test_format_template_with_missing_key_keeps_placeholder():
	var result = StringUtil.format_template("Hello {name}", {})
	assert_str(result).is_equal("Hello {name}")

func test_format_template_with_null_params_returns_original():
	var result = StringUtil.format_template("Hello {name}", null)
	assert_str(result).is_equal("Hello {name}")

func test_format_template_with_empty_template():
	assert_str(StringUtil.format_template("", {"key": "value"})).is_equal("")

# === 测试: to_camel_case ===

func test_to_camel_case_from_snake_case():
	assert_str(StringUtil.to_camel_case("hello_world")).is_equal("helloWorld")

func test_to_camel_case_from_space_separated():
	assert_str(StringUtil.to_camel_case("hello world")).is_equal("helloWorld")

func test_to_camel_case_with_null_returns_empty():
	assert_str(StringUtil.to_camel_case(null)).is_equal("")

func test_to_camel_case_already_camel():
	assert_str(StringUtil.to_camel_case("helloWorld")).is_equal("helloWorld")

# === 测试: to_snake_case ===

func test_to_snake_case_from_camel_case():
	assert_str(StringUtil.to_snake_case("helloWorld")).is_equal("hello_world")

func test_to_snake_case_from_pascal_case():
	assert_str(StringUtil.to_snake_case("HelloWorld")).is_equal("hello_world")

func test_to_snake_case_with_null_returns_empty():
	assert_str(StringUtil.to_snake_case(null)).is_equal("")

func test_to_snake_case_already_snake():
	assert_str(StringUtil.to_snake_case("hello_world")).is_equal("hello_world")

# === 测试: truncate ===

func test_truncate_longer_string():
	assert_str(StringUtil.truncate("Hello World", 5, "...")).is_equal("Hello...")

func test_truncate_shorter_string_unchanged():
	assert_str(StringUtil.truncate("Hi", 5, "...")).is_equal("Hi")

func test_truncate_with_null_returns_empty():
	assert_str(StringUtil.truncate(null, 5, "...")).is_equal("")

func test_truncate_with_negative_length():
	assert_str(StringUtil.truncate("Hello", -1, "...")).is_equal("...")

func test_truncate_with_empty_suffix():
	assert_str(StringUtil.truncate("Hello World", 5, "")).is_equal("Hello")

# === 测试: pad_left ===

func test_pad_left_adds_padding():
	assert_str(StringUtil.pad_left("5", 3, "0")).is_equal("005")

func test_pad_left_no_padding_needed():
	assert_str(StringUtil.pad_left("hello", 3, "0")).is_equal("hello")

func test_pad_left_with_null_returns_padded_empty():
	assert_str(StringUtil.pad_left(null, 3, "0")).is_equal("000")

func test_pad_left_with_empty_char_uses_space():
	assert_str(StringUtil.pad_left("5", 3, "")).is_equal("  5")

# === 测试: pad_right ===

func test_pad_right_adds_padding():
	assert_str(StringUtil.pad_right("5", 3, "0")).is_equal("500")

func test_pad_right_no_padding_needed():
	assert_str(StringUtil.pad_right("hello", 3, "0")).is_equal("hello")

func test_pad_right_with_null_returns_padded_empty():
	assert_str(StringUtil.pad_right(null, 3, "0")).is_equal("000")

# === 测试: similarity ===

func test_similarity_identical_strings():
	assert_float(StringUtil.similarity("hello", "hello")).is_equal(1.0)

func test_similarity_completely_different():
	var sim = StringUtil.similarity("abc", "xyz")
	assert_float(sim).is_less_equal(0.5)

func test_similarity_partially_similar():
	var sim = StringUtil.similarity("hello", "hallo")
	assert_float(sim).is_greater(0.5)
	assert_float(sim).is_less(1.0)

func test_similarity_with_null_returns_zero():
	assert_float(StringUtil.similarity(null, "hello")).is_equal(0.0)
	assert_float(StringUtil.similarity("hello", null)).is_equal(0.0)

func test_similarity_empty_strings():
	assert_float(StringUtil.similarity("", "")).is_equal(1.0)
