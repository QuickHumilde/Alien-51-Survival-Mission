extends Node2D

enum Pattern { SCATTER, RING, CLUSTER, STREAM }

@export var enemy: PackedScene
@export var enemy_types: Array[Enemy]

@export var spawn_distance: float = 250.0
@export var wave_interval: float = 45.0
@export var base_budget: float = 20.0
@export var budget_per_wave: float = 2.0
@export var hp_growth: float = 1.01
@export var damage_growth: float = 0.03
@export var speed_growth: float = 0.01
@export var max_speed_mult: float = 1.8
@export var max_alive: int = 300

var player: Node2D
var elapsed: float = 0.0
var wave: int = -1

var queue: Array = []
var queue_total: int = 1
var spawn_index: int = 0
var spawn_gap: float = 0.1
var spawn_timer: float = 0.0
var pattern: Pattern = Pattern.SCATTER
var base_angle: float = 0.0

func _process(delta: float) -> void:
	elapsed += delta
	var current := int(elapsed / wave_interval)
	while wave < current:
		wave += 1
		_start_wave(wave)
	_drain_queue(delta)

func _start_wave(n: int) -> void:
	Signals.wave_started.emit(n)
	if enemy_types.is_empty():
		return

	var pool := []
	for type in enemy_types:
		if type.unlock_wave <= n:
			pool.append(type)
	if pool.is_empty():
		pool.append(enemy_types[0])
	pool.shuffle()
	var kinds := pool.slice(0, randi_range(1, mini(3, pool.size())))

	if queue.size() > max_alive:
		queue.resize(max_alive)

	var budget := base_budget + budget_per_wave * n
	var spent := 0.0
	while spent < budget:
		var type: Enemy = kinds.pick_random()
		queue.append(type)
		spent += maxf(type.cost, 0.1)

	pattern = Pattern.values().pick_random()
	base_angle = randf() * TAU
	queue_total = maxi(queue.size(), 1)
	spawn_index = 0
	var spread := 0.1 if pattern == Pattern.RING else 0.7
	spawn_gap = maxf(wave_interval * spread / queue_total, 0.01)

func _drain_queue(delta: float) -> void:
	if queue.is_empty() or not _has_player():
		return
	spawn_timer -= delta
	while spawn_timer <= 0.0 and not queue.is_empty():
		if get_tree().get_node_count_in_group("enemies") >= max_alive:
			spawn_timer = 0.25
			return
		_spawn(queue.pop_front())
		spawn_timer += spawn_gap

func _has_player() -> bool:
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
	return is_instance_valid(player)

func _spawn(type: Enemy) -> void:
	var instance = enemy.instantiate()
	instance.type = type
	instance.hp_mult = pow(hp_growth, wave)
	instance.damage_mult = 1.0 + damage_growth * wave
	instance.speed_mult = minf(1.0 + speed_growth * wave, max_speed_mult)
	instance.position = _get_spawn_position()
	instance.player = player
	instance.add_to_group("enemies")
	get_tree().current_scene.add_child(instance)

func _get_spawn_position() -> Vector2:
	var angle: float
	var dist := spawn_distance
	match pattern:
		Pattern.RING:
			angle = base_angle + TAU * float(spawn_index) / queue_total
		Pattern.CLUSTER:
			angle = base_angle + randf_range(-0.35, 0.35)
		Pattern.STREAM:
			angle = base_angle + randf_range(-0.08, 0.08)
			dist += randf_range(0.0, 60.0)
		_:
			angle = randf() * TAU
	spawn_index += 1
	return player.position + Vector2.from_angle(angle) * dist
