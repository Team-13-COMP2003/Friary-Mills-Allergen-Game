extends Area2D

@export var food_name := "Bread roll"
@export var has_allergen := true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = food_name


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		for body in get_overlapping_bodies():
			if body.name == "Player":
				body.carried.append({"name": food_name, "has_allergen": has_allergen})
				print ("Carrying: ", body.carried)
				queue_free()
