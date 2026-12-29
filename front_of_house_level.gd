extends Control

@onready var dialogue_label = $VBoxContainer/DialogueLabel
@onready var continue_button = $VBoxContainer/ContinueButton
@onready var ask_allergies_button = $VBoxContainer/AskAllergiesButton
@onready var skip_allergies_button = $VBoxContainer/SkipAllergiesButton

var dialogue_stage = 0

func _ready():
	dialogue_label.text = "A customer enters the store and approaches the counter to place an order."
	ask_allergies_button.hide()
	skip_allergies_button.hide()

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

func _on_skip_allergies_button_pressed():
	dialogue_label.text = "You did not ask about allergies. You receive 0 stars and must restart the level."
	ask_allergies_button.hide()
	skip_allergies_button.hide()
