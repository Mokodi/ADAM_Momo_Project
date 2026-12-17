extends AnimatableBody2D
@export var h_ouverture: float = 100

func keepthedoor():
	position.y -= h_ouverture

@onready var interrupteurporte: Area2D = $"../interrupteurporte"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interrupteurporte.Odor_open_the_door.connect(keepthedoor, CONNECT_ONE_SHOT)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
