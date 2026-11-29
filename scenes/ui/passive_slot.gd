extends PanelContainer

@export var item: PassiveItem:
	set(value):
		item = value
		modulate = Color.WHITE
		$TextureRect.texture = value.texture
