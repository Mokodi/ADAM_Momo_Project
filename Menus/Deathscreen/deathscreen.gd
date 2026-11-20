extends CanvasLayer
@onready var clicksound: AudioStreamPlayer = $Clicksound

#ATTENTION: si on change_scene_to_file -> est ce qu'on a besoin d'unready la var First_Level?
@onready var First_Level = preload("res://Level/level.tscn")


#Comme dans le main menu, on créé la fonction qui va jouer le son quand on appuie sur le bouton
func sound_button() -> void:
	clicksound.play()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


#Renvoie vers le menu principal
func _on_main_menu_button_down() -> void:
	sound_button()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://Menus/MainMenu/main_menu.tscn")

#Relance le niveau 
#Utiliser get_tree().change_scene_to_file("res://Level/level.tscn")
#OU get_tree().reload_current_scene()
# ???
func _on_retry_button_down() -> void:
	sound_button()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://Level/level.tscn")
