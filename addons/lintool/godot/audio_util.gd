extends RefCounted

## 音频工具类
## 提供音频播放控制、音量管理、音频池等功能
## 所有方法均为静态方法,无需实例化

## 音频池(用于复用AudioStreamPlayer)
static var _audio_pool: Array[AudioStreamPlayer] = []
static var _audio_pool_2d: Array[AudioStreamPlayer2D] = []
static var _max_pool_size: int = 32

## 音频淡入
## @param player: AudioStreamPlayer - 音频播放器
## @param duration: float - 淡入时长
## @param target_volume: float - 目标音量(dB)
## @return Tween - 补间动画对象
static func fade_in(player: AudioStreamPlayer, duration: float = 1.0, target_volume: float = 0.0) -> Tween:
	if player == null:
		return null
	
	if duration < 0:
		duration = 1.0
	
	target_volume = clamp(target_volume, -80.0, 24.0)
	
	player.volume_db = -80.0
	if not player.playing:
		player.play()
	
	var tween = player.create_tween()
	tween.tween_property(player, "volume_db", target_volume, duration)
	
	return tween

## 音频淡出
## @param player: AudioStreamPlayer - 音频播放器
## @param duration: float - 淡出时长
## @return Tween - 补间动画对象
static func fade_out(player: AudioStreamPlayer, duration: float = 1.0) -> Tween:
	if player == null:
		return null
	
	if duration < 0:
		duration = 1.0
	
	var tween = player.create_tween()
	tween.tween_property(player, "volume_db", -80.0, duration)
	tween.tween_callback(player.stop)
	
	return tween

## 交叉淡化
## @param player_out: AudioStreamPlayer - 淡出的播放器
## @param player_in: AudioStreamPlayer - 淡入的播放器
## @param duration: float - 淡化时长
static func crossfade(player_out: AudioStreamPlayer, player_in: AudioStreamPlayer, duration: float = 2.0) -> void:
	if player_in == null:
		return
	
	if duration < 0:
		duration = 2.0
	
	if player_out != null:
		fade_out(player_out, duration)
	
	fade_in(player_in, duration, 0.0)

## 设置主音量
## @param volume_db: float - 音量(dB)
static func set_master_volume(volume_db: float) -> void:
	volume_db = clamp(volume_db, -80.0, 24.0)
	AudioServer.set_bus_volume_db(0, volume_db)

## 设置总线音量
## @param bus_name: String - 总线名称
## @param volume_db: float - 音量(dB)
static func set_bus_volume(bus_name: String, volume_db: float) -> void:
	var bus_idx = AudioServer.get_bus_index(bus_name)
	if bus_idx == -1:
		push_warning("Audio bus not found: " + bus_name)
		return
	
	volume_db = clamp(volume_db, -80.0, 24.0)
	AudioServer.set_bus_volume_db(bus_idx, volume_db)

## 播放音效(自动从对象池获取)
## @param sound: AudioStream - 音频流
## @param bus: String - 音频总线名称
## @param volume: float - 音量(dB)
## @return AudioStreamPlayer - 播放器对象
static func play_sound(sound: AudioStream, bus: String = "Master", volume: float = 0.0) -> AudioStreamPlayer:
	if sound == null:
		return null
	
	volume = clamp(volume, -80.0, 24.0)
	
	var player: AudioStreamPlayer = null
	
	# 尝试从池中获取空闲播放器
	for p in _audio_pool:
		if not p.playing:
			player = p
			break
	
	# 如果没有空闲播放器,创建新的
	if player == null:
		player = AudioStreamPlayer.new()
		_audio_pool.append(player)
		
		# 限制池大小
		if _audio_pool.size() > _max_pool_size:
			var oldest = _audio_pool[0]
			oldest.queue_free()
			_audio_pool.remove_at(0)
	
	player.stream = sound
	player.bus = bus
	player.volume_db = volume
	player.play()
	
	return player

## 在指定位置播放2D音效
## @param sound: AudioStream - 音频流
## @param position: Vector2 - 播放位置
## @param max_distance: float - 最大听到距离
## @return AudioStreamPlayer2D - 播放器对象
static func play_sound_at(sound: AudioStream, position: Vector2, max_distance: float = 2000.0) -> AudioStreamPlayer2D:
	if sound == null:
		return null
	
	var player: AudioStreamPlayer2D = null
	
	# 尝试从池中获取空闲播放器
	for p in _audio_pool_2d:
		if not p.playing:
			player = p
			break
	
	# 如果没有空闲播放器,创建新的
	if player == null:
		player = AudioStreamPlayer2D.new()
		_audio_pool_2d.append(player)
		
		# 限制池大小
		if _audio_pool_2d.size() > _max_pool_size:
			var oldest = _audio_pool_2d[0]
			oldest.queue_free()
			_audio_pool_2d.remove_at(0)
	
	player.stream = sound
	player.global_position = position
	player.max_distance = max_distance
	player.play()
	
	return player

## 停止所有音效
## @param bus: String - 总线名称,为空则停止所有
static func stop_all_sounds(bus: String = "") -> void:
	if bus.is_empty():
		for player in _audio_pool:
			player.stop()
		for player in _audio_pool_2d:
			player.stop()
	else:
		for player in _audio_pool:
			if player.bus == bus:
				player.stop()

## 创建音频播放队列
## @param sounds: Array - 音频流数组
## @param loop: bool - 是否循环播放
## @return Object - 队列对象(包含play方法)
static func create_audio_queue(sounds: Array, loop: bool = false) -> Object:
	var queue = AudioQueue.new()
	queue.sounds = sounds
	queue.loop = loop
	return queue

## 音频队列类
class AudioQueue extends RefCounted:
	var sounds: Array = []
	var loop: bool = false
	var current_index: int = 0
	var player: AudioStreamPlayer = null
	
	func play() -> void:
		if sounds.is_empty():
			return
		
		if player == null:
			player = AudioStreamPlayer.new()
			player.finished.connect(_on_sound_finished)
		
		_play_current()
	
	func _play_current() -> void:
		if current_index >= sounds.size():
			if loop:
				current_index = 0
			else:
				return
		
		player.stream = sounds[current_index]
		player.play()
	
	func _on_sound_finished() -> void:
		current_index += 1
		_play_current()
	
	func stop() -> void:
		if player:
			player.stop()
