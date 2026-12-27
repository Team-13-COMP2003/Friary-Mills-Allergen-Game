extends Panel

# array of different foods selected in panel
const FOODS = [
	{"name": "Bread roll", "ingredients": "WHEAT FLOUR, water, yeast, salt", "has_allergen": true, "image": "res://assets/icon.svg", "pos": Vector2(230, 90)},
	{"name": "Apple", "ingredients": "Apple", "has_allergen": false, "image": "res://assets/icon.svg", "pos": Vector2(500, 110)},
	{"name": "Walnuts", "ingredients": "WALNUTS", "has_allergen": true, "image": "res://assets/icon.svg", "pos": Vector2(780, 80)},
	{"name": "Cheese scone", "ingredients": "WHEAT FLOUR, butter, cheese, milk", "has_allergen": true, "image": "res://assets/icon.svg", "pos": Vector2(300, 300)},
	{"name": "Banana", "ingredients": "Banana", "has_allergen": false, "image": "res://assets/icon.svg", "pos": Vector2(560, 320)},
	{"name": "Peanut butter", "ingredients": "Roasted peanuts, salt", "has_allergen": true, "image": "res://assets/icon.svg", "pos": Vector2(800, 280)},
]

var selected = null

# gets player and zone variables from outer node
@onready var player  = get_tree().current_scene.get_node("Player")
@onready var zone = get_tree().current_scene.get_node("BakeryCounter/CounterZone")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# by default hides menu
	hide()
	$CloseButton.focus_mode = Control.FOCUS_NONE
	$CloseButton.pressed.connect(close)
	for food in FOODS:
		var button = TextureButton.new()
		button.texture_normal = load(food.image)
		button.ignore_texture_size = true
		button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
		button.position = food.pos
		button.size = Vector2(120, 120)
		button.pressed.connect(click_food.bind(food, button))
		$Foods.add_child(button)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not visible and Input.is_action_just_pressed("ui_accept") and zone.overlaps_body(player):
		selected = null
		$FoodName.text = "Click a food to inspect it"
		$FoodIngredients.text = ""
		fix_layout()
		show()
		player.set_physics_process(false)
		

func click_food(food, button):
	if selected != food:
		selected = food
	elif food in player.carried:
		player.carried.erase(food)
		button.modulate.a = 1.0
	else:
		player.carried.append(food)
		button.modulate.a = 0.3
		
	$FoodName.text = food.name
	if food in player.carried:
		$FoodName.text += " (collected)"
		$FoodIngredients.text = "Ingredients " + food.ingredients

# close menu when close button is pressed
func close():
	# hides panel
	hide()
	# restarts player physics
	player.set_physics_process(true)

func place(node, pos, new_size):
	node.set_anchors_preset(Control.PRESET_TOP_LEFT)
	node.scale = Vector2.ONE
	node.position = pos
	node.size = new_size

func fix_layout():
	if get_parent() is CanvasLayer:
		get_parent().offset = Vector2.ZERO
		get_parent().scale = Vector2.ONE
	place(self, Vector2.ZERO, Vector2(1152, 648))
	place($Tray, Vector2(176, 40), Vector2(800, 440))
	place($Foods, Vector2.ZERO, Vector2.ZERO)
	place($FoodName, Vector2(176, 495), Vector2(800, 40))
	place($FoodIngredients, Vector2(176, 540), Vector2(800, 40))
	place($CloseButton, Vector2(150, 20), Vector2(50, 50))
	for button in $Foods.get_children():
		print("Food button at ", button.global_position)
	print("Parent: ", get_parent().name, " (", get_parent().get_class(), ")")
