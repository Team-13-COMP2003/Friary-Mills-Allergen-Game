extends Control

@onready var dialogue_label = $VBoxContainer/DialogueLabel
@onready var continue_button = $VBoxContainer/ContinueButton
@onready var ask_allergies_button = $VBoxContainer/AskAllergiesButton
@onready var skip_allergies_button = $VBoxContainer/SkipAllergiesButton
@onready var suggest_spreadsheet_button = $VBoxContainer/SuggestSpreadsheetButton
@onready var skip_spreadsheet_button = $VBoxContainer/SkipSpreadsheetButton
@onready var check_food_label_button = $VBoxContainer/CheckFoodLabelButton
@onready var skip_food_label_button = $VBoxContainer/SkipFoodLabelButton
@onready var restart_button = $VBoxContainer/RestartButton

var dialogue_stage = 0

func _ready():
	dialogue_label.text = "A customer enters the store and approaches the counter to place an order."
	ask_allergies_button.hide()
	skip_allergies_button.hide()
	suggest_spreadsheet_button.hide()
	skip_spreadsheet_button.hide()
	check_food_label_button.hide()
	skip_food_label_button.hide()
	restart_button.hide()

func _on_continue_button_pressed():
	if dialogue_stage == 0:
		dialogue_label.text = "Customer: Hello I would like to place an order please."
		dialogue_stage = 1

	elif dialogue_stage == 1:
		dialogue_label.text = "The customer has placed their order. What should you do next?"
		continue_button.hide()
		ask_allergies_button.show()
		skip_allergies_button.show()
		dialogue_stage = 2

func _on_ask_allergies_button_pressed():
	dialogue_label.text = "Worker: Do you have any food allergies we should know about?"
	ask_allergies_button.hide()
	skip_allergies_button.hide()
	suggest_spreadsheet_button.show()
	skip_spreadsheet_button.show()

func _on_skip_allergies_button_pressed():
	dialogue_label.text = "You did not ask about allergies. You receive 0 stars and must restart the level."
	ask_allergies_button.hide()
	skip_allergies_button.hide()
	restart_button.show()

func _on_suggest_spreadsheet_button_pressed():
	dialogue_label.text = "Worker: You can check our allergen spreadsheet for information about ingredients and allergens.\n\nWorker: You can also scan the QR code to access the allergen information."
	suggest_spreadsheet_button.hide()
	skip_spreadsheet_button.hide()

	check_food_label_button.show()
	skip_food_label_button.show()

func _on_skip_spreadsheet_button_pressed():
	dialogue_label.text = "You continued the order without suggesting the allergen spreadsheet. You receive 1 star!"
	suggest_spreadsheet_button.hide()
	skip_spreadsheet_button.hide()
	restart_button.show()

func _on_check_food_label_button_pressed():
	dialogue_label.text = "You checked the ingredients on the food label and completed the order safely.\n\nYou receive 3 stars!"
	check_food_label_button.hide()
	skip_food_label_button.hide()

func _on_skip_food_label_button_pressed():
	dialogue_label.text = "You completed the order without checking the food label.\n\nYou receive 2 stars!"
	check_food_label_button.hide()
	skip_food_label_button.hide()
	restart_button.show()
	
func _on_restart_button_pressed():
	get_tree().reload_current_scene()
