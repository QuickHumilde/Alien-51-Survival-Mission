extends Area2D

@export_enum("Cooldown","HitOnce","DisableHitBox") var HurtBoxType = 0

@onready var collision = $CollisionShape2D
@onready var disableTimer = $DisableTimer
var repeated_bullets: Array[Area2D] = []

signal hurt(damage)

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("attack"):
		if not area.get("damage") == null:
			match  HurtBoxType:
				0: #Cooldown
					collision.call_deferred("set","disabled",true)
					disableTimer.start()
				1: #HitOnce
					pass
				2: #DisableHitBox
					if area.has_method("temdisable"):
						area.tempdisable()
			var damage = area.get_damage()
			print(area.get_damage())
			if area.is_in_group("bullet"):
				if !repeated_bullets.has(area):
					repeated_bullets.append(area)
				
			reduce_bullet_hp(area)
			emit_signal("hurt", damage, area)

func _on_area_exited(area: Area2D) -> void:
	if repeated_bullets.has(area):
		repeated_bullets.erase(area)

func _on_disable_timer_timeout() -> void:
	collision.call_deferred("set","disabled",false)

func reduce_bullet_hp(area: Area2D):
	if area.has_method("reduce_hp"):
		area.reduce_hp(1)
