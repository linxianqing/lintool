extends GdUnitTestSuite

# ColorUtil 工具类测试套件
# 测试覆盖: 颜色空间转换、混合算法、渐变生成等功能

const ColorUtil = preload("res://addons/lintool/core/color_util.gd")

# === 测试: rgb_to_hsv ===

func test_rgb_to_hsv_red():
	var hsv = ColorUtil.rgb_to_hsv(Color.RED)
	assert_float(hsv.x).is_equal_approx(0.0, 0.1)
	assert_float(hsv.y).is_equal_approx(1.0, 0.1)
	assert_float(hsv.z).is_equal_approx(1.0, 0.1)

func test_rgb_to_hsv_green():
	var hsv = ColorUtil.rgb_to_hsv(Color.GREEN)
	assert_float(hsv.x).is_equal_approx(120.0, 1.0)
	assert_float(hsv.y).is_equal_approx(1.0, 0.1)
	assert_float(hsv.z).is_equal_approx(1.0, 0.1)

func test_rgb_to_hsv_blue():
	var hsv = ColorUtil.rgb_to_hsv(Color.BLUE)
	assert_float(hsv.x).is_equal_approx(240.0, 1.0)
	assert_float(hsv.y).is_equal_approx(1.0, 0.1)
	assert_float(hsv.z).is_equal_approx(1.0, 0.1)

# === 测试: hsv_to_rgb ===

func test_hsv_to_rgb_red():
	var color = ColorUtil.hsv_to_rgb(0.0, 1.0, 1.0)
	assert_float(color.r).is_equal_approx(1.0, 0.01)
	assert_float(color.g).is_equal_approx(0.0, 0.01)
	assert_float(color.b).is_equal_approx(0.0, 0.01)

func test_hsv_to_rgb_green():
	var color = ColorUtil.hsv_to_rgb(120.0, 1.0, 1.0)
	assert_float(color.r).is_equal_approx(0.0, 0.01)
	assert_float(color.g).is_equal_approx(1.0, 0.01)
	assert_float(color.b).is_equal_approx(0.0, 0.01)

func test_hsv_to_rgb_roundtrip():
	var original = Color(0.5, 0.3, 0.8)
	var hsv = ColorUtil.rgb_to_hsv(original)
	var back = ColorUtil.hsv_to_rgb(hsv.x, hsv.y, hsv.z)
	
	assert_float(back.r).is_equal_approx(original.r, 0.01)
	assert_float(back.g).is_equal_approx(original.g, 0.01)
	assert_float(back.b).is_equal_approx(original.b, 0.01)

# === 测试: rgb_to_hsl ===

func test_rgb_to_hsl_red():
	var hsl = ColorUtil.rgb_to_hsl(Color.RED)
	assert_float(hsl.x).is_equal_approx(0.0, 0.1)
	assert_float(hsl.y).is_equal_approx(1.0, 0.1)
	assert_float(hsl.z).is_equal_approx(0.5, 0.1)

func test_rgb_to_hsl_gray():
	var hsl = ColorUtil.rgb_to_hsl(Color(0.5, 0.5, 0.5))
	assert_float(hsl.y).is_equal_approx(0.0, 0.1)  # 无饱和度
	assert_float(hsl.z).is_equal_approx(0.5, 0.1)

# === 测试: hsl_to_rgb ===

func test_hsl_to_rgb_red():
	var color = ColorUtil.hsl_to_rgb(0.0, 1.0, 0.5)
	assert_float(color.r).is_equal_approx(1.0, 0.01)
	assert_float(color.g).is_equal_approx(0.0, 0.01)
	assert_float(color.b).is_equal_approx(0.0, 0.01)

func test_hsl_to_rgb_roundtrip():
	var original = Color(0.6, 0.4, 0.9)
	var hsl = ColorUtil.rgb_to_hsl(original)
	var back = ColorUtil.hsl_to_rgb(hsl.x, hsl.y, hsl.z)
	
	assert_float(back.r).is_equal_approx(original.r, 0.01)
	assert_float(back.g).is_equal_approx(original.g, 0.01)
	assert_float(back.b).is_equal_approx(original.b, 0.01)

# === 测试: blend ===

