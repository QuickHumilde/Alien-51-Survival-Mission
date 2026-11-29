extends Item
class_name PassiveItem

@export var upgrades: Array[Stats]
@export var infinite: bool = true
@export_range(0.0, 1.5, 0.01) var overflow_scale: float = 1.0

func is_upgradable() -> bool:
	if upgrades.is_empty():
		return false
	return infinite or level <= upgrades.size()

func get_upgrade(lvl: int) -> Stats:
	var idx := lvl - 1
	if idx < upgrades.size():
		return upgrades[idx]
	var extra := idx - upgrades.size() + 1
	return upgrades.back().scaled(pow(overflow_scale, extra))

func upgrade_item():
	if not is_upgradable():
		return

	var player = GameManager.get_player_reference()
	if player == null:
		return
	var s: CharacterStats = player.stats
	var up: Stats = get_upgrade(level)

	s.max_hp += up.max_health
	s.recovery += up.recovery
	s.armor += up.armor
	s.movement_speed += up.movement_speed
	s.might += up.might
	s.area += up.area
	s.magnet += up.magnet
	s.growth += up.growth

	level += 1
