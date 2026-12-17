extends SetUpPowers

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	pouvoir_activé.connect(josette.set_can_gravity)

func _on_body_entered(body: Node2D) -> void: # connecte l'entrée, le 
					# joueur et la zone pour accorder le pouvoir du double saut

	#print("quelqu'un est entré : ", body.name)
	if body != josette:
		return
	else:
		josette.set_physics_process(false)  # bloque le script de Josette
		josette.set_process(false)
		await death_anim()
		pouvoir_activé.emit() 
		josette.set_physics_process(true) # réactive le script de Josette
		josette.set_process(true)
		await show_power()
		queue_free()
