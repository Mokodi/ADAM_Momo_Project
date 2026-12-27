extends Area2D
@onready var caillou: RigidBody2D = $"../Caillou"
@onready var josette: CharacterBody2D = %Josette
@onready var bruit_porte: AudioStreamPlayer2D = $AudioStreamPlayer2D
var playsound : bool = true

signal Odor_open_the_door

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_body_entered(body:Node2D)-> void:
	if playsound == true and body == josette:
		bruit_porte.play()
	if body == caillou:
		Odor_open_the_door.emit()
		bruit_porte.play() #on lui fait jouer le son une dernière fois
		await bruit_porte.finished
		playsound = false
	
	#On veut que quand caillou rentre en collision avec notre 
	#interrupteur, la grille du chateau s'ouvre. il doit donc
	#vérifier s'il entre en collision et avec quoi.
	#Ensuite il ouvre la porte
