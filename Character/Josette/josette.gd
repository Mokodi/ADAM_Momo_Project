extends CharacterBody2D

# Pour le déplacement:
const SPEED = 300.0
@export var acceleration: float = 0.3
@onready var sprite: Sprite2D = %S_Josette

# Pour le jump:
const JUMP_VELOCITY = -400.0
const DOUBLE_JUMP_VELOCITY : float = -600
var counter_jump : int = 0
var max_jump : int = 1
var can_double_jump : bool = false

#Pour les flammes doudounes ( "Brûlez mécréants !" ) 


func _physics_process(delta: float) -> void:
	if can_double_jump == true :
		max_jump = 2
		
	# Gravité:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Jump
	if is_on_floor(): #Ajout du counter_jump comme réinitialisation quand on touche le sol
		counter_jump = 0
	else: # Ajout else pour éviter le problème d'indicage (si pas de else, un saut se fait gratuitement//le counter reste à 0 au premier saut)
		if counter_jump == 0:
			counter_jump = 1 
		
	# conditions pour double jump
	if Input.is_action_just_pressed("Jump") and counter_jump < max_jump:
		if counter_jump == 0:
			velocity.y = JUMP_VELOCITY
			counter_jump +=1
		else:
			velocity.y = DOUBLE_JUMP_VELOCITY
			counter_jump +=1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction : float = Input.get_axis("Gauche", "Droite")
	if direction:
		velocity.x = lerp(velocity.x, direction * SPEED, acceleration) #ajout de lerp() permet un déplacement plus fluide, grâce à une accélération réglable.
		if direction !=0: #permet de retourner le sprite pour orienter le personnage en fonction de la direction
			sprite.flip_h = (direction ==-1)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
