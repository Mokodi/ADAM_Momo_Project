extends Area2D
@onready var flamme: AnimatedSprite2D = %Flamme

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	flamme.play("Anim_flamme")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#flamme_doudoune.global_position += 10 * delta
