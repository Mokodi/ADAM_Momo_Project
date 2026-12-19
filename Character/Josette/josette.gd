extends CharacterBody2D
@onready var Josette: CharacterBody2D = $"."

# Pour le déplacement:
const SPEED: float = 300
@export var acceleration: float = 0.3
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

# Pour les animations:
func change_animation(direction:float):
	if is_on_floor() or is_on_wall():
		if direction != 0:
			if velocity.x != 200:
				sprite.play("Run")
			if velocity.x == 200:
				sprite.play("Walk") 
				##cette condition a été placée juste pour le tween de Josette.
				# Je n'ai pas trouvé d'autre moyen d'effectuer une animation
				# différente pour que le joueur comprenne qu'il se passe quelque chose.
		else:
			sprite.play("Idle")
	else:
		sprite.play("Jump")

# Pour le jump:
@export var jump_velocity : float = -600.0
@export var double_jump_velocity : float = -600
var counter_jump : int = 0
var max_jump : int = 1
@export var can_double_jump : bool = false
func set_double_jump() -> void:
	can_double_jump = true

#Pour les flammes doudounes ( "Brûlez mécréants !" ) 
@onready var flamme_doudoune = preload("res://Character/Josette/Pouvoir/Fire/script&scene/flamme_doudoune.tscn")
@onready var shooter_point : Marker2D = %Shooter_point #On crée le marqueur pour pouvoir placer le spawn de la flamme où l'on veut.
@onready var flamme: AnimatedSprite2D = $AnimatedSprite2D
@export var can_fire : bool = true
func set_can_fire() -> void:
	can_fire = true

# Spider Cochon, Spider Cochon, il sait marcher au plafond... Oui, on parle de gravité.
@export var can_gravity : bool = false
var gravity : Vector2 = Vector2(0, 1)
var touch_floor : bool = true
func spider_cochon():
	gravity *= -1
	up_direction *= -1
	jump_velocity *= -1
	double_jump_velocity *=-1
	touch_floor = false
	velocity.y=200*gravity.y
func set_can_gravity () -> void:
	can_gravity = true

# Ice Berk !
var can_ice : bool = false
func set_can_ice():
	can_ice = true

# Pour le HUD:
func power_learnt(pouvoir: SetUpPowers.Power) -> bool:
	match pouvoir:
		SetUpPowers.Power.DOUBLE_JUMP:
			return can_double_jump
		SetUpPowers.Power.FIRE:
			return can_fire
		SetUpPowers.Power.GRAVITY:
			return can_gravity
		SetUpPowers.Power.COLDSNAP:
			return can_ice
	return false

# PPour l'activation des pouvoirs
func _on_pouvoir_activé(type_pouvoir: SetUpPowers.Power) -> void:
	match type_pouvoir:
		SetUpPowers.Power.DOUBLE_JUMP:
			can_double_jump = true
		SetUpPowers.Power.FIRE:
			can_fire = true
		SetUpPowers.Power.GRAVITY:
			can_gravity = true
		SetUpPowers.Power.COLDSNAP:
			can_ice = true

const DEATHSCREEN = preload("uid://51te5unsl30a")

func trapped()-> void:
	get_tree().call_deferred("change_scene_to_packed", DEATHSCREEN)

func _ready() -> void:
	add_to_group("player")
	
func _physics_process(delta: float) -> void:
	# Gravité:
	if not is_on_floor():
		velocity += get_gravity() * gravity * delta 

	# Jump
	if is_on_floor(): #Ajout du counter_jump comme réinitialisation quand on touche le sol
		counter_jump = 0
	elif is_on_wall():
		counter_jump = 0
	else: # Ajout else pour éviter le problème d'indicage (si pas de else, un saut se fait gratuitement//le counter reste à 0 au premier saut)
		if counter_jump == 0:
			counter_jump = 1 

	# Conditions pour double jump
	if can_double_jump == true :
		max_jump = 2
	if Input.is_action_just_pressed("Jump") and counter_jump < max_jump:
		if counter_jump == 0:
			velocity.y = jump_velocity
			counter_jump +=1
		else:
			velocity.y = double_jump_velocity
			counter_jump +=1

	# Déplacement du joueur vers la gauche/droite
	var direction : float = Input.get_axis("Gauche", "Droite")
	if direction:
		velocity.x = lerp(velocity.x, direction * SPEED, acceleration) #ajout de lerp() permet un déplacement plus fluide, grâce à une accélération réglable.
		if direction !=0: #permet de retourner le sprite pour orienter le personnage en fonction de la direction
			sprite.flip_h = (direction == -1)
			shooter_point.position.x *= -1
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# FLAMME DOUDOUUUUNE !!!!!!!!
	if Input.is_action_just_pressed("Fire"):
		if can_fire == true:
			var flammèche = flamme_doudoune.instantiate() #on créé une instance de la scène flamme 
			flammèche.global_position = shooter_point.global_position  #Pour que le projectile se crée au niveau du marqueur
			if sprite.flip_h:
				flammèche.direction = -1
			else:
				flammèche.direction = 1
			owner.add_child(flammèche) #Ici, on dit au jeu d'ajouter une flamme au noeud parent, pour éviter de n'avoir qu'une seule flamme acollée au joueur
			
	
	# Gravity
	if is_on_floor() or is_on_wall():
		touch_floor = true
	if Input.is_action_just_pressed("Gravity"):
		if can_gravity == true and touch_floor == true:
			spider_cochon()
			sprite.flip_v = (up_direction.y == 1)


	# Ice
	
	change_animation(direction)
	move_and_slide()
	
	
	#Déplacement d'objets
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider() is RigidBody2D:
			collision.get_collider().apply_central_impulse(Vector2(100,0)*direction)
			#Attention: encore buggé. à investiguer.
