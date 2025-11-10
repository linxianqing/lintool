extends RefCounted

## 颜色工具类
## 提供颜色空间转换、混合算法、渐变生成等功能
## 所有方法均为静态方法,无需实例化

## 混合模式常量
enum BlendMode {
	BLEND_NORMAL,     # 正常混合(线性插值)
	BLEND_MULTIPLY,   # 正片叠底
	BLEND_SCREEN,     # 滤色
	BLEND_OVERLAY,    # 叠加
	BLEND_DARKEN,     # 变暗
	BLEND_LIGHTEN     # 变亮
}

## RGB 转 HSV
## @param color: Color - RGB颜色
## @return Vector3 - HSV值(h:0-360, s:0-1, v:0-1)
static func rgb_to_hsv(color: Color) -> Vector3:
	var r = color.r
	var g = color.g
	var b = color.b
	
	var max_val = maxf(r, maxf(g, b))
	var min_val = minf(r, minf(g, b))
	var delta = max_val - min_val
	
	var h = 0.0
	var s = 0.0 if max_val == 0.0 else delta / max_val
	var v = max_val
	
	if delta != 0.0:
		if max_val == r:
			h = 60.0 * fmod((g - b) / delta, 6.0)
		elif max_val == g:
			h = 60.0 * ((b - r) / delta + 2.0)
		else:
			h = 60.0 * ((r - g) / delta + 4.0)
		
		if h < 0.0:
			h += 360.0
	
	return Vector3(h, s, v)

## HSV 转 RGB
## @param h: float - 色相(0-360)
## @param s: float - 饱和度(0-1)
## @param v: float - 明度(0-1)
## @return Color - RGB颜色
static func hsv_to_rgb(h: float, s: float, v: float) -> Color:
	# 规范化h到0-360范围
	h = fmod(h, 360.0)
	if h < 0.0:
		h += 360.0
	
	s = clampf(s, 0.0, 1.0)
	v = clampf(v, 0.0, 1.0)
	
	var c = v * s
	var x = c * (1.0 - abs(fmod(h / 60.0, 2.0) - 1.0))
	var m = v - c
	
	var r = 0.0
	var g = 0.0
	var b = 0.0
	
	if h < 60.0:
		r = c; g = x; b = 0.0
	elif h < 120.0:
		r = x; g = c; b = 0.0
	elif h < 180.0:
		r = 0.0; g = c; b = x
	elif h < 240.0:
		r = 0.0; g = x; b = c
	elif h < 300.0:
		r = x; g = 0.0; b = c
	else:
		r = c; g = 0.0; b = x
	
	return Color(r + m, g + m, b + m)

## RGB 转 HSL
## @param color: Color - RGB颜色
## @return Vector3 - HSL值(h:0-360, s:0-1, l:0-1)
static func rgb_to_hsl(color: Color) -> Vector3:
	var r = color.r
	var g = color.g
	var b = color.b
	
	var max_val = maxf(r, maxf(g, b))
	var min_val = minf(r, minf(g, b))
	var delta = max_val - min_val
	
	var h = 0.0
	var l = (max_val + min_val) / 2.0
	var s = 0.0
	
	if delta != 0.0:
		s = delta / (1.0 - abs(2.0 * l - 1.0)) if l != 0.0 and l != 1.0 else 0.0
		
		if max_val == r:
			h = 60.0 * fmod((g - b) / delta, 6.0)
		elif max_val == g:
			h = 60.0 * ((b - r) / delta + 2.0)
		else:
			h = 60.0 * ((r - g) / delta + 4.0)
		
		if h < 0.0:
			h += 360.0
	
	return Vector3(h, s, l)

## HSL 转 RGB
## @param h: float - 色相(0-360)
## @param s: float - 饱和度(0-1)
## @param l: float - 亮度(0-1)
## @return Color - RGB颜色
static func hsl_to_rgb(h: float, s: float, l: float) -> Color:
	h = fmod(h, 360.0)
	if h < 0.0:
		h += 360.0
	
	s = clampf(s, 0.0, 1.0)
	l = clampf(l, 0.0, 1.0)
	
	var c = (1.0 - abs(2.0 * l - 1.0)) * s
	var x = c * (1.0 - abs(fmod(h / 60.0, 2.0) - 1.0))
	var m = l - c / 2.0
	
	var r = 0.0
	var g = 0.0
	var b = 0.0
	
	if h < 60.0:
		r = c; g = x; b = 0.0
	elif h < 120.0:
		r = x; g = c; b = 0.0
	elif h < 180.0:
		r = 0.0; g = c; b = x
	elif h < 240.0:
		r = 0.0; g = x; b = c
	elif h < 300.0:
		r = x; g = 0.0; b = c
	else:
		r = c; g = 0.0; b = x
	
	return Color(r + m, g + m, b + m)

