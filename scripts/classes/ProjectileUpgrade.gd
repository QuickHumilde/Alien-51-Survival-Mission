extends Upgrade
class_name ProjectileUpgrade

@export var speed: float

func get_description() -> String:
	var txt := super()
	if description_key == "" and speed != 0.0:
		if txt != "":
			txt += "\n"
		txt += tr("weapon_upgrade_speed") + " " + signed_num(speed)
	return txt

func scaled(f: float) -> Upgrade:
	var u := super(f) as ProjectileUpgrade
	u.speed = speed * f
	return u
