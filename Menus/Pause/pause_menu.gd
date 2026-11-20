extends CanvasLayer

@onready var clicksound: AudioStreamPlayer = $Clicksound

#On va créer un bool pour préciser si le jeu est en pause. On rajoutera cette variable à la 
#fonction pour pouvoir mettre sur pause/jouer en fonction de sa valeur
var unpaused: bool = true
func sound_button() -> void:
	clicksound.play()

#On va créer une fonction pour mettre le jeu en pause. On a créé la scène, il va falloir la montrer.
func pause():
	unpaused = !unpaused
	
	if unpaused:
		get_tree().paused = true
		show()
	else:
		get_tree().paused = false
		hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause"):
		pause()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_main_menu_button_down() -> void:
	sound_button()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://Menus/MainMenu/main_menu.tscn")
