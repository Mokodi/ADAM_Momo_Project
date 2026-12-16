extends Area2D

@onready var josette: CharacterBody2D = get_tree().get_first_node_in_group("player")
@onready var portail_de_départ: AnimatedSprite2D = %"Portail de départ"
@onready var animation: AnimatedSprite2D = $Animation


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#monitoring = true #détecte l'entrée d'un body
	body_entered.connect(_on_body_entered)
	animation.play("P-body")
	
## Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_body_entered(body: Node2D) -> void:
	if body == josette :
		print("je touche")
		josette.global_position = portail_de_départ.global_position