func test_blend_normal():
	var color1 = Color(1.0, 0.0, 0.0)
	var color2 = Color(0.0, 0.0, 1.0)
	var blended = ColorUtil.blend(color1, color2, ColorUtil.BlendMode.BLEND_NORMAL)
	
	assert_float(blended.r).is_equal_approx(0.5, 0.1)
	assert_float(blended.b).is_equal_approx(0.5, 0.1)

func test_blend_multiply():
	var color1 = Color(0.5, 0.5, 0.5)
	var color2 = Color(0.5, 0.5, 0.5)
	var blended = ColorUtil.blend(color1, color2, ColorUtil.BlendMode.BLEND_MULTIPLY)
	
	assert_float(blended.r).is_equal_approx(0.25, 0.01)

func test_blend_screen():
	var color1 = Color(0.5, 0.5, 0.5)
	var color2 = Color(0.5, 0.5, 0.5)
	var blended = ColorUtil.blend(color1, color2, ColorUtil.BlendMode.BLEND_SCREEN)
	
	assert_float(blended.r).is_equal_approx(0.75, 0.01)

# === 测试: gradient ===

func test_gradient_two_colors():
	var colors = [Color.RED, Color.BLUE]
	var gradient = ColorUtil.gradient(colors, 5)
	
	assert_int(gradient.size()).is_equal(5)
	assert_object(gradient[0]).is_equal(Color.RED)
	assert_object(gradient[4]).is_equal(Color.BLUE)

func test_gradient_three_colors():
	var colors = [Color.RED, Color.GREEN, Color.BLUE]
	var gradient = ColorUtil.gradient(colors, 7)
	
	assert_int(gradient.size()).is_equal(7)

func test_gradient_insufficient_colors():
	var colors = [Color.RED]
	var gradient = ColorUtil.gradient(colors, 5)
	
	assert_array(gradient).is_empty()

func test_gradient_insufficient_steps():
	var colors = [Color.RED, Color.BLUE]
	var gradient = ColorUtil.gradient(colors, 1)
	
	assert_array(gradient).is_empty()

# === 测试: contrast_ratio ===

func test_contrast_ratio_black_white():
	var ratio = ColorUtil.contrast_ratio(Color.BLACK, Color.WHITE)
	assert_float(ratio).is_equal_approx(21.0, 0.5)

func test_contrast_ratio_same_color():
	var ratio = ColorUtil.contrast_ratio(Color.RED, Color.RED)
	assert_float(ratio).is_equal_approx(1.0, 0.1)

func test_contrast_ratio_wcag_compliant():
	var bg = Color.WHITE
	var text = Color.BLACK
	var ratio = ColorUtil.contrast_ratio(bg, text)
	
	assert_bool(ratio >= 4.5).is_true()  # WCAG AA标准

# === 测试: complementary ===

func test_complementary_red():
	var comp = ColorUtil.complementary(Color.RED)
	var hsv = ColorUtil.rgb_to_hsv(comp)
	
	assert_float(hsv.x).is_equal_approx(180.0, 1.0)  # 青色

func test_complementary_green():
	var comp = ColorUtil.complementary(Color.GREEN)
	var hsv = ColorUtil.rgb_to_hsv(comp)
	
	assert_float(hsv.x).is_equal_approx(300.0, 1.0)  # 品红色

# === 测试: analogous ===

func test_analogous_generates_colors():
	var colors = ColorUtil.analogous(Color.RED, 2, 30.0)
	
	assert_int(colors.size()).is_equal(4)  # -2, -1, +1, +2 (不包括0)

func test_analogous_single_neighbor():
	var colors = ColorUtil.analogous(Color.BLUE, 1, 30.0)
	
	assert_int(colors.size()).is_equal(2)

# === 测试: triadic ===

func test_triadic_generates_two_colors():
	var colors = ColorUtil.triadic(Color.RED)
	
	assert_int(colors.size()).is_equal(2)

func test_triadic_correct_angles():
	var colors = ColorUtil.triadic(Color.RED)
	var hsv1 = ColorUtil.rgb_to_hsv(colors[0])
	var hsv2 = ColorUtil.rgb_to_hsv(colors[1])
	
	assert_float(hsv1.x).is_equal_approx(120.0, 1.0)
	assert_float(hsv2.x).is_equal_approx(240.0, 1.0)
