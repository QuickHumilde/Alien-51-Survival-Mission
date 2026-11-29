extends Area2D

var direction: Vector2
var speed: float = 175
@onready var player = get_tree().get_first_node_in_group("player")

@export var type: Pickups

var can_follow: bool = false

func _ready() -> void:
	$AnimatedSprite2D.sprite_frames = type.textures

func _physics_process(delta: float) -> void:
	if can_follow and player:
		direction = (player.position - position).normalized()
		position += direction * speed * delta

func follow(target: CharacterBody2D):
	player = target
	can_follow = true

func _on_body_entered(body: Node2D) -> void:
	type.activate(body)
	queue_free()
