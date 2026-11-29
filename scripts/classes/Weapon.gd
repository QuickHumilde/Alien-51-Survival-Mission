extends Item
class_name Weapon
@export var damage : float
@export var cooldown : float
@export var speed : float
@export var breakable : bool
@export var bullet_health : float
@export var knockback_force: float

@export var projectile_node : PackedScene = preload("res://scenes/attack/projectile.tscn")

@export var upgrades: Array[Upgrade]
@export var infinite: bool = true
@export_range(0.0, 1.5, 0.01) var overflow_scale: float = 1.0
@export_range(0.0, 0.5, 0.01) var overflow_cooldown_cut: float = 0.04
@export var min_cooldown: float = 0.15

func activate(_source, _target, _scene_tree):
	pass

func is_upgradable() -> bool:
	return infinite or level <= upgrades.size()

func get_upgrade(lvl: int) -> Upgrade:
	if upgrades.is_empty():
		var base := Upgrade.new()
		base.damage = damage * 0.1
		return base
	var idx := lvl - 1
	if idx < upgrades.size():
		return upgrades[idx]
	var extra := idx - upgrades.size() + 1
	var up: Upgrade = upgrades.back().scaled(pow(overflow_scale, extra))
	up.cooldown = 0.0
	return up

func upgrade_item():
	if not is_upgradable():
		return
	var overflow: bool = level > upgrades.size()
	apply_upgrade(get_upgrade(level))
	if overflow:
		cooldown = maxf(cooldown * (1.0 - overflow_cooldown_cut), min_cooldown)
	level += 1

func apply_upgrade(up: Upgrade) -> void:
	damage += up.damage
	cooldown = maxf(cooldown + up.cooldown, min_cooldown)
