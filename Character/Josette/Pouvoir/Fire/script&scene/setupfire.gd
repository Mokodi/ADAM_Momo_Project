extends SetUpPowers
var josette_inzone: bool = false #est-ce que josette est dans la zone?
@onready var touss: AudioStreamPlayer2D = $CollisionShape2D/touss
@onready var timer: Timer = $Timer


func _ready() -> void:
	super() 
	pouvoir_activé.connect(josette.set_can_fire)
	
	
func _on_body_exited(body:Node2D) -> void:
	if body == josette : #on vérifie que c'est josette
		josette_inzone = false 
		timer.stop()
		touss.stop()
	else:
		return

func _on_body_entered(body: Node2D) -> void: # connecte l'entrée, le 
					# joueur et la zone pour accorder le pouvoir du double saut
	if body != josette:
			return
	else: 
		timer.start()
		touss.play()
		josette_inzone = true
		
		
		#if not josette_inzone == true:
		#	touss.stop()
		#	timer.stop()
		#	return
		
func _on_timer_timeout()-> void:
	if josette_inzone == false:
		return
	else:
		touss.stop()
		josette.set_physics_process(false)  # bloque le script de Josette
		josette.set_process(false)
		await death_anim()
		pouvoir_activé.emit() 
		josette.set_physics_process(true) # réactive le script de Josette
		josette.set_process(true)
		await show_power()
		queue_free()
