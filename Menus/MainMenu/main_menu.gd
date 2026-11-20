extends Control
#On précharge la scène vers laquelle le bouton renvoie(niveau/credits): apparemment, ça optimise le changement de scène. 
@onready var First_Level = preload("res://Level/level.tscn")
@onready var clicksound: AudioStreamPlayer = $Clicksound
@onready var Credits = preload("res://Menus/Credits/credits.tscn")




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#Singal/Définition d'une fonction qui appelle le son quand on clique sur le bouton
func sound_button() -> void:
	clicksound.play()

#Dans les trois fonctions qui suivent, on créé un timer et on dit au jeu d'attendre une seconde (1) avant de lancer le jeu.
#Le but est de ne pas charger trop vite le jeu. Sinon, le changement après le son était trop brusque.

#Renvoi vers la scène de jeu
func _on_start_button_down() -> void:
	sound_button()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_packed(First_Level)

#Renvoi vers les crédits
func _on_credits_button_down() -> void:
	sound_button()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_packed(Credits)

#Quitte le jeu
func _on_quit_button_down() -> void:
	sound_button()
	await get_tree().create_timer(1).timeout
	get_tree().quit()
