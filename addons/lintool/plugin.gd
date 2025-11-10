@tool
extends EditorPlugin

## Lintool 插件入口
## 负责注册和管理工具类的全局访问单例

var _base_dir: String

# 核心工具类自动加载列表
const AUTOLOADS = {
	"LintoolString": "core/string_util.gd",
	"LintoolArray": "core/array_util.gd",
	"LintoolMath": "core/math_util.gd",
	"LintoolFile": "core/file_util.gd",
	"LintoolRandom": "core/random_util.gd",
	"LintoolTime": "core/time_util.gd",
	"LintoolNode": "godot/node_util.gd",
	"LintoolScene": "godot/scene_util.gd",
	"LintoolResource": "godot/resource_util.gd",
	"LintoolSignal": "godot/signal_util.gd",
	"LintoolInput": "godot/input_util.gd",
	"LintoolTween": "godot/tween_util.gd",
}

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
