extends GdUnitTestSuite

# CryptoUtil 工具类测试套件
# 测试覆盖: 哈希计算、Base64编解码、XOR加密、Token生成等功能

const CryptoUtil = preload("res://addons/lintool/core/crypto_util.gd")

# === 测试: md5 ===

func test_md5_string():
	var result = CryptoUtil.md5("hello")
	assert_str(result).is_not_empty()
	assert_int(result.length()).is_equal(32)  # MD5是32位十六进制

func test_md5_same_input_same_output():
	var result1 = CryptoUtil.md5("test")
	var result2 = CryptoUtil.md5("test")
	assert_str(result1).is_equal(result2)

func test_md5_different_input():
	var result1 = CryptoUtil.md5("test1")
	var result2 = CryptoUtil.md5("test2")
	assert_str(result1).is_not_equal(result2)

func test_md5_empty():
	var result = CryptoUtil.md5("")
	assert_str(result).is_not_empty()

func test_md5_null():
	var result = CryptoUtil.md5(null)
	assert_str(result).is_empty()

# === 测试: sha256 ===

func test_sha256_string():
	var result = CryptoUtil.sha256("hello")
	assert_str(result).is_not_empty()
	assert_int(result.length()).is_equal(64)  # SHA256是64位十六进制

func test_sha256_same_input_same_output():
	var result1 = CryptoUtil.sha256("test")
	var result2 = CryptoUtil.sha256("test")
	assert_str(result1).is_equal(result2)

func test_sha256_different_input():
	var result1 = CryptoUtil.sha256("test1")
	var result2 = CryptoUtil.sha256("test2")
	assert_str(result1).is_not_equal(result2)

# === 测试: base64_encode ===

func test_base64_encode_string():
	var result = CryptoUtil.base64_encode("hello")
	assert_str(result).is_not_empty()

func test_base64_encode_empty():
	var result = CryptoUtil.base64_encode("")
	assert_str(result).is_empty()

func test_base64_encode_null():
	var result = CryptoUtil.base64_encode(null)
	assert_str(result).is_empty()

# === 测试: base64_decode ===

func test_base64_decode_valid():
	var original = "hello world"
	var encoded = CryptoUtil.base64_encode(original)
	var decoded = CryptoUtil.base64_decode(encoded)
	
	assert_str(decoded.get_string_from_utf8()).is_equal(original)

func test_base64_decode_empty():
	var result = CryptoUtil.base64_decode("")
	assert_array(result).is_empty()

# === 测试: xor_encrypt / xor_decrypt ===

func test_xor_encrypt_decrypt_roundtrip():
	var original = "secret message"
	var key = "my_key_123"
	
	var encrypted = CryptoUtil.xor_encrypt(original, key)
	var decrypted = CryptoUtil.xor_decrypt(encrypted, key)
	
	assert_str(decrypted).is_equal(original)

func test_xor_encrypt_changes_data():
	var data = "hello"
	var key = "key"
	var encrypted = CryptoUtil.xor_encrypt(data, key)
	
	assert_str(encrypted).is_not_equal(data)

func test_xor_encrypt_empty_data():
	var encrypted = CryptoUtil.xor_encrypt("", "key")
	assert_str(encrypted).is_empty()

func test_xor_encrypt_empty_key():
	var data = "hello"
	var encrypted = CryptoUtil.xor_encrypt(data, "")
	assert_str(encrypted).is_equal(data)

func test_xor_decrypt_empty_data():
	var decrypted = CryptoUtil.xor_decrypt("", "key")
	assert_str(decrypted).is_empty()

# === 测试: generate_token ===

func test_generate_token_default_length():
	var token = CryptoUtil.generate_token()
	assert_int(token.length()).is_equal(16)

func test_generate_token_custom_length():
	var token = CryptoUtil.generate_token(32)
	assert_int(token.length()).is_equal(32)

func test_generate_token_different_each_time():
	var token1 = CryptoUtil.generate_token()
	var token2 = CryptoUtil.generate_token()
	assert_str(token1).is_not_equal(token2)

func test_generate_token_invalid_length():
	var token = CryptoUtil.generate_token(0)
	assert_int(token.length()).is_equal(16)  # 应使用默认值

# === 测试: verify_checksum ===

func test_verify_checksum_md5_valid():
	var data = "test data"
	var checksum = CryptoUtil.md5(data)
	
	assert_bool(CryptoUtil.verify_checksum(data, checksum, "md5")).is_true()

func test_verify_checksum_sha256_valid():
	var data = "test data"
	var checksum = CryptoUtil.sha256(data)
	
	assert_bool(CryptoUtil.verify_checksum(data, checksum, "sha256")).is_true()

func test_verify_checksum_invalid():
	var data = "test data"
	var wrong_checksum = "wrong_hash"
	
	assert_bool(CryptoUtil.verify_checksum(data, wrong_checksum, "sha256")).is_false()

func test_verify_checksum_tampered_data():
	var original = "original data"
	var checksum = CryptoUtil.sha256(original)
	var tampered = "tampered data"
	
	assert_bool(CryptoUtil.verify_checksum(tampered, checksum, "sha256")).is_false()

func test_verify_checksum_empty_data():
	assert_bool(CryptoUtil.verify_checksum("", "hash", "sha256")).is_false()

func test_verify_checksum_empty_checksum():
	assert_bool(CryptoUtil.verify_checksum("data", "", "sha256")).is_false()

# === 综合测试: 存档加密场景 ===

func test_save_game_encryption_scenario():
	# 模拟游戏存档加密流程
	var save_data = JSON.stringify({"level": 5, "score": 1000})
	var key = "game_save_key_2024"
	
	# 加密存档
	var encrypted = CryptoUtil.xor_encrypt(save_data, key)
	
	# 生成校验和
	var checksum = CryptoUtil.sha256(save_data)
	
	# 解密存档
	var decrypted = CryptoUtil.xor_decrypt(encrypted, key)
	
	# 验证完整性
	var is_valid = CryptoUtil.verify_checksum(decrypted, checksum, "sha256")
	
	assert_bool(is_valid).is_true()
	assert_str(decrypted).is_equal(save_data)
