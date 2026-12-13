class_name SetUpPowers
extends Area2D

@onready var josette: CharacterBody2D = %Josette
const FLAMMEDOUDOUNE = preload("uid://laysj0l01cbj")
@onready var death_animation: AnimatedSprite2D = josette.get_node("AnimatedSprite2D")
@export var icone : CompressedTexture2D = FLAMMEDOUDOUNE
#Définir plusieurs index dans un array/enum?
enum Power {DOUBLE_JUMP, FIRE, GRAVITY, COLDSNAP}
var power: Power
signal pouvoir_activé(actif: bool)

#chaque enfant va devoir exécuter 3 comportements, on va donc faire 3 fonctions pour:
#(1) jouer l'animation de mort
#(2) permettre l'acquisition du pouvoir 
#(3) afficher le pouvoir à l'écran pour le reste du jeu
 
func death_anim() : #(1)
	death_animation.play("Dead")
	await death_animation.animation_finished
	#print("animation de mort")
	#ne pas oublier await

#on créé un signal qui va émettre de changer la valeur bool dans notre script du personnage. 
#Il va fonctionner comme un interrupteur qui va "réveiller" le pouvoir dans le script du joueur

func get_power() -> void: #(2)
	pouvoir_activé.emit(true)
	#print ("le joueur obtient le pouvoir")
	#acquiert le pouvoir dans le tableau 
	#name_power.append(pouvoir)
	# await?
func show_power(): #(3)
	pass
	#print("pouvoir dans le hud")
	# supprimer les fonctions? faire qu'elles ne se répète pas // queue free? quid?
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("zone prête")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
	#death_anim()
	#get get_power(Josette, blé)
	#show_power()
	
