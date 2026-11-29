extends HBoxContainer

@export var weapons: HBoxContainer
@export var passive_items: HBoxContainer
@export var max_options: int = 3
var OptionSlot = preload("res://scenes/ui/option_slot.tscn")

func _ready() -> void:
	add_to_group("level_up_menu")
	hide()

func close_option():
	hide()
	get_tree().paused = false

func get_available_resource_in(items) -> Array[Item]:
	var resources: Array[Item] = []
	for item in items.get_children():
		if item.item != null:
			resources.append(item.item)
	return resources

func show_option():
	var candidates := []
	for item in get_available_resource_in(weapons):
		if item.is_upgradable():
			candidates.append(item)
	for item in get_available_resource_in(passive_items):
		if item.is_upgradable():
			candidates.append(item)

	if candidates.is_empty():
		return

	for slot in get_children():
		slot.queue_free()

	candidates.shuffle()
	for item in candidates.slice(0, max_options):
		var option_slot = OptionSlot.instantiate()
		option_slot.item = item
		add_child(option_slot)

	show()
	get_tree().paused = true
