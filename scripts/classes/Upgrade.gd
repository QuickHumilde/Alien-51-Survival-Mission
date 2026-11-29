extends Resource
class_name Upgrade

@export var damage: float
@export var cooldown: float
@export var description_key: String

func get_description() -> String:
	if description_key != "":
		return tr(description_key)
	var txt := ""
	if damage != 0.0:
		txt += tr("weapon_upgrade_damage") + " " + signed_num(damage)
	if cooldown != 0.0:
		if txt != "":
			txt += "\n"
		txt += tr("weapon_upgrade_cooldown") + " " + signed_num(cooldown) + "s"
	return txt

func signed_num(v: float) -> String:
	var s := String.num(snappedf(v, 0.01)).trim_suffix(".0")
	return "+" + s if v > 0.0 else s

func scaled(f: float) -> Upgrade:
	var u := duplicate() as Upgrade
	u.damage = damage * f
	u.cooldown = cooldown * f
	return u
