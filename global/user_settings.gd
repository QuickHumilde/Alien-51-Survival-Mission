extends Node

const SETTINGS_PATH = "user://settings.json"

var language: String = "en"

func _ready():
	load_settings()
	apply_all()

func save_settings():
	var data = {
		"language": language
	}
	var file = FileAccess.open(SETTINGS_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))

func load_settings():
	if FileAccess.file_exists(SETTINGS_PATH):
		var file = FileAccess.open(SETTINGS_PATH, FileAccess.READ)
		if file:
			var data = JSON.parse_string(file.get_as_text())
			if typeof(data) == TYPE_DICTIONARY:
				language = data.get("language", language)

func apply_all():
	set_language(language)

func set_language(new_lang: String):
	language = new_lang
	TranslationServer.set_locale(language)
	save_settings()
	if has_node("/root/LanguageManager"):
		get_node("/root/LanguageManager").set_language(language)
