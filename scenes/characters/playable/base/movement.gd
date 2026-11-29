extends Node
class_name CharacterMovement

var direction: Vector2 = Vector2.ZERO
var knockback: Vector2
var character: CharacterBody2D
var current_speed : float = 0.0
var knockback_time: float = 0.0
var speed_override: float = -1.0
var stats: CharacterStats

func init(player: CharacterBody2D, in_stats: CharacterStats) -> void:
	character = player
	stats = in_stats

func update(delta, charac):
	current_speed = get_movement_speed()

	direction.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direction.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	direction = direction.normalized()
	
	var move_velocity = direction * current_speed
	
	if knockback_time > 0:
		knockback_time -= delta
		charac.velocity = move_velocity + knockback
		knockback = knockback.move_toward(Vector2.ZERO,(knockback.length() / max(knockback_time, 0.01)) * delta)
	else:
		knockback = Vector2.ZERO
		charac.velocity = move_velocity

func apply_knockback(dir: Vector2, force: float, duration: float = 0.2):
	knockback = dir * force
	knockback_time = duration

func get_movement_speed() -> float:
	return stats.get_movement_speed()
