extends Area2D
@onready var caillou: RigidBody2D = $"../Caillou"

signal Odor_open_the_door

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_body_entered(_body:Node2D)-> void:
	Odor_open_the_door.emit()
	#On veut que quand caillou rentre en collision avec notre 
	#interrupteur, la grille du chateau s'ouvre. il doit donc
	#vérifier s'il entre en collision et avec quoi.
	#Ensuite il ouvre la porte
