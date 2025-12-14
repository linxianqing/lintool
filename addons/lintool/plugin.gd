@tool
extends EditorPlugin

## Lintool 插件入口
## 负责注册和管理工具类的全局访问单例

var _base_dir: String

# 核心工具类自动加载列表
const AUTOLOADS = {
	"StringUtil": "core/string_util.gd",
	"ArrayUtil": "core/array_util.gd",
	"MathUtil": "core/math_util.gd",
	"FileUtil": "core/file_util.gd",
	"RandomUtil": "core/random_util.gd",
	"TimeUtil": "core/time_util.gd",
	"NodeUtil": "godot/node_util.gd",
	"SceneUtil": "godot/scene_util.gd",
	"ResourceUtil": "godot/resource_util.gd",
	"SignalUtil": "godot/signal_util.gd",
	"InputUtil": "godot/input_util.gd",
	"TweenUtil": "godot/tween_util.gd",}

func _enter_tree():
	# 基于自身脚本路径解析资源目录，避免硬编码 res:// 前缀拼接错误
	_base_dir = get_script().resource_path.get_base_dir()
	
	# 工具类都是静态方法，无需注册 AutoLoad
	# 可以直接通过类名访问，例如: StringUtil.is_empty("")
	
	print("[Lintool] Plugin enabled successfully!")
	print("[Lintool] All utility classes are available as static classes.")

func _exit_tree():
	# 工具类都是静态方法，无需移除 AutoLoad
	print("[Lintool] Plugin disabled.")
