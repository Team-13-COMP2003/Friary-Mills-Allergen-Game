extends Area2D

var finished = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Bring me foods from the counter that contain allergens please"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not Input.is_action_just_pressed("ui_accept"):
		return
	for body in get_overlapping_bodies():
		if body.name == "Player":
			if finished:
				get_tree().reload_current_scene()
			else:
				score(body.carried)

func score(carried):
	var mistakes = 0
	# if food with allergen is left at counter
	for food in get_tree().get_nodes_in_group("food"):
		if food.has_allergen:
			mistakes += 1
	# if non allergen foods were brought over
	for item in carried:
		if not item.has_allergen:
			mistakes += 1
	
	var stars = max(3 - mistakes, 0)
	var result = "Pass!" if stars >= 2 else "Try Again."
	$Label.text = "%d/3 stars. %s\nPress Space to restart." % [stars, result]
