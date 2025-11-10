extends GdUnitTestSuite

# ValidationUtil 工具类测试套件
# 测试覆盖: 邮箱、URL、IP验证、范围验证、正则匹配等功能

const ValidationUtil = preload("res://addons/lintool/core/validation_util.gd")

# === 测试: is_email ===

func test_is_email_valid():
	assert_bool(ValidationUtil.is_email("user@example.com")).is_true()
	assert_bool(ValidationUtil.is_email("test.user@domain.co.uk")).is_true()
	assert_bool(ValidationUtil.is_email("user+tag@example.com")).is_true()

func test_is_email_invalid():
	assert_bool(ValidationUtil.is_email("invalid.email")).is_false()
	assert_bool(ValidationUtil.is_email("@example.com")).is_false()
	assert_bool(ValidationUtil.is_email("user@")).is_false()
	assert_bool(ValidationUtil.is_email("")).is_false()

# === 测试: is_url ===

func test_is_url_valid():
	assert_bool(ValidationUtil.is_url("https://godotengine.org")).is_true()
	assert_bool(ValidationUtil.is_url("http://example.com/path")).is_true()
	assert_bool(ValidationUtil.is_url("ftp://files.example.com")).is_true()

func test_is_url_invalid():
	assert_bool(ValidationUtil.is_url("not-a-url")).is_false()
	assert_bool(ValidationUtil.is_url("")).is_false()
	assert_bool(ValidationUtil.is_url("://example.com")).is_false()

# === 测试: is_ip_address ===

func test_is_ip_address_ipv4_valid():
	assert_bool(ValidationUtil.is_ip_address("192.168.1.1", 4)).is_true()
	assert_bool(ValidationUtil.is_ip_address("0.0.0.0", 4)).is_true()
	assert_bool(ValidationUtil.is_ip_address("255.255.255.255", 4)).is_true()

func test_is_ip_address_ipv4_invalid():
	assert_bool(ValidationUtil.is_ip_address("256.1.1.1", 4)).is_false()
	assert_bool(ValidationUtil.is_ip_address("192.168.1", 4)).is_false()
	assert_bool(ValidationUtil.is_ip_address("abc.def.ghi.jkl", 4)).is_false()

func test_is_ip_address_ipv6_valid():
	assert_bool(ValidationUtil.is_ip_address("2001:0db8:85a3:0000:0000:8a2e:0370:7334", 6)).is_true()
	assert_bool(ValidationUtil.is_ip_address("::1", 6)).is_true()

func test_is_ip_address_empty():
	assert_bool(ValidationUtil.is_ip_address("", 4)).is_false()

# === 测试: is_in_range ===

func test_is_in_range_int_valid():
	assert_bool(ValidationUtil.is_in_range(25, 18, 100)).is_true()
	assert_bool(ValidationUtil.is_in_range(18, 18, 100)).is_true()
	assert_bool(ValidationUtil.is_in_range(100, 18, 100)).is_true()

func test_is_in_range_int_invalid():
	assert_bool(ValidationUtil.is_in_range(17, 18, 100)).is_false()
	assert_bool(ValidationUtil.is_in_range(101, 18, 100)).is_false()

func test_is_in_range_float_valid():
	assert_bool(ValidationUtil.is_in_range(2.5, 0.0, 10.0)).is_true()

func test_is_in_range_null():
	assert_bool(ValidationUtil.is_in_range(null, 0, 100)).is_false()

# === 测试: is_length_valid ===

func test_is_length_valid_true():
	assert_bool(ValidationUtil.is_length_valid("player123", 3, 20)).is_true()
	assert_bool(ValidationUtil.is_length_valid("abc", 3, 20)).is_true()
	assert_bool(ValidationUtil.is_length_valid("12345678901234567890", 3, 20)).is_true()

func test_is_length_valid_false():
	assert_bool(ValidationUtil.is_length_valid("ab", 3, 20)).is_false()
	assert_bool(ValidationUtil.is_length_valid("123456789012345678901", 3, 20)).is_false()

func test_is_length_valid_empty():
	assert_bool(ValidationUtil.is_length_valid("", 1, 10)).is_false()
	assert_bool(ValidationUtil.is_length_valid("", 0, 10)).is_true()

# === 测试: matches_pattern ===

func test_matches_pattern_valid():
	assert_bool(ValidationUtil.matches_pattern("Abc123", "^[A-Z][a-z]+[0-9]+$")).is_true()
	assert_bool(ValidationUtil.matches_pattern("test123", "^[a-z]+[0-9]+$")).is_true()

func test_matches_pattern_invalid():
	assert_bool(ValidationUtil.matches_pattern("abc", "^[0-9]+$")).is_false()

func test_matches_pattern_empty():
	assert_bool(ValidationUtil.matches_pattern("", "^[a-z]+$")).is_false()
	assert_bool(ValidationUtil.matches_pattern("test", "")).is_false()

# === 测试: create_rule ===

func test_create_rule_creates_dictionary():
	var rule = ValidationUtil.create_rule("length", {"min": 3, "max": 20})
	
	assert_str(rule["type"]).is_equal("length")
	assert_int(rule["params"]["min"]).is_equal(3)
	assert_int(rule["params"]["max"]).is_equal(20)

func test_create_rule_no_params():
	var rule = ValidationUtil.create_rule("custom")
	
	assert_str(rule["type"]).is_equal("custom")
	assert_object(rule["params"]).is_not_null()

# === 测试: validate ===

func test_validate_passes_all_rules():
	var username = "player123"
	var rules = [
		ValidationUtil.create_rule("length", {"min": 3, "max": 20}),
		ValidationUtil.create_rule("pattern", {"regex": "^[a-zA-Z0-9]+$"})
	]
	
	var result = ValidationUtil.validate(username, rules)
	assert_bool(result["valid"]).is_true()
	assert_array(result["errors"]).is_empty()

func test_validate_fails_length():
	var username = "ab"
	var rules = [
		ValidationUtil.create_rule("length", {"min": 3, "max": 20})
	]
	
	var result = ValidationUtil.validate(username, rules)
	assert_bool(result["valid"]).is_false()
	assert_int(result["errors"].size()).is_greater(0)

func test_validate_fails_pattern():
	var username = "player@123"
	var rules = [
		ValidationUtil.create_rule("pattern", {"regex": "^[a-zA-Z0-9]+$"})
	]
	
	var result = ValidationUtil.validate(username, rules)
	assert_bool(result["valid"]).is_false()

func test_validate_custom_rule():
	var username = "admin"
	var rules = [
		ValidationUtil.create_rule("custom", {"callback": func(v): return not v.begins_with("admin")})
	]
	
	var result = ValidationUtil.validate(username, rules)
	assert_bool(result["valid"]).is_false()

func test_validate_range_rule():
	var age = 150
	var rules = [
		ValidationUtil.create_rule("range", {"min": 18, "max": 100})
	]
	
	var result = ValidationUtil.validate(age, rules)
	assert_bool(result["valid"]).is_false()

func test_validate_empty_rules():
	var result = ValidationUtil.validate("anything", [])
	assert_bool(result["valid"]).is_true()
