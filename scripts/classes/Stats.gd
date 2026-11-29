extends Resource
class_name Stats

@export var description_key: String

@export var max_health: float
@export var recovery: float
@export var armor: float
@export var movement_speed: float
@export var might: float
@export var area: float
@export var magnet: float
@export var growth: float

func get_description() -> String:
	var txt = tr(description_key)
	return txt.format({
		"max_health": _n(max_health),
		"recovery": _n(recovery * 100),
		"armor": _n(armor),
		"movement_speed": _n(movement_speed),
		"might": _n(might * 100),
		"area": _n(area),
		"magnet": _n(magnet),
		"growth": _n(growth * 100)
	})

func _n(v: float) -> String:
	return String.num(snappedf(v, 0.01)).trim_suffix(".0")

func scaled(f: float) -> Stats:
	var s := Stats.new()
	s.description_key = description_key
	s.max_health = max_health * f
	s.recovery = recovery * f
	s.armor = armor * f
	s.movement_speed = movement_speed * f
	s.might = might * f
	s.area = area * f
	s.magnet = magnet * f
	s.growth = growth * f
	return s
