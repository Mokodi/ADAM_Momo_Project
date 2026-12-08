class_name SetUpPowers
extends Node
@onready var josette: CharacterBody2D = %Josette
const FLAMMEDOUDOUNE = preload("uid://laysj0l01cbj")

var icone : CompressedTexture2D = FLAMMEDOUDOUNE
#Définir plusieurs index dans un array/enum?


#var name_power : Array = ["SU_dbjump", "SU_fire", "SU_gravity", "SU_coldsnap"]


#chaque enfant va devoir exécuter 3 comportements, on va donc faire 3 fonctions pour:
#(1) jouer l'animation de mort
#(2) permettre l'acquisition du pouvoir 
#(3) afficher le pouvoir à l'écran pour le reste du jeu
 
func death_anim() : #(1)
	pass
	#print("animation de mort")
	#ne pas oublier await
func get_power(pouvoir: Power) : #(2)
	pass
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
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
	death_anim()
	#get get_power(Josette, blé)
	show_power()
	
