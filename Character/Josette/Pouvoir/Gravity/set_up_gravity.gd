extends SetUpPowers

# Le gros caillou
@export var animation_rocher: AnimationPlayer
@onready var son_earthquake: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var groscaillou: Area2D = $"../../Objects/Groscaillou"

#Pour l'animation avec le rocher:
func earthquake():
	animation_rocher.play("shake")
	await animation_rocher.animation_finished

func falling():
	var tween_final = create_tween()
	tween_final.tween_property(groscaillou, "position", Vector2.DOWN*200, 1.5).as_relative().set_trans(Tween.TRANS_LINEAR)

func descente():
	var tween = create_tween() 
	tween.tween_property(groscaillou, "position", Vector2.DOWN*50, 0.5).as_relative().set_trans(Tween.TRANS_LINEAR)
	await tween.finished
	
#Pour le déplacement de Josette
var speed :float = 200
var direction : float = 1
@export var sprite_josette: AnimatedSprite2D 

func deplacement_centre():
	josette.global_position.x += speed * direction 
	sprite_josette.play("Idle")
	#if josette.global_position.x == 4573:
	#	speed = 0
	#	sprite_josette.play("Idle")


	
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
		#on coupe les contrôle
		josette.set_physics_process(false)  # bloque le script de Josette
		josette.set_process(false)
		
		
		#on déplace josette
		await deplacement_centre()
		son_earthquake.play() #on lance le son
		#on joue le son du tremblement de terre + camera shake
		await earthquake()
		await descente()
		await earthquake()
		await descente()
		await  earthquake()
		await falling()
		
		#Processus habituel:
		await death_anim()
		pouvoir_activé.emit() 
		josette.set_physics_process(true) # réactive le script de Josette
		josette.set_process(true)
		await show_power()
		queue_free()
		groscaillou.queue_free()
		
		#puis le rocher descend et disparait de l'écran
		#déclenchement de tout le processus habituel
