extends Control

@onready var start_normal: Button = $NormalAlien/StartNormal
@onready var start_swimsuit: Button = $SwimsuitAlien/StartSwimsuit
@onready var start_pirate: Button = $PirateAlien/StartPirate

func initiate_map(character: int):
	AudioManager.stop_music()
	GameManager.select_character(character)
	get_tree().change_scene_to_file("res://scenes/maps/world-1.tscn")

func _on_start_normal_pressed() -> void:
	initiate_map(1)

func _on_start_swimsuit_pressed() -> void:
	initiate_map(2)

func _on_start_pirate_pressed() -> void:
	initiate_map(3)
