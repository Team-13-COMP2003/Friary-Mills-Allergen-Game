extends Control
# gets food data resource array
@export var foods: Array[FoodData] = []


var selected: FoodData = null
var round_foods: Array[FoodData] = []

# gets player and zone variables from outer node
@onready var player  = get_tree().current_scene.get_node("Player")
@onready var zone = get_tree().current_scene.get_node("BakeryCounter/CounterZone")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# hide popup by default
	hide()
	%CloseButton.focus_mode = Control.FOCUS_NONE
	# connects buttons to functions in code
	%CloseButton.pressed.connect(close)
	%CollectButton.pressed.connect(toggle_collection)
	
	generate_foods()

func generate_foods() -> void:
	
	# debugging prints
	print("----Generating foods---")
	print("Total foods:", foods.size())
	print("Foods node:", %Foods)
	
	var pool = foods.duplicate()
	pool.shuffle()
	
	var minimum = min(4, pool.size())
	
	round_foods = pool.slice(
		0,
		randi_range(minimum, pool.size())
	)
	
	for food in round_foods:
		#creates new instances of food buttons based on resources
		var button = TextureButton.new()
		button.texture_normal = food.image
		button.texture_hover = food.image
		button.ignore_texture_size = true
		button.stretch_mode = (TextureButton.STRETCH_KEEP_ASPECT_CENTERED)
		button.custom_minimum_size = Vector2(100, 100)
		button.pressed.connect(select_food.bind(food))
		%Foods.add_child(button)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not visible:
		if Input.is_action_just_pressed("ui_accept"):
			if zone.overlaps_body(player):
				open_counter()

func open_counter() -> void:
	# resets selection and food buttons upon counter opening
	selected = null
	%FoodName.text = "Select a Food"
	%IngredientsTitle.text = ""
	%FoodIngredients.text = ""
	%FoodImage.texture = null
	%CollectButton.hide()
	show()
	# stop player movement and disable physics
	player.velocity = Vector2.ZERO
	player.set_physics_process(false)

func select_food(food: FoodData) -> void:
	# set food as selected
	selected = food
	# set content to food selected
	%FoodName.text = food.food_name
	%IngredientsTitle.text = "Ingredients:"
	%FoodIngredients.text = food.ingredients
	%FoodImage.texture = food.image
	%CollectButton.show()
	update_collect_button()

# close menu when close button is pressed
func close():
	# hides panel
	hide()
	# restarts player physics
	player.set_physics_process(true)
	

func toggle_collection() -> void:
	if selected == null:
		return
	# if selection already selected remove from player inventoru
	if selected in player.carried:
		player.carried.erase(selected)
	# otherwise add to players inventory
	else:
		player.carried.append(selected)
	update_collect_button()

func update_collect_button() -> void:
	if selected in player.carried:
		%CollectButton.text = "Uncollect"
	else:
		%CollectButton.text = "Collect"
