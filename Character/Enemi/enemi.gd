extends CharacterBody2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_gauche: RayCast2D = $RayCastGauche

@export var speed: float = 100
var direction : float = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta 
		
	velocity.x = direction * speed
	move_and_slide()
	
	if direction !=0: #permet de retourner le sprite pour orienter le personnage en fonction de la direction
		sprite.flip_h = (direction == -1)
		
	
