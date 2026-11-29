extends Resource
class_name Pickups

@export var title: String
@export var textures: SpriteFrames
@export_multiline var desc: String

func activate(player):
	print(title + " picked up")
