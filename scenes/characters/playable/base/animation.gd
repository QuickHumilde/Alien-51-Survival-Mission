extends Node
class_name CharacterAnimation

@export var asymetric: bool = false

var sprite: AnimatedSprite2D
var cardinal_direction: Vector2 = Vector2.DOWN
var state: String = "idle"
var smooth_dir: Vector2 = Vector2.ZERO

func init(player_sprite: AnimatedSprite2D):
	sprite = player_sprite

func update(character):
	if set_state(character) or set_direction(character):
		sprite.play(anim_direction() + "_" + state)

func set_direction(character) -> bool:
	var vel = character.velocity
	if vel == Vector2.ZERO:
		return false

	var new_direction: Vector2
	if abs(vel.x) > abs(vel.y):
		new_direction = Vector2.LEFT if vel.x < 0 else Vector2.RIGHT
	else:
		new_direction = Vector2.UP if vel.y < 0 else Vector2.DOWN

	if new_direction == cardinal_direction:
		return false

	cardinal_direction = new_direction

	if not asymetric:
		character.sprite.flip_h = (cardinal_direction == Vector2.LEFT)

	return true

func set_state(character) -> bool:
	var new_state := "idle" if character.velocity == Vector2.ZERO else "walk"
	if new_state == state:
		return false
	state = new_state
	return true

func anim_direction() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "front"
	elif cardinal_direction == Vector2.UP:
		return "back"

	if asymetric:
		if cardinal_direction == Vector2.LEFT:
			return "left"
		else:
			return "right"

	return "side"

func player_changing_color(player_color: Color):
	sprite.modulate = player_color
