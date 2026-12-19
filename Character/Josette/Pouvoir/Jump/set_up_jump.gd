extends SetUpPowers

func _ready() -> void:
	super()
	power = Power.DOUBLE_JUMP
	#pouvoir_activé.connect(josette.set_double_jump)

func _on_body_entered(body: Node2D) -> void: # connecte l'entrée, le 
					# joueur et la zone pour accorder le pouvoir du double saut

	#print("quelqu'un est entré : ", body.name)
	if body != josette:
		return
	else:
		josette.set_physics_process(false)  # bloque le script de Josette
		josette.set_process(false)
		await death_anim()
		get_power()
		josette.set_physics_process(true) # réactive le script de Josette
		josette.set_process(true)
		#await show_power()
		queue_free()

	#le script utilisé à la base pour vérifier la faisabilité.
	#if body.name == "Josette":
	#	print("Josette est dans la place")
	#	if "can_double_jump" in body:
	#		body.can_double_jump = true
	#		queue_free()
