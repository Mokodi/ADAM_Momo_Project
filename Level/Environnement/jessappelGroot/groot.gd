extends Area2D
@onready var flamme_doudoune: Area2D = $"."
@onready var animation: AnimatedSprite2D = $animation
@onready var groot: Area2D = %Groot


@onready var crepitement: AudioStreamPlayer2D = $AudioStreamPlayer2D



func burn ():
	animation.show()
	animation.play("default")
	crepitement.play()
	await get_tree().create_timer(3).timeout
	
	queue_free()
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation.hide()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	if area is FlammeDoudoune:
		burn()
