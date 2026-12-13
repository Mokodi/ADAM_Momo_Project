extends Area2D

@onready var flamme: AnimatedSprite2D = %Flamme


@export var speed: float = 400
var direction: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	flamme.play("Anim_flamme")
	flamme.flip_h = (direction == -1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += speed * direction * delta 
	if direction < 0:
		position.x += speed * direction * delta 
