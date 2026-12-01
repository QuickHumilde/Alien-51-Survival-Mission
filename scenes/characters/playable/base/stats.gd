extends Node
class_name CharacterStats

@onready var xp_bar = $"../../HUD/XP"
@onready var level_label = $"../../HUD/XP/Level"
@onready var options_level = $"../../HUD/Options"

var max_hp : float = 75:
	set(value):
		max_hp = value
		%HP.max_value = value

var actual_hp: float = 75:
	set(value):
		actual_hp = clamp(value, 0, max_hp)
		%HP.value = value

var movement_speed: float = 75.0
var recovery: float = 0.0
var armor: float = 0.0
var might: float = 1.0
var area: float = 0.0
var magnet: float = 0.0:
	set(value):
		magnet = value
		$"../../Magnet/MagnetCollision".shape.radius = 50 + value

var growth: float = 1

var xp: int = 0:
	set(value):
		xp = value
		xp_bar.value = value
		
var total_xp: int = 0

var old_level: int = 1

var level: int = 1:
	set(value):
		level = value
		level_label.text = " LV " + str(value)
		options_level.show_option()
		
		if old_level < level:
			xp_bar.max_value += 10
			old_level = level 
			var bonus = GameManager.characters_ids.get_level_stats(GameManager.selected_character)
			for key in bonus:
				set(key, get(key) + bonus[key])

signal player_died

func init(new_max_hp: float):
	pass
	
func get_hurt(damage: float, _area: Area2D):
	actual_hp -= max(damage - armor, 0.1)
	print(actual_hp)
	if actual_hp <= 0:
		emit_signal("player_died")

func gain_xp(amount):
	xp += amount * growth
	total_xp += amount
	
func check_xp():
	if xp > xp_bar.max_value:
		xp -= xp_bar.max_value
		level += 1

func get_movement_speed():
	return movement_speed

func get_recovery():
	return recovery

func get_might():
	return might

func get_area():
	return area

func _physics_process(delta):
	check_xp()
	actual_hp += get_recovery() * delta
