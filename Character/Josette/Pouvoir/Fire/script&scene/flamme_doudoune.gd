extends Area2D
class_name FlammeDoudoune

@onready var flamme: AnimatedSprite2D = %Flamme
@onready var groot: Area2D = $"."
@onready var ecran: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D


@export var speed: float = 400
var direction: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	flamme.play("Anim_flamme")
	flamme.flip_h = (direction == -1)
	ecran.screen_exited.connect(queue_free)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += speed * direction * delta 



func _on_area_entered(area: Area2D) -> void:
	if area.name == "groot":
		area.burn()
		queue_free()
	else: 
		return
