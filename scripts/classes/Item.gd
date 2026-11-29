extends Resource
class_name Item

@export var title: String
@export var title_key: String
@export var texture: Texture2D
var level = 1

func get_title() -> String:
	return tr(title_key) if title_key != "" else title
