extends Weapon
class_name SingleShot

func shoot(source, target, scene_tree):
	if target == null:
		return

	var projectile = projectile_node.instantiate()
	projectile.position = source.position
	projectile.damage = damage
	projectile.speed = speed
	projectile.breakable = breakable
	projectile.source = source
	projectile.health = bullet_health
	projectile.knockback_force = knockback_force
	projectile.direction = (target.position - source.position).normalized()

	scene_tree.current_scene.add_child(projectile)

func activate(source, target, scene_tree):
	shoot(source, target, scene_tree)

func apply_upgrade(up: Upgrade) -> void:
	super(up)
	if up is ProjectileUpgrade:
		speed += (up as ProjectileUpgrade).speed
