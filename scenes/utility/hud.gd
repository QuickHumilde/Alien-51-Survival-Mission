extends CanvasLayer

const SLOT_SCENE := preload("res://scenes/ui/slot.tscn")
const PASSIVE_SLOT_SCENE := preload("res://scenes/ui/passive_slot.tscn")

@onready var weapons_box: HBoxContainer = $Weapons
@onready var passives_box: HBoxContainer = $PassiveItems

var time: float = 0.0
var minutes: float = 0
var seconds: float = 0
var msec: float = 0

var current_wave: int = 0

func _ready() -> void:
	add_to_group("localizable")
	LanguageManager.language_changed.connect(update_texts)
	Signals.wave_started.connect(_on_wave_started)
	update_texts()

func _on_wave_started(wave: int) -> void:
	current_wave = wave
	update_texts()

func update_texts() -> void:
	$Time/Wave.text = "[right]" + tr("hud_wave") + " " + str(current_wave + 1) + "[/right]"

var max_weapons: int = 6
var max_passives: int = 6

func create_slots(player: PlayableCharacter) -> void:
	for i in max_weapons:
		var slot = SLOT_SCENE.instantiate()
		slot.set_player(player)
		weapons_box.add_child(slot)
	for i in max_passives:
		passives_box.add_child(PASSIVE_SLOT_SCENE.instantiate())

func add_weapon(weapon: Weapon, player: PlayableCharacter) -> bool:
	for slot in weapons_box.get_children():
		if slot.item == null:
			slot.item = weapon.duplicate()
			return true
	return false

func add_passive(passive: PassiveItem) -> bool:
	for slot in passives_box.get_children():
		if slot.item == null:
			slot.item = passive.duplicate()
			return true
	return false

func get_weapons() -> Array:
	var items := []
	for slot in weapons_box.get_children():
		if slot.item != null:
			items.append(slot.item)
	return items

func get_passives() -> Array:
	var items := []
	for slot in passives_box.get_children():
		if slot.item != null:
			items.append(slot.item)
	return items

func free_weapon_slots() -> int:
	return max_weapons - get_weapons().size()

func free_passive_slots() -> int:
	return max_passives - get_passives().size()

func _process(delta: float) -> void:
	time += delta
	msec = fmod(time, 1) * 100
	seconds = fmod(time, 60)
	minutes = fmod(time, 3600) / 60
	$Time/Panel/Minutes.text = "%02d:" % minutes
	$Time/Panel/Seconds.text = "%02d." % seconds
	$Time/Panel/Msecs.text = "%02d" % msec
