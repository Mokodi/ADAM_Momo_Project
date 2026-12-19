extends Node2D

@onready var audio_stream_player_2d: AudioStreamPlayer = $AudioStreamPlayer2D
@onready var josette: CharacterBody2D = %Josette
@onready var power_zone: Node = $PowerZone


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio_stream_player_2d.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
