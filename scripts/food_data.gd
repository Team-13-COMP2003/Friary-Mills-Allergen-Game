class_name FoodData
extends Resource

@export var food_name: String
@export var image: Texture2D
@export_multiline var  ingredients: String
@export var allergens: Array[String] = []

func has_allergen() -> bool:
	return not allergens.is_empty()
