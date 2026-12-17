extends Node2D
@onready var feu_de_joie: AnimatedSprite2D = $StaticBody2D/AnimatedSprite2D
@onready var crepite: AudioStreamPlayer2D = $StaticBody2D/AnimatedSprite2D/feu


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	feu_de_joie.play("default") #animation du sprite
	crepite.play() #son feu de camp


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
