class_name SetUpJump
extends SetUpPowers

var power : Jump

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_body_entered(body: Node2D) -> void: #Signal qui connecte l'entrée le joueur et la zone pour accorder le pouvoir du double saut
	if body.name == "Josette":
		#print("Josette est dans la place")
		#if "can_double_jump" in body:
			#body.can_double_jump = true
			if power == null:
				power = Jump.new()
				power.power_activated()
				body.powers.append(power)
				print(power.name)
			#queue_free()
		
	
