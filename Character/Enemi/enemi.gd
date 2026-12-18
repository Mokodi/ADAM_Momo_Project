extends CharacterBody2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var speed: float = 100
var direction : float = 1

@onready var marker_right: Marker2D = $"../MarkerRight"
@onready var marker_left: Marker2D = $"../MarkerLeft"
@onready var soldat: AnimatedSprite2D = $AnimatedSprite2D

#Pour ce déplacement, j'ai repris ce qu'on avait fait pendant un devoir, et j'ai adapté à la situation.
#ici, on définit un tableau et notre cible va se déplacer d'index en index.


#puisqu'on veut une gravité sur notre personnage,on utilise physics_process 
#et pas juste process. Si jamais le sprite est un peu au dessus de la tuile,
#il tombera sur le sol et continuera son chemin plutôt que flotter dans 
#les airs.
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta 
	
	global_position.x += speed * direction * delta
	
	if global_position.x >= marker_right.global_position.x:
		direction = -1
	if global_position.x <= marker_left.global_position.x:
		direction = 1
		
	if direction !=0: #permet de retourner le sprite pour orienter le personnage en fonction de la direction
		sprite.flip_h = (direction == -1)

	move_and_slide()
	
	
	
	soldat.play("walk")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.trapped()
