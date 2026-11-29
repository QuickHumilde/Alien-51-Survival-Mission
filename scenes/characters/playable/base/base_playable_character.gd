extends CharacterBody2D
class_name PlayableCharacter

@export var max_hp : float = 75

@onready var visuals: Node2D = $Visual
@onready var sprite: AnimatedSprite2D = $Visual/Sprite
@onready var camera: Camera2D = $PlayerCamera

@onready var movement: CharacterMovement = $Logic/Movement
@onready var animation: CharacterAnimation = $Logic/Animation
@onready var stats: CharacterStats = $Logic/Stats

var knockback: Vector2 = Vector2.ZERO
@export var base_area: float = 150.0
var nearest_enemy
var nearest_enemy_distance: float = 150

func _ready():
	stats.init(max_hp)
	_apply_base_stats()
	movement.init(self, stats)
	animation.init(sprite)
	nearest_enemy_distance = base_area + stats.get_area()
	GameManager.player_reference = self
	_setup_inventory()

func _apply_base_stats():
	var base := GameManager.characters_ids.get_base_stats(GameManager.selected_character)
	for key in base:
		if key in stats:
			stats.set(key, base[key])
		else:
			push_warning("Stat desconocida en characters.gd: " + str(key))
	if base.has("max_hp"):
		stats.actual_hp = stats.max_hp

func _setup_inventory():
	var id := GameManager.selected_character
	var limits := GameManager.characters_ids.get_limits(id)
	$HUD.max_weapons = limits["weapons"]
	$HUD.max_passives = limits["passives"]
	$HUD.create_slots(self)

	var loadout := GameManager.characters_ids.get_loadout(id)
	for weapon in loadout["weapons"]:
		if not $HUD.add_weapon(weapon, self):
			push_warning("characters.gd: sobran armas para el limite max_weapons")
	for passive in loadout["passives"]:
		if not $HUD.add_passive(passive):
			push_warning("characters.gd: sobran pasivos para el limite max_passives")

func _process(_delta):
	movement.update(_delta, self)
	animation.update(self)

	if Input.is_action_just_pressed("god_mode"):
		god_mode()

func _physics_process(delta):
	knockback = knockback.move_toward(Vector2.ZERO, 200 * delta)
	velocity += knockback

	if nearest_enemy:
		nearest_enemy_distance = nearest_enemy.separation
	else:
		nearest_enemy_distance = base_area + stats.get_area()
		nearest_enemy = null
	move_and_slide()

func get_might():
	return stats.get_might()

func gain_xp(xp: float):
	stats.gain_xp(xp)

func god_mode():
	if Input.is_action_just_pressed("god_mode"):
		print("eres dios")

func _on_hurtbox_hurt(damage: Variant, _area: Area2D) -> void:
	stats.get_hurt(damage, _area)

func _on_stats_player_died() -> void:
	queue_free()

func _on_magnet_area_entered(area: Area2D) -> void:
	if area.has_method("follow"):
		area.follow(self)
