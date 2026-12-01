extends Node

# =============================================================================
# VARIABLES DE MÚSICA
# =============================================================================

var music_player: AudioStreamPlayer

# =============================================================================
# VARIABLES DE EFECTOS DE SONIDO (SFX)
# =============================================================================

@export var sfx_polyphony: int = 12
var _sfx_players: Array[AudioStreamPlayer] = []
var _sfx_next_index: int = 0

var sfx: Dictionary = {
}

var music: Dictionary = {
	"main_menu": preload("res://assets/audio/music/ch5_lake_mono.mp3"),
}

# =============================================================================
# INICIALIZACIÓN
# =============================================================================

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	music_player.name = "MusicPlayer"
	music_player.bus = "Music"
	add_child(music_player)

	_setup_sfx_players()

func _setup_sfx_players() -> void:
	for i in range(maxi(sfx_polyphony, 1)):
		var p := AudioStreamPlayer.new()
		p.name = "SFXPlayer_%d" % i
		p.bus = "SFX"
		add_child(p)
		_sfx_players.append(p)

# =============================================================================
# REPRODUCCIÓN DE MÚSICA
# =============================================================================

func play_music(music_name: String, loop := true, volume_db := 0.0) -> void:
	if not music.has(music_name):
		push_warning("Música '" + music_name + "' no encontrada.")
		return
	music_player.stream = music[music_name]
	music_player.stream.loop = loop
	music_player.volume_db = volume_db
	music_player.play()

func stop_music() -> void:
	music_player.stop()

# =============================================================================
# SFX
# =============================================================================

func play_sfx(sfx_name: String, volume_db := 0.0, pitch := 1.0) -> void:
	if not sfx.has(sfx_name):
		push_warning("SFX '" + sfx_name + "' no encontrado.")
		return

	var p := _get_sfx_player()
	if p == null:
		return

	p.stream = sfx[sfx_name]
	p.volume_db = volume_db
	p.pitch_scale = pitch
	p.play()

func _get_sfx_player() -> AudioStreamPlayer:
	if _sfx_players.is_empty():
		return null

	for i in range(_sfx_players.size()):
		var idx := (_sfx_next_index + i) % _sfx_players.size()
		var p = _sfx_players[idx]
		if not p.playing:
			_sfx_next_index = (idx + 1) % _sfx_players.size()
			return p

	var p := _sfx_players[_sfx_next_index]
	_sfx_next_index = (_sfx_next_index + 1) % _sfx_players.size()
	return p

# =============================================================================
# CONTROL DE VOLUMEN
# =============================================================================

func set_music_volume(db: float) -> void:
	music_player.volume_db = db

func set_sfx_volume(db: float) -> void:
	for p in _sfx_players:
		p.volume_db = db
