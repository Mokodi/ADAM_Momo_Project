extends Node2D
@onready var feu_de_joie: AnimatedSprite2D = $StaticBody2D/AnimatedSprite2D
@onready var crepite: AudioStreamPlayer2D = $StaticBody2D/AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	feu_de_joie.play("default")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
