extends Area2D
@onready var flamme: AnimatedSprite2D = %Flamme

@export var speed: float = 400


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var direction
	flamme.play("Anim_flamme")
	flamme.flip_h = (direction == -1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += speed * delta
