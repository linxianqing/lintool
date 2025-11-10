extends RefCounted

## 加密工具类
## 提供基础加密功能,主要用于游戏存档保护和数据签名
## 所有方法均为静态方法,无需实例化
## 注意: 这些方法主要用于防止随意篡改,不是安全加密

## 计算MD5哈希值
## @param data: Variant - 待哈希的数据(String或PackedByteArray)
## @return String - MD5哈希值(十六进制字符串)
static func md5(data: Variant) -> String:
	if data == null:
		return ""
	
	var bytes: PackedByteArray
	if data is String:
		bytes = data.to_utf8_buffer()
	elif data is PackedByteArray:
		bytes = data
	else:
		return ""
	
	var ctx = HashingContext.new()
	ctx.start(HashingContext.HASH_MD5)
	ctx.update(bytes)
	var hash = ctx.finish()
	return hash.hex_encode()

## 计算SHA256哈希值
## @param data: Variant - 待哈希的数据(String或PackedByteArray)
## @return String - SHA256哈希值(十六进制字符串)
static func sha256(data: Variant) -> String:
	if data == null:
		return ""
	
	var bytes: PackedByteArray
	if data is String:
		bytes = data.to_utf8_buffer()
	elif data is PackedByteArray:
		bytes = data
	else:
		return ""
	
	var ctx = HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(bytes)
	var hash = ctx.finish()
	return hash.hex_encode()

## Base64编码
## @param data: Variant - 待编码的数据(String或PackedByteArray)
## @return String - Base64编码字符串
static func base64_encode(data: Variant) -> String:
	if data == null:
		return ""
	
	var bytes: PackedByteArray
	if data is String:
		bytes = data.to_utf8_buffer()
	elif data is PackedByteArray:
		bytes = data
	else:
		return ""
	
	return Marshalls.raw_to_base64(bytes)

## Base64解码
## @param encoded: String - Base64编码字符串
## @return PackedByteArray - 解码后的字节数组
static func base64_decode(encoded: String) -> PackedByteArray:
	if encoded.is_empty():
		return PackedByteArray()
	
	var bytes = Marshalls.base64_to_raw(encoded)
	if bytes == null:
		return PackedByteArray()
	
	return bytes

## XOR加密(简单混淆)
## @param data: String - 待加密的数据
## @param key: String - 加密密钥
## @return String - 加密后的Base64字符串
static func xor_encrypt(data: String, key: String) -> String:
	if data.is_empty():
		return ""
	
	if key.is_empty():
		return data
	
	var data_bytes = data.to_utf8_buffer()
	var key_bytes = key.to_utf8_buffer()
	var result = PackedByteArray()
	
	for i in range(data_bytes.size()):
		var key_byte = key_bytes[i % key_bytes.size()]
		result.append(data_bytes[i] ^ key_byte)
	
	return base64_encode(result)

## XOR解密
## @param encrypted: String - Base64编码的加密数据
## @param key: String - 解密密钥
## @return String - 解密后的字符串
static func xor_decrypt(encrypted: String, key: String) -> String:
	if encrypted.is_empty():
		return ""
	
	if key.is_empty():
		return encrypted
	
	var encrypted_bytes = base64_decode(encrypted)
	if encrypted_bytes.is_empty():
		return ""
	
	var key_bytes = key.to_utf8_buffer()
	var result = PackedByteArray()
	
	for i in range(encrypted_bytes.size()):
		var key_byte = key_bytes[i % key_bytes.size()]
		result.append(encrypted_bytes[i] ^ key_byte)
	
	return result.get_string_from_utf8()

## 生成随机Token
## @param length: int - Token长度,默认16
## @return String - 随机Token字符串
static func generate_token(length: int = 16) -> String:
	if length < 1:
		length = 16
	
	const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	var token = ""
	
	for i in range(length):
		var index = randi() % charset.length()
		token += charset[index]
	
	return token

## 校验数据完整性
## @param data: String - 原始数据
## @param checksum: String - 校验和
## @param algorithm: String - 算法名称("md5"或"sha256")
## @return bool - 数据是否完整
static func verify_checksum(data: String, checksum: String, algorithm: String = "sha256") -> bool:
	if data.is_empty() or checksum.is_empty():
		return false
	
	var calculated: String
	match algorithm.to_lower():
		"md5":
			calculated = md5(data)
		"sha256":
			calculated = sha256(data)
		_:
			push_warning("Unknown algorithm: " + algorithm)
			return false
	
	return calculated == checksum
