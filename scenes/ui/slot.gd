extends PanelContainer

var player: PlayableCharacter

@export var item: Weapon:
	set(value):
		item = value
		modulate = Color.WHITE
		$TextureRect.texture = value.texture
		$Cooldown.wait_time = value.cooldown

func set_player(pl):
	player = pl

func _on_cooldown_timeout() -> void:
	if item:
		$Cooldown.wait_time = item.cooldown
		item.activate(player, player.nearest_enemy, get_tree())
