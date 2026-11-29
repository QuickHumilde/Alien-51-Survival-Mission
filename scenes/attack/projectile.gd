extends Area2D

var breakable: bool = true
var health: int = 1
var direction: Vector2 = Vector2.RIGHT
var speed: float = 200
var damage = 1
var knockback_force = 0.0
var source

func _ready():
	rotation = direction.angle()

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

#useless
func _on_area_entered(area) -> void:
	if area.has_method("take_damage"):
		area.take_damage(damage)

func reduce_hp(reduction: int):
	if breakable:
		health -= reduction
		if health <= 0:
			queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func get_damage():
	if source == null:
		return damage
		
	if source.has_method("get_might"):
		return damage * source.get_might()

	return damage
