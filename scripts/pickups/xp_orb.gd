extends Pickups
class_name XpOrb

@export var xp: float

func activate(player):
	super.activate(player)
	player.gain_xp(xp)
