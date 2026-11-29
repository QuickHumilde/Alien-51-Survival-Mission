extends PanelContainer

@export var item: PassiveItem:
	set(value):
		item = value
		$TextureRect.texture = value.texture
