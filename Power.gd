class_name Power
extends Resource

var name : String #faire get/set 
var is_activated : bool #faire get/set

func _init(p_name:String, p_is_activated :bool = false) -> void:
	name = p_name
	is_activated = p_is_activated

func power_activated() -> void: 
	is_activated = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
