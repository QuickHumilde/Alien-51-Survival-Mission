extends Node2D

func _ready() -> void:
	Signals.map_generated.emit()