## 颜色混合
## @param color1: Color - 颜色1
## @param color2: Color - 颜色2
## @param mode: int - 混合模式
## @return Color - 混合后的颜色
static func blend(color1: Color, color2: Color, mode: int = BlendMode.BLEND_NORMAL) -> Color:
	match mode:
		BlendMode.BLEND_NORMAL:
			return color1.lerp(color2, 0.5)
		BlendMode.BLEND_MULTIPLY:
			return Color(color1.r * color2.r, color1.g * color2.g, color1.b * color2.b)
		BlendMode.BLEND_SCREEN:
			return Color(1.0 - (1.0 - color1.r) * (1.0 - color2.r),
						 1.0 - (1.0 - color1.g) * (1.0 - color2.g),
						 1.0 - (1.0 - color1.b) * (1.0 - color2.b))
		BlendMode.BLEND_OVERLAY:
			var r = _overlay_component(color1.r, color2.r)
			var g = _overlay_component(color1.g, color2.g)
			var b = _overlay_component(color1.b, color2.b)
			return Color(r, g, b)
		BlendMode.BLEND_DARKEN:
			return Color(minf(color1.r, color2.r), minf(color1.g, color2.g), minf(color1.b, color2.b))
		BlendMode.BLEND_LIGHTEN:
			return Color(maxf(color1.r, color2.r), maxf(color1.g, color2.g), maxf(color1.b, color2.b))
		_:
			return color1.lerp(color2, 0.5)

static func _overlay_component(a: float, b: float) -> float:
	if a < 0.5:
		return 2.0 * a * b
	else:
		return 1.0 - 2.0 * (1.0 - a) * (1.0 - b)

## 生成多点渐变色序列
## @param colors: Array - 颜色数组
## @param steps: int - 生成步数
## @return Array - 渐变色数组
static func gradient(colors: Array, steps: int) -> Array:
	if colors.size() < 2 or steps < 2:
		return []
	
	var result = []
	var segments = colors.size() - 1
	var steps_per_segment = (steps - 1) / float(segments)
	
	for i in range(steps):
		var segment_index = int(i / steps_per_segment)
		var local_t = fmod(i / steps_per_segment, 1.0)
		
		if segment_index >= segments:
			segment_index = segments - 1
			local_t = 1.0
		
		var color1 = colors[segment_index]
		var color2 = colors[segment_index + 1]
		result.append(color1.lerp(color2, local_t))
	
	return result

## 计算对比度比例(WCAG标准)
## @param color1: Color - 颜色1
## @param color2: Color - 颜色2
## @return float - 对比度比例
static func contrast_ratio(color1: Color, color2: Color) -> float:
	var l1 = _relative_luminance(color1)
	var l2 = _relative_luminance(color2)
	
	var lighter = maxf(l1, l2)
	var darker = minf(l1, l2)
	
	return (lighter + 0.05) / (darker + 0.05)

static func _relative_luminance(color: Color) -> float:
	var r = _srgb_to_linear(color.r)
	var g = _srgb_to_linear(color.g)
	var b = _srgb_to_linear(color.b)
	
	return 0.2126 * r + 0.7152 * g + 0.0722 * b

static func _srgb_to_linear(c: float) -> float:
	if c <= 0.03928:
		return c / 12.92
	else:
		return pow((c + 0.055) / 1.055, 2.4)

## 生成补色
## @param color: Color - 原颜色
## @return Color - 补色
static func complementary(color: Color) -> Color:
	var hsv = rgb_to_hsv(color)
	hsv.x = fmod(hsv.x + 180.0, 360.0)
	return hsv_to_rgb(hsv.x, hsv.y, hsv.z)

## 生成相邻色
## @param color: Color - 原颜色
## @param count: int - 生成数量
## @param angle: float - 角度间隔
## @return Array - 相邻色数组
static func analogous(color: Color, count: int = 2, angle: float = 30.0) -> Array:
	var result = []
	var hsv = rgb_to_hsv(color)
	
	for i in range(-count, count + 1):
		if i == 0:
			continue
		var new_h = fmod(hsv.x + i * angle, 360.0)
		if new_h < 0.0:
			new_h += 360.0
		result.append(hsv_to_rgb(new_h, hsv.y, hsv.z))
	
	return result

## 生成三角色
## @param color: Color - 原颜色
## @return Array - 三角色数组
static func triadic(color: Color) -> Array:
	var hsv = rgb_to_hsv(color)
	var result = []
	
	for offset in [120.0, 240.0]:
		var new_h = fmod(hsv.x + offset, 360.0)
		result.append(hsv_to_rgb(new_h, hsv.y, hsv.z))
	
	return result
