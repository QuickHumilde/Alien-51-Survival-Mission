extends CharacterBody2D

@export var movement_speed: float = 20.0
var damage_popup_node = preload("res://scenes/ui/damage_label.tscn")
@onready var player = get_tree().get_first_node_in_group("player")
@onready var sprite: AnimatedSprite2D = $Visual/Sprite
var knockback : Vector2
var separation: float
var max_hp : float = 5
var actual_hp : float
var speed : float
var hp_mult: float = 1.0
var speed_mult: float = 1.0
var damage_mult: float = 1.0

var drop = preload("res://scenes/extras/pickups.tscn")
var type: Enemy

func _ready() -> void:
	if type != null:
		sprite.sprite_frames = type.textures
		max_hp = type.max_hp * hp_mult
		speed = type.speed * speed_mult
		$Hitbox.damage = type.damage * damage_mult
	actual_hp = max_hp

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	knockback = knockback.move_toward(Vector2.ZERO, 1)
	velocity = (player.position - position).normalized() * speed
	velocity += knockback
	var collider = move_and_collide(velocity * delta)

	if collider:
		collider.get_collider().knockback = (collider.get_collider().global_position - global_position).normalized() * 50

	check_separation(delta)
	_update_animation()

func _update_animation():
	if velocity == Vector2.ZERO:
		sprite.play("front_walk")
		return

	var dir = velocity.normalized()

	if abs(dir.x) > abs(dir.y):
		sprite.play("side_walk")
		sprite.flip_h = dir.x > 0
	else:
		if dir.y > 0:
			sprite.play("front_walk")
		else:
			sprite.play("back_walk")

func check_separation(_delta):
	separation = (player.position - position).length()
	if separation >= 500:
		queue_free()
	if separation < player.nearest_enemy_distance:
		player.nearest_enemy = self

func get_hurt(dmg):
	actual_hp -= dmg
	var tween = get_tree().create_tween()
	tween.tween_property(sprite,"modulate", Color(0.767, 0.0, 0.0, 1.0), 0.2)
	tween.chain().tween_property(sprite,"modulate", Color(1, 1.0, 1.0), 0.2)
	tween.bind_node(self)

	damage_popup(dmg)

	if actual_hp <= 0:
		drop_item()
		queue_free()

func damage_popup(amount):
	var popup = damage_popup_node.instantiate()
	popup.text = str(amount)
	popup.position = position + Vector2(-50, -25)
	get_tree().current_scene.add_child(popup)

func drop_item():
	if type.drops.size() == 0:
		return

	var item = type.drops.pick_random()

	var item_to_drop = drop.instantiate()

	item_to_drop.type = item
	item_to_drop.position = position
	item_to_drop.player = player

	get_tree().current_scene.call_deferred("add_child", item_to_drop)

func _on_hurtbox_hurt(damage: Variant, area: Area2D) -> void:
	get_hurt(damage)
	knockback += area.direction * area.knockback_force
