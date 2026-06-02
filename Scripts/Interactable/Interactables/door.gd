extends Interactable
class_name Door

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer3D = $AudioStreamPlayer3D

@export var open_sound: AudioStreamMP3
@export var close_sound: AudioStreamMP3
@export var unlock_sound: AudioStreamMP3
@export var locked_sound: AudioStreamMP3

@export var is_locked: bool = true
@export var is_open: bool = false

func open() -> void:
	is_open = true
	animation_player.play("open")
	audio_stream_player.stream = open_sound
	audio_stream_player.play()

func close() -> void:
	is_open = false
	animation_player.play("close")
	audio_stream_player.stream = close_sound
	audio_stream_player.play()

func unlock() -> void:
	if not is_locked:
		return
	is_locked = false
	audio_stream_player.stream = unlock_sound
	audio_stream_player.play()

func fail() -> void:
	audio_stream_player.stream = locked_sound
	audio_stream_player.play()

func is_opened() -> bool:
	return is_open

func is_door_locked() -> bool:
	return is_locked
