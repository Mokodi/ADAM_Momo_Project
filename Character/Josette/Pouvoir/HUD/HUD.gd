extends CanvasLayer

@onready var josette = get_tree().get_first_node_in_group("player")

@onready var icones : Dictionary = {
	SetUpPowers.Power.DOUBLE_JUMP:$Control/HBoxContainer/Doublejump,
	SetUpPowers.Power.FIRE: $Control/HBoxContainer/Fire,
	SetUpPowers.Power.GRAVITY: $Control/HBoxContainer/Gravity,
	SetUpPowers.Power.COLDSNAP: $Control/HBoxContainer/Ice,
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void: #!!!!! A retirer après examen et remplacer
	for pouvoir in icones:
		if josette.power_learnt(pouvoir) == true:
			icones[pouvoir].visible = true
		else:
			icones[pouvoir].visible = false
#Faire une boucle qui vérifie si le pouvoir est acquis, si c'est le cas
#alors le hud affiche l'icone correspondant. Pour chaque icone, vérifier en jeu
