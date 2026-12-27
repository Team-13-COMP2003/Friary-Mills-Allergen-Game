extends CharacterBody2D

@export var speed: float = 200.0
var carried = []

func _physics_process(_delta):
	var direction = Input.get_vector(
		"player_left",
		"player_right",
		"player_up",
        "player_down"
	)

	if direction != Vector2.ZERO:
		print("Movement detected: ", direction)

	velocity = direction * speed
	move_and_slide()
