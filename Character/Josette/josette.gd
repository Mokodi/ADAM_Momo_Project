extends CharacterBody2D
@onready var Josette: CharacterBody2D = $"."

#Les pouvoirs de mon perso sont activés via la variable
var powers : Array=[]

# Pour le déplacement:
const SPEED = 300.0
@export var acceleration: float = 0.3
@onready var sprite: Sprite2D = %S_Josette

# Pour le jump:
const JUMP_VELOCITY = -400.0
const DOUBLE_JUMP_VELOCITY : float = -600
var counter_jump : int = 0
var max_jump : int = 1
#var can_double_jump : bool = false

#Pour les flammes doudounes ( "Brûlez mécréants !" ) 
@onready var flamme_doudoune = preload("res://Character/Josette/Pouvoir/Fire/flamme_doudoune.tscn")
@onready var shooter_point : Marker2D = %Shooter_point #On crée le marqueur pour pouvoir placer le spawn de la flamme où l'on veut.
var can_fire : bool = true


func _physics_process(delta: float) -> void:
		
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
	print(powers.size())
	for item in powers:
		print(item.name)
	var exists = powers.any(func(item) -> bool: return item is Jump)
	print(exists)
	if exists:
	#if can_double_jump == true :
		max_jump = 2
	if Input.is_action_just_pressed("Jump") and counter_jump < max_jump:
		if counter_jump == 0:
			velocity.y = JUMP_VELOCITY
			counter_jump +=1
		else:
			velocity.y = DOUBLE_JUMP_VELOCITY
			counter_jump +=1

	# Déplacement du joueur vers la gauche/droite
	var direction : float = Input.get_axis("Gauche", "Droite")
	if direction:
		velocity.x = lerp(velocity.x, direction * SPEED, acceleration) #ajout de lerp() permet un déplacement plus fluide, grâce à une accélération réglable.
		if direction !=0: #permet de retourner le sprite pour orienter le personnage en fonction de la direction
			sprite.flip_h = (direction ==-1)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# FLAMME DOUDOUUUUNE !!!!!!!!
	if Input.is_action_just_pressed("Fire"):
		if can_fire == true:
			var flammèche = flamme_doudoune.instantiate() #on créé une instance de la scène flamme 
			flammèche.global_position = shooter_point.global_position  #Pour que le projectile se crée au niveau du marqueur
		
			#flammèche.direction = -1 if sprite.flip_h else 1 #--> Ca fonctionne mais merci chat gpt. On va essayez autre chose
			owner.add_child(flammèche) #Ici, on dit au jeu d'ajouter une flamme au noeud parent, pour éviter de n'avoir qu'une seule flamme acollée au joueur
		
	
	move_and_slide()
