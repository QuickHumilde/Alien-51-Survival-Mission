extends Node

var selected_character: int = 1
var characters_ids: CharactersIds
var player_reference

func _ready() -> void:
	characters_ids = CharactersIds.new()
	Signals.map_generated.connect(_on_map_generated)

func select_character(character: int):
	selected_character = character

func _on_map_generated():
	var chara_scene: PackedScene = characters_ids.character_selection(selected_character)
	var chara_instance = chara_scene.instantiate()
	get_tree().current_scene.add_child(chara_instance)

func get_player_reference():
	return player_reference
