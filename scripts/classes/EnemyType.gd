extends Resource
class_name Enemy

@export var title: String
@export var textures: SpriteFrames
@export var max_hp : float = 5
@export var actual_hp : float
@export var damage : float
@export var speed : float
@export var drops: Array[Pickups]
@export var cost: float = 1.0
@export var unlock_wave: int = 0
