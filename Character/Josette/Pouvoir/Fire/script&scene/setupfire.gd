extends SetUpPowers
var josette_inzone: bool = false #est-ce que josette est dans la zone?

func _ready() -> void:
	#super()
	pouvoir_activé.connect(josette.set_can_fire)

func _on_body_exited(body:Node2D) -> void:
	if body == josette :
		josette_inzone = false

func _on_body_entered(body: Node2D) -> void: # connecte l'entrée, le 
					# joueur et la zone pour accorder le pouvoir du double saut
	if body != josette:
			return
	else: 
		josette_inzone = true
		await get_tree().create_timer(3.0).timeout #permet de créer le timer
		if josette_inzone == false:
			return

	#print("quelqu'un est entré : ", body.name)
		else:
			josette.set_physics_process(false)  # bloque le script de Josette
			josette.set_process(false)
			pouvoir_activé.emit() 
			await death_anim()
			josette.set_physics_process(true) # réactive le script de Josette
			josette.set_process(true)
			await show_power()
			queue_free()
