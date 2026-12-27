class_name SetUpPowers
extends Area2D

#Character
@onready var josette: CharacterBody2D = get_tree().get_first_node_in_group("player")

#Signal
signal pouvoir_activé(type_pouvoir: Power)

#Pouvoir
enum Power {DOUBLE_JUMP, FIRE, GRAVITY, COLDSNAP}
var power: Power

#HUD
const FLAMMEDOUDOUNE = preload("uid://laysj0l01cbj")
const GRAVITY = preload("uid://dab573dd0htog")
const ICECOLD = preload("uid://b3dsedjslf4a0")
const DBL_JUMP = preload("uid://b64m38f5x0dgk")
#var Icone : Array = [FLAMMEDOUDOUNE, GRAVITY, ICECOLD, DBL_JUMP]


#chaque enfant va devoir exécuter 3 comportements, on va donc faire 3 fonctions pour:
#(1) jouer l'animation de mort
#(2) permettre l'acquisition du pouvoir 
#(3) afficher le pouvoir à l'écran pour le reste du jeu
func _on_body_entered(_body: Node2D) -> void:
	pass
func death_anim() : #(1)
	var death_animation: AnimatedSprite2D = josette.get_node("AnimatedSprite2D")
	death_animation.play("Dead")
	await death_animation.animation_finished
	#print("animation de mort")
	#ne pas oublier await

#on créé un signal qui va émettre de changer la valeur bool dans notre script du personnage. 
#Il va fonctionner comme un interrupteur qui va "réveiller" le pouvoir dans le script du joueur

func get_power() -> void: #(2)
	pouvoir_activé.emit(power) #mettre true dans emit ?
	#print ("le joueur obtient le pouvoir")
	#acquiert le pouvoir dans le tableau 
	#name_power.append(pouvoir)
	# await?
#func show_power(): #(3) --> Cette fonction n'est plus nécessaire, puisqu'on passe désormais par le hud.
#	pass
	#print("pouvoir dans le hud")
	# supprimer les fonctions? faire qu'elles ne se répète pas // queue free? quid?
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
		pouvoir_activé.connect(josette._on_pouvoir_activé)
	#print("zone prête")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	#death_anim()
	#show_power()
	
