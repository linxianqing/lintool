extends GdUnitTestSuite

# AudioUtil 工具类测试套件  
# 测试覆盖: 音频淡入淡出、音量控制、音频池等功能

const AudioUtil = preload("res://addons/lintool/godot/audio_util.gd")

var player: AudioStreamPlayer
var player2: AudioStreamPlayer

func before_test():
	player = AudioStreamPlayer.new()
	add_child(player)
	
	player2 = AudioStreamPlayer.new()
	add_child(player2)

func after_test():
	if player:
		player.queue_free()
	if player2:
		player2.queue_free()

# === 测试: fade_in ===

func test_fade_in_basic():
	var tween = AudioUtil.fade_in(player, 0.5, 0.0)
	assert_object(tween).is_not_null()
	assert_bool(player.playing).is_true()

func test_fade_in_null_player():
	var tween = AudioUtil.fade_in(null, 0.5, 0.0)
	assert_object(tween).is_null()

func test_fade_in_negative_duration():
	var tween = AudioUtil.fade_in(player, -1.0, 0.0)
	assert_object(tween).is_not_null()

func test_fade_in_volume_clamped():
	var tween = AudioUtil.fade_in(player, 0.5, 100.0)
	assert_object(tween).is_not_null()

# === 测试: fade_out ===

func test_fade_out_basic():
	player.play()
	var tween = AudioUtil.fade_out(player, 0.5)
	assert_object(tween).is_not_null()

func test_fade_out_null_player():
	var tween = AudioUtil.fade_out(null, 0.5)
	assert_object(tween).is_null()

func test_fade_out_negative_duration():
	player.play()
	var tween = AudioUtil.fade_out(player, -1.0)
	assert_object(tween).is_not_null()

# === 测试: crossfade ===

func test_crossfade_basic():
	player.play()
	AudioUtil.crossfade(player, player2, 1.0)
	assert_bool(player2.playing).is_true()

func test_crossfade_null_player_out():
	AudioUtil.crossfade(null, player2, 1.0)
	assert_bool(player2.playing).is_true()

func test_crossfade_null_player_in():
	AudioUtil.crossfade(player, null, 1.0)
	# 不应崩溃

func test_crossfade_negative_duration():
	AudioUtil.crossfade(player, player2, -1.0)
	# 应使用默认值

# === 测试: set_master_volume ===

func test_set_master_volume_basic():
	AudioUtil.set_master_volume(-10.0)
	assert_float(AudioServer.get_bus_volume_db(0)).is_equal(-10.0)

func test_set_master_volume_clamped_high():
	AudioUtil.set_master_volume(100.0)
	assert_float(AudioServer.get_bus_volume_db(0)).is_equal(24.0)

func test_set_master_volume_clamped_low():
	AudioUtil.set_master_volume(-100.0)
	assert_float(AudioServer.get_bus_volume_db(0)).is_equal(-80.0)

# === 测试: set_bus_volume ===

func test_set_bus_volume_master():
	AudioUtil.set_bus_volume("Master", -5.0)
	assert_float(AudioServer.get_bus_volume_db(0)).is_equal(-5.0)

func test_set_bus_volume_invalid_bus():
	AudioUtil.set_bus_volume("NonExistentBus", 0.0)
	# 应输出警告但不崩溃

func test_set_bus_volume_clamped():
	AudioUtil.set_bus_volume("Master", 50.0)
	assert_float(AudioServer.get_bus_volume_db(0)).is_equal(24.0)

# === 测试: play_sound ===

func test_play_sound_null_stream():
	var result = AudioUtil.play_sound(null, "Master", 0.0)
	assert_object(result).is_null()

func test_play_sound_volume_clamped():
	var stream = AudioStreamGenerator.new()
	var result = AudioUtil.play_sound(stream, "Master", 100.0)
	assert_object(result).is_not_null()

# === 测试: play_sound_at ===

func test_play_sound_at_null_stream():
	var result = AudioUtil.play_sound_at(null, Vector2(100, 100), 500.0)
	assert_object(result).is_null()

# === 测试: stop_all_sounds ===

func test_stop_all_sounds_all():
	AudioUtil.stop_all_sounds()
	# 不应崩溃

func test_stop_all_sounds_specific_bus():
	AudioUtil.stop_all_sounds("Master")
	# 不应崩溃

# === 测试: create_audio_queue ===

func test_create_audio_queue_basic():
	var sounds = []
	var queue = AudioUtil.create_audio_queue(sounds, false)
	assert_object(queue).is_not_null()

func test_create_audio_queue_loop():
	var sounds = []
	var queue = AudioUtil.create_audio_queue(sounds, true)
	assert_object(queue).is_not_null()

func test_create_audio_queue_play_empty():
	var sounds = []
	var queue = AudioUtil.create_audio_queue(sounds, false)
	queue.play()
	# 不应崩溃
