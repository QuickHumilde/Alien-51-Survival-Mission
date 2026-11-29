extends Weapon
class_name BurstShot

@export var bullets_num: int = 3
@export var wait_btw_burst: float = 0.3
var old_direction: Vector2 = Vector2.RIGHT

func shoot(source, target, scene_tree):
	if target == null:
		return
	
	for i in bullets_num:
		var projectile = projectile_node.instantiate()
		projectile.position = source.position
		projectile.damage = damage
		projectile.speed = speed
		projectile.source = source
		projectile.knockback_force = knockback_force
		var dir: Vector2
		
		if target == null or not is_instance_valid(target):
			dir = old_direction
		else:
			dir = (target.position - source.position).normalized()
			old_direction = dir
		
		projectile.direction = dir
		scene_tree.current_scene.add_child(projectile)
		await scene_tree.create_timer(wait_btw_burst).timeout

func activate(source, target, scene_tree):
	shoot(source, target, scene_tree)
