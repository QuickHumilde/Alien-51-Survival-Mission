extends Node
class_name CharactersIds

const DEFAULT_MAX_WEAPONS := 6
const DEFAULT_MAX_PASSIVES := 6

const ITEMS := {
	"weapons": [
		"res://resources/weapons/pistol.tres",
		"res://resources/weapons/water_gun.tres",
		"res://resources/weapons/handcannon.tres",
	],
	"passives": [
		"res://resources/passive_item/max_health_p_item.tres",
		"res://resources/passive_item/recovery_p_item.tres",
		"res://resources/passive_item/armor_p_item.tres",
		"res://resources/passive_item/movement_speed_p_item.tres",
		"res://resources/passive_item/might_p_item.tres",
		"res://resources/passive_item/area_p_item.tres",
		"res://resources/passive_item/magnet_p_item.tres",
		"res://resources/passive_item/growth_p_item.tres",
	],
}

const CHARACTERS := {
	1: {
		"scene": "res://scenes/characters/playable/normal_alien/normal_alien.tscn",
		"weapons": ["res://resources/weapons/pistol.tres"],
		"passives": ["res://resources/passive_item/magnet_p_item.tres"],
		"max_weapons": 3,
		"max_passives": 4,
		"stats": {"movement_speed": 75.0},
	},
	2: {
		"scene": "res://scenes/characters/playable/swimsuit_alien/swimsuit_alien.tscn",
		"weapons": ["res://resources/weapons/water_gun.tres"],
		"passives": [],
		"max_weapons": 4,
		"max_passives": 3,
		"stats": {"movement_speed": 90.0},
	},
	3: {
		"scene": "res://scenes/characters/playable/pirate_alien/pirate_alien.tscn",
		"weapons": ["res://resources/weapons/handcannon.tres"],
		"passives": ["res://resources/passive_item/might_p_item.tres"],
		"max_weapons": 2,
		"max_passives": 5,
		"stats": {"movement_speed": 65.0},
		"level_stats": {"might": 0.01},
	},
}

func _get_data(id: int) -> Dictionary:
	return CHARACTERS.get(id, CHARACTERS[1])

func character_selection(id: int) -> PackedScene:
	return load(_get_data(id)["scene"])

func get_base_stats(id: int) -> Dictionary:
	return _get_data(id).get("stats", {})

func get_limits(id: int) -> Dictionary:
	var data := _get_data(id)
	return {
		"weapons": data.get("max_weapons", DEFAULT_MAX_WEAPONS),
		"passives": data.get("max_passives", DEFAULT_MAX_PASSIVES),
	}

func get_available(id: int, kind: String, owned: Array, free_slots: int) -> Array:
	var result: Array = []
	if free_slots <= 0:
		return result
	var owned_keys := owned.map(func(i): return i.title_key)
	var excluded: Array = _get_data(id).get("excluded", [])
	for path in ITEMS[kind]:
		if path in excluded:
			continue
		var item = load(path)
		if item.title_key in owned_keys:
			continue
		result.append(item)
	return result

func get_loadout(id: int) -> Dictionary:
	var data := _get_data(id)
	var weapons: Array = []
	var passives: Array = []
	for path in data["weapons"]:
		weapons.append(load(path))
	for path in data["passives"]:
		passives.append(load(path))
	return {"weapons": weapons, "passives": passives}

func get_level_stats(id: int) -> Dictionary:
	return _get_data(id).get("level_stats", {})
