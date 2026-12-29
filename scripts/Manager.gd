extends Area2D

var finished: bool = false

func _ready() -> void:
	$Label.text = "Bring me foods from the counter that contain allergens please"


func _process(_delta: float) -> void:
	if not Input.is_action_just_pressed("ui_accept"):
		return

	for body in get_overlapping_bodies():
		if body.name == "Player":
			if finished:
				get_tree().reload_current_scene()
			else:
				score(body.carried)


func score(carried: Array) -> void:
	var mistakes: int = 0

	# check foods left at the counter
	for food in get_tree().get_nodes_in_group("food"):
		if food.has_allergen:
			mistakes += 1

	# check incorrectly collected foods
	for item in carried:
		if not item.has_allergen:
			mistakes += 1

	# calculate star score
	var stars: int = max(3 - mistakes, 0)
	var result: String = "Pass!" if stars >= 2 else "Try Again."

	$Label.text = "%d/3 stars. %s\nPress Space to restart." % [stars, result]

	finished = true
