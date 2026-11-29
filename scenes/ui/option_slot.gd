extends TextureButton

@export var item: Item:
	set(value):
		item = value
		$Icon.texture = value.texture
		$RichTextLabel.text = "---- LVL " + str(item.level + 1) + " ----"
		update_texts()

func _ready() -> void:
	add_to_group("localizable")
	LanguageManager.language_changed.connect(update_texts)
	mouse_entered.connect(func(): $NinePatchRect.modulate = Color(1.4, 1.4, 1.4))
	mouse_exited.connect(func(): $NinePatchRect.modulate = Color.WHITE)

func update_texts() -> void:
	if item == null:
		return
	$Title.text = item.get_title()
	$Description.text = item.get_upgrade(item.level).get_description()

func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("click") and item:
		item.upgrade_item()
		get_parent().close_option()
